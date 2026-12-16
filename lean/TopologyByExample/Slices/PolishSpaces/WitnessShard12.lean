/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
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
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev spI7P5UI6R7XTU := (TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev spC2YPIEH7UOM4 := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)
private noncomputable abbrev spVOKX5K5ESF67 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev spRBBIYQETQJDG := (ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev spHDW6YDHX66TM := (Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev spP5ZJTAHB7M3M := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp53SDRLT7ZAIB := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev spZVUYDOQC5QBL := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev spH3I6RM3GBJYO := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))
private noncomputable abbrev spMEANAEIDRQRO := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev spFRXVZJWBQP7Y := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev spQ6JOEFGLWHJP := (Bool) ⊕ (ℕ → unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h2 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h4 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h4
private theorem fact65YQOAII4HWV : ¬(PreconnectedSpace (spVOKX5K5ESF67)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h5 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact5NUKLJ2DBSWG : ¬(TopologyByExample.PathPreconnectedSpace (spVOKX5K5ESF67)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h9 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factUI4S4B6JLLKH : LocallyConnectedSpace (spVOKX5K5ESF67) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNQDZCFWX5QJK Shared01.factFNHJBOSI7ZSB («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact6TWJWZ4ARAFD : ¬(TopologyByExample.BiconnectedSpace (spVOKX5K5ESF67)) :=
  propLogicHSOW4744KAQM _ _ fact65YQOAII4HWV (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spVOKX5K5ESF67)))
private theorem factGH3RBDK24QMQ : ¬(TopologyByExample.HasCountableDispersionSet (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factXZD67S3D7S7T : ¬(TopologyByExample.HasDispersionPoint (spVOKX5K5ESF67)) :=
  propLogicBTI3WTX5LYSO _ _ factGH3RBDK24QMQ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spVOKX5K5ESF67)))
private theorem factTG7FK4J5WSPF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2SEQSCV55YZA : ¬(TotallyDisconnectedSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact46RTYCF7M6BX : ¬(TotallySeparatedSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factWO3JX56TTYEB : ¬(ZeroDimensionalSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factFDYGGLOFHOE3 : ¬(TopologyByExample.ScatteredSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3K6P3ZJTQ6LF : ¬(DiscreteTopology (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factBTMHVYK77ZRY : ¬(TopologyByExample.PunctiformSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factTSANBYBHGGI7 : ¬(ContractibleSpace (spVOKX5K5ESF67)) :=
  propLogicHSOW4744KAQM _ _ fact5NUKLJ2DBSWG (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spVOKX5K5ESF67)))
private theorem factPG7RCIO2X6SW : ¬(TopologyByExample.FixedPointProperty (spVOKX5K5ESF67)) :=
  propLogicBTI3WTX5LYSO _ _ fact65YQOAII4HWV (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spVOKX5K5ESF67)))
private theorem fact4ZMRSJDSWNJZ : ¬(CompactSpace (spVOKX5K5ESF67)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRJVTSSNZHFCN («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factNLZNFEEN5FEN : ¬(LocallyCompactSpace (spVOKX5K5ESF67)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factQRN65BIDBVPJ : SigmaCompactSpace (spVOKX5K5ESF67) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYRAJRO6SDM3F Shared01.factHNUYFAOXK2NX («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factW4GA3CAHWB7A : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factARDJK6LB22LE : ¬(TopologyByExample.HasIsolatedPoint (spVOKX5K5ESF67)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factP3LUBKOVAP6F Shared01.factFWZMXDXEEJ67 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2RLVUM7O5RBC : ¬(TopologyByExample.HomogeneousSpace (spVOKX5K5ESF67)) :=
  have _h48 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h49 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic2LQKFKYZ43WA _ _ _ _ _ Shared01.factARPEQTBSRJEB Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factZJLDOA5QU3BY : ¬(TopologyByExample.BihomogeneousSpace (spVOKX5K5ESF67)) :=
  propLogicHSOW4744KAQM _ _ fact2RLVUM7O5RBC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVOKX5K5ESF67)))
private theorem factEPMSAUNOB55Z : SecondCountableTopology (spVOKX5K5ESF67) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS5GX4FV7JWLI Shared01.factBO3QIG6P7HFA («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factVA4WAMOACYAX : T2Space (spVOKX5K5ESF67) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUXJ7D6G5HHIW Shared01.fact3AYRRJ7BMCJE («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factRXKY4HL57PHL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVOKX5K5ESF67)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factQRN65BIDBVPJ factEPMSAUNOB55Z factVA4WAMOACYAX factNLZNFEEN5FEN (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spVOKX5K5ESF67)))
private theorem factUTASRWVMHC4T : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVOKX5K5ESF67)) :=
  propLogicHSOW4744KAQM _ _ factZJLDOA5QU3BY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVOKX5K5ESF67)))
private theorem factXX3TJV2LNUGR : ¬(TopologyByExample.RigidSpace (spVOKX5K5ESF67)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMQAP24RBIRA6 : ¬(∃ o : LinearOrder (spVOKX5K5ESF67), @OrderTopology (spVOKX5K5ESF67) _ o.toPreorder) := by
  have h64 : (LocallyConnectedSpace (spVOKX5K5ESF67)) → (∃ o : LinearOrder (spVOKX5K5ESF67), @OrderTopology (spVOKX5K5ESF67) _ o.toPreorder) → (LocallyCompactSpace (spVOKX5K5ESF67)) := by
    clear * -
    let X : Type _ := spVOKX5K5ESF67
    intro h1 h2
    let : LocallyConnectedSpace (spVOKX5K5ESF67) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spVOKX5K5ESF67))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spVOKX5K5ESF67))
  have h63 : ¬(∃ o : LinearOrder (spVOKX5K5ESF67), @OrderTopology (spVOKX5K5ESF67) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spVOKX5K5ESF67), @OrderTopology (spVOKX5K5ESF67) _ o.toPreorder) (LocallyCompactSpace (spVOKX5K5ESF67)) (LocallyConnectedSpace (spVOKX5K5ESF67)) factUI4S4B6JLLKH factNLZNFEEN5FEN h64
  exact h63
private theorem fact266BUYIK5DXR : ¬(TopologyByExample.EmbeddableInRealLine (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factPVFL533X2GNO : ¬(TopologyByExample.DimAtMostOneSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factLTXVVN2ABHRG : ¬(TopologyByExample.FiniteDimensionalSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factZLFAPKQB2CDL : ¬(TopologyByExample.CountableDimensionalSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factLEECMFNYGBHZ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spVOKX5K5ESF67)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3XR3HUFZCJOV : TopologicalSpace.IsCompletelyMetrizableSpace (spVOKX5K5ESF67) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOZOYN7CDL3EK Shared01.factZMDOVVQSZ3CC («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factAAODIL6ARRQY : TopologicalSpace.SeparableSpace (spVOKX5K5ESF67) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJXJGZP5NLAMX Shared01.factRTCWSLZF2LIL («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGBBEFWNJVDV6 : Nonempty (spVOKX5K5ESF67) := by
  have h81 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  let : Nonempty (ℕ → unitInterval) := h81
  have h80 : Nonempty (spVOKX5K5ESF67) := inferInstance
  exact h80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h84 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h84
  have h83 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h84
    exact (inferInstance))
  exact h83
private theorem fact4JEBPHRY7D75 : ¬(PreconnectedSpace (spC2YPIEH7UOM4)) :=
  have _h82 : Nonempty (spVOKX5K5ESF67) := conditionGBBEFWNJVDV6
  have _h85 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factW7F7L5OZZNCW : ¬(TopologyByExample.PathPreconnectedSpace (spC2YPIEH7UOM4)) :=
  have _h88 : Nonempty (spVOKX5K5ESF67) := conditionGBBEFWNJVDV6
  have _h89 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factPPK65SPVAR27 : LocallyConnectedSpace (spC2YPIEH7UOM4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUI4S4B6JLLKH Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factFOABW6WJUIJB : ¬(TopologyByExample.BiconnectedSpace (spC2YPIEH7UOM4)) :=
  propLogicHSOW4744KAQM _ _ fact4JEBPHRY7D75 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spC2YPIEH7UOM4)))
private theorem fact5H42B5NCKJTT : ¬(TopologyByExample.HasCountableDispersionSet (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGH3RBDK24QMQ («conditional_rule.sum-has-countable-dispersion-set» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem fact7HXDHO6TJE7R : ¬(TopologyByExample.HasDispersionPoint (spC2YPIEH7UOM4)) :=
  propLogicBTI3WTX5LYSO _ _ fact5H42B5NCKJTT (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spC2YPIEH7UOM4)))
private theorem factGKZQXJF6NWKR : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTG7FK4J5WSPF («conditional_rule.sum-totally-path-disconnected» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factTM2DFJGOPM54 : ¬(TotallyDisconnectedSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2SEQSCV55YZA («conditional_rule.sum-totally-disconnected» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factFHGT7HZSWR2Y : ¬(TotallySeparatedSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact46RTYCF7M6BX («conditional_rule.sum-totally-separated» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factJWHBKUDZS4AI : ¬(ZeroDimensionalSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWO3JX56TTYEB («conditional_rule.sum-zero-dimensional» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factAEEQPWKLV6SC : ¬(TopologyByExample.ScatteredSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFDYGGLOFHOE3 («conditional_rule.sum-scattered» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factA3YLH4OGCW3K : ¬(DiscreteTopology (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3K6P3ZJTQ6LF («conditional_rule.sum-discrete» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factBU7QRZLLCDIX : ¬(TopologyByExample.PunctiformSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBTMHVYK77ZRY («conditional_rule.sum-punctiform» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factA3PTGEJVAM7C : ¬(ContractibleSpace (spC2YPIEH7UOM4)) :=
  propLogicHSOW4744KAQM _ _ factW7F7L5OZZNCW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spC2YPIEH7UOM4)))
private theorem fact7GSVBSOC5NAA : ¬(TopologyByExample.FixedPointProperty (spC2YPIEH7UOM4)) :=
  propLogicBTI3WTX5LYSO _ _ fact4JEBPHRY7D75 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spC2YPIEH7UOM4)))
private theorem fact5NVYEY7M434L : ¬(CompactSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4ZMRSJDSWNJZ («conditional_rule.sum-compact» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factYKYGEJP5P7RD : ¬(LocallyCompactSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNLZNFEEN5FEN («conditional_rule.sum-locally-compact» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem fact6MEUGVV4ADTM : SigmaCompactSpace (spC2YPIEH7UOM4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQRN65BIDBVPJ Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factRX4EAVNOLS72 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spC2YPIEH7UOM4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factJTCLE4234DJN : TopologyByExample.HasIsolatedPoint (spC2YPIEH7UOM4) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factYEWJDZOY7AZM : ¬(TopologyByExample.HomogeneousSpace (spC2YPIEH7UOM4)) :=
  have _h128 : Nonempty (spVOKX5K5ESF67) := conditionGBBEFWNJVDV6
  have _h129 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicYKPW44Q5KJOU _ _ _ _ _ fact2SEQSCV55YZA Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-mismatch-not-homogeneous» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factO7P2AJ6MI34M : ¬(TopologyByExample.BihomogeneousSpace (spC2YPIEH7UOM4)) :=
  propLogicHSOW4744KAQM _ _ factYEWJDZOY7AZM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spC2YPIEH7UOM4)))
private theorem factPZIYYK62ATY3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spC2YPIEH7UOM4)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ factAAODIL6ARRQY Shared01.factHBQD4VHIGSBB factARDJK6LB22LE Shared01.fact7MBE5QM3AHDX factRXKY4HL57PHL («conditional_rule.sum-crowded-discrete-symmetry» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factI24UHXYMDREE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spC2YPIEH7UOM4)) :=
  propLogicHSOW4744KAQM _ _ factO7P2AJ6MI34M (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spC2YPIEH7UOM4)))
private theorem factFCOBG5PBSCOB : ¬(TopologyByExample.RigidSpace (spC2YPIEH7UOM4)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4ZLWLQYZIEIK : ¬(∃ o : LinearOrder (spC2YPIEH7UOM4), @OrderTopology (spC2YPIEH7UOM4) _ o.toPreorder) := by
  have h140 : (LocallyConnectedSpace (spC2YPIEH7UOM4)) → (∃ o : LinearOrder (spC2YPIEH7UOM4), @OrderTopology (spC2YPIEH7UOM4) _ o.toPreorder) → (LocallyCompactSpace (spC2YPIEH7UOM4)) := by
    clear * -
    let X : Type _ := spC2YPIEH7UOM4
    intro h1 h2
    let : LocallyConnectedSpace (spC2YPIEH7UOM4) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spC2YPIEH7UOM4))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spC2YPIEH7UOM4))
  have h139 : ¬(∃ o : LinearOrder (spC2YPIEH7UOM4), @OrderTopology (spC2YPIEH7UOM4) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spC2YPIEH7UOM4), @OrderTopology (spC2YPIEH7UOM4) _ o.toPreorder) (LocallyCompactSpace (spC2YPIEH7UOM4)) (LocallyConnectedSpace (spC2YPIEH7UOM4)) factPPK65SPVAR27 factYKYGEJP5P7RD h140
  exact h139
private theorem factBVS7Z5PWMY5I : ¬(TopologyByExample.EmbeddableInRealLine (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact266BUYIK5DXR («conditional_rule.sum-embeddable-in-real-line» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factRWDBFARNCO2A : ¬(TopologyByExample.DimAtMostOneSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPVFL533X2GNO («conditional_rule.sum-dim-at-most-one» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factLYCBXHZOTU23 : ¬(TopologyByExample.FiniteDimensionalSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLTXVVN2ABHRG («conditional_rule.sum-finite-dimensional» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factN2NU3XYMP65J : ¬(TopologyByExample.CountableDimensionalSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZLFAPKQB2CDL («conditional_rule.sum-countable-dimensional» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem fact3IB3TCK3SSQZ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spC2YPIEH7UOM4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLEECMFNYGBHZ («conditional_rule.sum-weakly-infinite-dimensional» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factDRACUKSZIT7T : TopologicalSpace.IsCompletelyMetrizableSpace (spC2YPIEH7UOM4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3XR3HUFZCJOV Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
private theorem factO6OVXTI7T7HS : TopologicalSpace.SeparableSpace (spC2YPIEH7UOM4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAAODIL6ARRQY Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (spVOKX5K5ESF67)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSADU7DVSWAMH : Nonempty (ℕ → ℝ) := by
  have h156 : Nonempty (ℕ → ℝ) := inferInstance
  exact h156
private theorem fact7NCE4QNZSGSX : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h157 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h158 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factLV3UJL7DHFEY : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h161 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h162 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factYSDKNFYBCRD7 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic6RLDBZNO3LSF _ _ _ Shared01.fact7DCE5OJAYXNO Shared01.factGL3NJRTX2I7V («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem factM3RQKN57OLWU : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factYSDKNFYBCRD7 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factMRMCZMEBHOCW : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ fact7NCE4QNZSGSX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact6MOU4W3U26MM : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem factDDLOTSDXHNDH : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact6MOU4W3U26MM («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factLJGRKGQG6EN3 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factDDLOTSDXHNDH (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact657U7IQ2QLBM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factDQMQPY6ZDENH («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem factS4IVH6O5H72B : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact657U7IQ2QLBM («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factRDKRZTJ2HY2Q : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNL6WZINCSBOQ («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem factTKROGV6RAEQ7 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factRDKRZTJ2HY2Q («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factDEIWCVNVSXVX : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact5NAPMU2TGSHO («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem factBWF5ZQFPJFCE : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDEIWCVNVSXVX («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factEE4CLGCIJQKI : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factPSEDOHEBRWAM («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact5FIAQT6HMVPI : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEE4CLGCIJQKI («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact4IGG6PHLSY5T : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared01.factYKIZMQEO6HX5 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact3Q4DNPFAH6LJ : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4IGG6PHLSY5T («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factGETCK3A3F3AO : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared01.factYKIZMQEO6HX5 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem factZ53K6XS46KKU : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGETCK3A3F3AO («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factUQT4WQHMHBF4 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.fact6YMX73T23BJ4 («conditional_rule.countable-power-punctiform-reflection» (X := (ℝ)))
private theorem factCHCGQZ7S4GXW : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUQT4WQHMHBF4 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factKX4FK3BW64HB : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factLV3UJL7DHFEY (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem factDHVXY4WAVZK3 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ fact7NCE4QNZSGSX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem factQYY5MQUMXHDH : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factORBRTPO755C3 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem factYATG63EUN3IG : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQYY5MQUMXHDH («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factE2P7EWTN2AXP : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogicKMP7PUMGC7WI _ _ _ Shared01.factORBRTPO755C3 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
private theorem factC4GXA3XKUCSW : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factE2P7EWTN2AXP («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factJRHNZX4R3UDF : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic5ZRIUPBRTMDM _ _ Shared01.factORBRTPO755C3 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem factVGKC4VIPFP56 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJRHNZX4R3UDF («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact5H5USBRDHJQ4 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factRG6COE63GBVX : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factEDKHJA43SFQQ : PreconnectedSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared01.factGL3NJRTX2I7V («conditional_rule.countable-power-connected» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKJX23AQZBPMW : Nontrivial (ℕ → ℝ) := by
  have h225 : Nontrivial (ℕ → ℝ) := inferInstance
  exact h225
private theorem fact36X7AET7K6O2 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h226 : Nontrivial (ℕ → ℝ) := conditionKJX23AQZBPMW
  have _h227 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ factEDKHJA43SFQQ Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factAPYQ7ANOAX6F : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ fact36X7AET7K6O2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem factN37GVEURTHEC : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
private theorem factE3UF2CHSMPHL : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factN37GVEURTHEC Shared01.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact6CHXPBMP4KVG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factAPYQ7ANOAX6F (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem factYBXDWCAA3NHL : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factZV3LPOKLV3CB : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact2DAQQPSB2EQA (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact4GRTO4HDN3FV : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) :=
  have _h240 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic24Q66QM3P5G6 _ _ _ _ _ factEDKHJA43SFQQ factZV3LPOKLV3CB Shared01.factDQORMFDCDOSA factQYY5MQUMXHDH («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact4QP3ZRXUPCXD : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem factPAX5DO5YTEQL : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4QP3ZRXUPCXD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact2KWUSGUXN3ZB : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogicWSOL3WWAK5UO _ _ _ _ _ Shared01.factL2R2SRW6CPR6 Shared01.factDQMQPY6ZDENH («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
private theorem factD5XVU5EQR2K5 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogicHSOW4744KAQM _ _ fact2KWUSGUXN3ZB (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem factNRK23OOEVBJN : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factD5XVU5EQR2K5 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factADRZV6CJCMPS : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factHJOR7KBBGYRF : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogicWCWUF5FBZ7WC _ _ _ _ _ Shared01.factL2R2SRW6CPR6 Shared01.factDQMQPY6ZDENH («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
private theorem factZHIAO2OJ2QAU : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factFZD5FG33RSJP : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem factLJSXHQVZWZSD : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact3J3KNAJMNSYU : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared01.factEBUKQLY4W6LC («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem factHJ7NLQP4DI6A : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ fact3J3KNAJMNSYU Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem factGUYY32KZSILW : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared01.factYCIQSXHZHR55 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem factJXPH4HFIXHS6 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factGUYY32KZSILW Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h269 : Nonempty (ℕ → Bool) := inferInstance
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLQSRM4TKHWOE : Nonempty ((ℕ → Bool) ⊕ (Bool)) := by
  have h270 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h270
  have h268 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  exact h268
private theorem factGCCUZ47DTQAL : ¬(PreconnectedSpace (spH3I6RM3GBJYO)) :=
  have _h267 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h271 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := conditionLQSRM4TKHWOE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factH6ICN5CFSS57 : ¬(TopologyByExample.PathPreconnectedSpace (spH3I6RM3GBJYO)) :=
  have _h274 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h275 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := conditionLQSRM4TKHWOE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factYMJSFRDBR62F : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factE25OS3J7ZUVE : ¬(LocallyConnectedSpace (spH3I6RM3GBJYO)) :=
  propLogicAHF5TYLWUN4T _ _ _ factYMJSFRDBR62F («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact2FES5NR56HDN : ¬(TopologyByExample.BiconnectedSpace (spH3I6RM3GBJYO)) :=
  propLogicHSOW4744KAQM _ _ factGCCUZ47DTQAL (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spH3I6RM3GBJYO)))
private theorem factHXE5X5W4N2OX : ¬(TopologyByExample.HasCountableDispersionSet (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factDJ7GVEWLGCWA : ¬(TopologyByExample.HasDispersionPoint (spH3I6RM3GBJYO)) :=
  propLogicBTI3WTX5LYSO _ _ factHXE5X5W4N2OX (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spH3I6RM3GBJYO)))
private theorem factZECNBVGS7DRO : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact37HGS7Q3FQ22 : ¬(TotallyDisconnectedSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factHEIUNUD2V2UC : ¬(TotallySeparatedSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factUR545QMEHPW6 : ¬(ZeroDimensionalSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factBHOYM2QBP5TI : ¬(TopologyByExample.ScatteredSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factQD4TKPEIH2WC : ¬(DiscreteTopology (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factQLNZZNYKP6CP : ¬(TopologyByExample.PunctiformSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factJ5DCQCFENFL6 : ¬(ContractibleSpace (spH3I6RM3GBJYO)) :=
  propLogicHSOW4744KAQM _ _ factH6ICN5CFSS57 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spH3I6RM3GBJYO)))
private theorem factWWYDA7RFLNFT : ¬(TopologyByExample.FixedPointProperty (spH3I6RM3GBJYO)) :=
  propLogicBTI3WTX5LYSO _ _ factGCCUZ47DTQAL (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spH3I6RM3GBJYO)))
private theorem factAIMHPUDNVZ5B : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact6II5ME4XKROU : CompactSpace (spH3I6RM3GBJYO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factEL2EPMZAK7SA factAIMHPUDNVZ5B («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factYOIUCELHAO3E : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factY3BHGIQDKDMZ : LocallyCompactSpace (spH3I6RM3GBJYO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factARPEQTBSRJEB factYOIUCELHAO3E («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factNQY6IMUWMDR2 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factVX44IMPK54H2 : SigmaCompactSpace (spH3I6RM3GBJYO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYRAJRO6SDM3F factNQY6IMUWMDR2 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact2SBDR5XZNX6V : ¬(TopologyByExample.NowhereLocallyCompactSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factACZU5LMLX4AF : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factUY7C6AJ24JI2 : TopologyByExample.HasIsolatedPoint (spH3I6RM3GBJYO) :=
  propLogicJ4VH2HYOUXGF _ _ _ factACZU5LMLX4AF («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factI5ITKZO5Y7DQ : ¬(TopologyByExample.HomogeneousSpace (spH3I6RM3GBJYO)) :=
  have _h324 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h325 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := conditionLQSRM4TKHWOE
  propLogic3ER27UTIWHRY _ _ _ Shared01.factNQDZCFWX5QJK factYMJSFRDBR62F («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factNNOFPOZRLD7H : ¬(TopologyByExample.BihomogeneousSpace (spH3I6RM3GBJYO)) :=
  propLogicHSOW4744KAQM _ _ factI5ITKZO5Y7DQ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spH3I6RM3GBJYO)))
private theorem factRIXNGIQ2P64N : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factVDT2UMRDJT5N Shared01.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factG2MTYJ425YYF : TopologyByExample.CountableDenseHomogeneousSpace (spH3I6RM3GBJYO) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factGR4MK4YAUWN7 factRIXNGIQ2P64N (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact4MLAD2HVD6J7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spH3I6RM3GBJYO)) :=
  propLogicHSOW4744KAQM _ _ factNNOFPOZRLD7H (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spH3I6RM3GBJYO)))
private theorem fact7EYHCTOM5EII : ¬(TopologyByExample.RigidSpace (spH3I6RM3GBJYO)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factF5KKJUWCZRPC : ¬(∃ o : LinearOrder (spH3I6RM3GBJYO), @OrderTopology (spH3I6RM3GBJYO) _ o.toPreorder) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ Shared01.factEL2EPMZAK7SA factAIMHPUDNVZ5B Shared01.fact4CGH4JKYOKJ2 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact4MALBHKCYXV6 : ¬(TopologyByExample.EmbeddableInRealLine (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factWGLDF27B6RQF : ¬(TopologyByExample.DimAtMostOneSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factVQOKMEQWK4ET : ¬(TopologyByExample.FiniteDimensionalSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factXOWS6J6PXXYP : ¬(TopologyByExample.CountableDimensionalSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factAZNB2REA6BE5 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spH3I6RM3GBJYO)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factJQBVNPXNOVNT : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factFG3TCGHOJEX2 : TopologicalSpace.IsCompletelyMetrizableSpace (spH3I6RM3GBJYO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factOZOYN7CDL3EK factJQBVNPXNOVNT («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factCUTSLUMMYR3T : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factQUDUWYTNLBUK : TopologicalSpace.SeparableSpace (spH3I6RM3GBJYO) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factJXJGZP5NLAMX factCUTSLUMMYR3T («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem factOTQH5GCEK2U4 : ¬(PreconnectedSpace (spQ6JOEFGLWHJP)) :=
  have _h358 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h359 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factVVNLMXVGWMKZ : ¬(TopologyByExample.PathPreconnectedSpace (spQ6JOEFGLWHJP)) :=
  have _h362 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h363 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact35WQLDTBIHPC : LocallyConnectedSpace (spQ6JOEFGLWHJP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJIKAH2LTSILV Shared01.factNQDZCFWX5QJK («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factKRUG57YFOG3P : ¬(TopologyByExample.BiconnectedSpace (spQ6JOEFGLWHJP)) :=
  propLogicHSOW4744KAQM _ _ factOTQH5GCEK2U4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spQ6JOEFGLWHJP)))
private theorem factFBJSR4KTN4RP : ¬(TopologyByExample.HasCountableDispersionSet (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factYO6NDI7I2FTI : ¬(TopologyByExample.HasDispersionPoint (spQ6JOEFGLWHJP)) :=
  propLogicBTI3WTX5LYSO _ _ factFBJSR4KTN4RP (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spQ6JOEFGLWHJP)))
private theorem factU5YI2HSIOBIU : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact3P44UZTT6HDV : ¬(TotallyDisconnectedSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factPVFZOXBKHJFO : ¬(TotallySeparatedSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factIFYG3WL7LLGS : ¬(ZeroDimensionalSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact2O2RKD6VR4LR : ¬(TopologyByExample.ScatteredSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factQ33UIV6WIACW : ¬(DiscreteTopology (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factDDX5H56SA23F : ¬(TopologyByExample.PunctiformSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factBRWOIF7LYBVE : ¬(ContractibleSpace (spQ6JOEFGLWHJP)) :=
  propLogicHSOW4744KAQM _ _ factVVNLMXVGWMKZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spQ6JOEFGLWHJP)))
private theorem fact7SCLCBMIIKLR : ¬(TopologyByExample.FixedPointProperty (spQ6JOEFGLWHJP)) :=
  propLogicBTI3WTX5LYSO _ _ factOTQH5GCEK2U4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQ6JOEFGLWHJP)))
private theorem factN4B27TAPAIM2 : CompactSpace (spQ6JOEFGLWHJP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDQORMFDCDOSA Shared01.factEL2EPMZAK7SA («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factQUOS6X74DIVN : LocallyCompactSpace (spQ6JOEFGLWHJP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVMBVCLNHS643 Shared01.factARPEQTBSRJEB («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact5WCOJCPR3GUI : SigmaCompactSpace (spQ6JOEFGLWHJP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7IHJAARVWI4J Shared01.factYRAJRO6SDM3F («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factT5GKJXD6RHL2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQ6JOEFGLWHJP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact2OSQFQ2DNG4Q : TopologyByExample.HasIsolatedPoint (spQ6JOEFGLWHJP) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factAFJGFZI64LCB : ¬(TopologyByExample.HomogeneousSpace (spQ6JOEFGLWHJP)) :=
  have _h402 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h403 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared01.factZ3ROQCLJ63DT Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact7T3DQ4ELM5ZA : ¬(TopologyByExample.BihomogeneousSpace (spQ6JOEFGLWHJP)) :=
  propLogicHSOW4744KAQM _ _ factAFJGFZI64LCB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQ6JOEFGLWHJP)))
private theorem factX4AWUDEONFP2 : TopologyByExample.CountableDenseHomogeneousSpace (spQ6JOEFGLWHJP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact5HGB5JK5XPOU Shared01.factGR4MK4YAUWN7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact5PB57PD4QKJB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQ6JOEFGLWHJP)) :=
  propLogicHSOW4744KAQM _ _ fact7T3DQ4ELM5ZA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQ6JOEFGLWHJP)))
private theorem factWRIOBIH42EAW : ¬(TopologyByExample.RigidSpace (spQ6JOEFGLWHJP)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factYPFF5A24VW63 : ¬(∃ o : LinearOrder (spQ6JOEFGLWHJP), @OrderTopology (spQ6JOEFGLWHJP) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factDQORMFDCDOSA Shared01.factEL2EPMZAK7SA Shared01.fact4CGH4JKYOKJ2 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact2E2ZDYIA7RVK : ¬(TopologyByExample.EmbeddableInRealLine (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact6GRNOG3QRVZX : ¬(TopologyByExample.DimAtMostOneSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factFUJGLJVHTPHM : ¬(TopologyByExample.FiniteDimensionalSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factF4QDQKX3KQKY : ¬(TopologyByExample.CountableDimensionalSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factOORZIMH242D7 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spQ6JOEFGLWHJP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factTHEHSSQY3G77 : TopologicalSpace.IsCompletelyMetrizableSpace (spQ6JOEFGLWHJP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4NCCQX6AJKOT Shared01.factOZOYN7CDL3EK («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem factJV4DZVOVIBSR : TopologicalSpace.SeparableSpace (spQ6JOEFGLWHJP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHBQD4VHIGSBB Shared01.factJXJGZP5NLAMX («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWM6LWWO56NMX : Nonempty TopologyByExample.RigidSquare := by
  have h431 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h431
private theorem factGOH5D6USJMVD : ¬(PreconnectedSpace (spMEANAEIDRQRO)) :=
  have _h430 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h432 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factIYJNOJUSIN65 : ¬(TopologyByExample.PathPreconnectedSpace (spMEANAEIDRQRO)) :=
  have _h435 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h436 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7SIMYLZ75VH3 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factK2WTCZQ7HAN4 : LocallyConnectedSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJIKAH2LTSILV Shared01.factAL3ISVXPI4FE (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factAIBPZJZTMX3I : ¬(TopologyByExample.BiconnectedSpace (spMEANAEIDRQRO)) :=
  have _h441 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h442 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7UXGMLMFPG3S («conditional_rule.product-biconnected-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factFHTCNR3CKOQN : ¬(TopologyByExample.HasDispersionPoint (spMEANAEIDRQRO)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLEUEWRP47GMS («conditional_rule.product-has-dispersion-point-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factPNQLO3WPVRB6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spMEANAEIDRQRO)) :=
  have _h447 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h448 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBZIXS7P5OS2R («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factDDT52XZTKL3Y : ¬(TotallyDisconnectedSpace (spMEANAEIDRQRO)) :=
  have _h451 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h452 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact23LAGY4GUXUY («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factNPQEJWGX3ZCB : ¬(TotallySeparatedSpace (spMEANAEIDRQRO)) :=
  have _h455 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h456 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXSHB6T3VCXDS («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factAW7FFJH2UHJO : ¬(ZeroDimensionalSpace (spMEANAEIDRQRO)) :=
  have _h459 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h460 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJWOUX7XWTHEB («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factKRPAET62UV7U : ¬(TopologyByExample.ScatteredSpace (spMEANAEIDRQRO)) :=
  have _h463 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h464 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWKNQONNLHSMF («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factTC6Y2HHZ6MGP : ¬(DiscreteTopology (spMEANAEIDRQRO)) :=
  have _h467 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared01.factTBARWCBNV3TJ («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factWPN3P5A7LCUE : ¬(TopologyByExample.PunctiformSpace (spMEANAEIDRQRO)) :=
  have _h470 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h471 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicJTINVRQPEKBV _ _ _ Shared01.factN72QGPLBZWXQ («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factZIOQ6RLQKYKD : ¬(TopologyByExample.HasCountableDispersionSet (spMEANAEIDRQRO)) :=
  have _h474 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h475 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicJTINVRQPEKBV _ _ _ Shared01.factGMTBGSIZPCZE («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factSIW4XK4XTTIU : ¬(ContractibleSpace (spMEANAEIDRQRO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQVOHYBF2FZE6 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factUUNA652Y44O3 : ¬(TopologyByExample.FixedPointProperty (spMEANAEIDRQRO)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6UGMLAWJWQMX («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factZISXAD33YTPL : CompactSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factDQORMFDCDOSA Shared01.factDM6I6SGKD7C6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factYAJJEXRS4SRK : LocallyCompactSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVMBVCLNHS643 Shared01.factPGHJYHMYAZJO (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factJUF2KRGJYI2B : SigmaCompactSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7IHJAARVWI4J Shared01.factKX45VQAOYXSO (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factIEFHXXVS3OPV : ¬(TopologyByExample.NowhereLocallyCompactSpace (spMEANAEIDRQRO)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factW2WRIPCSCDLL Shared01.factPWC4K7GJXNT4 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factTYRFVCU3TYID : ¬(TopologyByExample.HasIsolatedPoint (spMEANAEIDRQRO)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPK5SQBJWZM3G («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factDXZXX3OPDD5F : ¬(TopologyByExample.HomogeneousSpace (spMEANAEIDRQRO)) :=
  have _h492 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h493 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicQT4H7UXAGZR5 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factZ3ROQCLJ63DT Shared01.factSZHDPGU4N6ZX Shared01.fact5B7LAJITDEH4 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3HLWNXDDWRH6 : ¬(TopologyByExample.BihomogeneousSpace (spMEANAEIDRQRO)) :=
  propLogicHSOW4744KAQM _ _ factDXZXX3OPDD5F (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMEANAEIDRQRO)))
private theorem factDQA4RQT734MO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spMEANAEIDRQRO)) :=
  have _h498 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h499 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicZCB23OHFVZMP _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factZ3ROQCLJ63DT Shared01.factHBQD4VHIGSBB Shared01.factSZHDPGU4N6ZX Shared01.factTE6CO62U5L7J Shared01.fact5B7LAJITDEH4 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factQEWBMBVNWCJ7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMEANAEIDRQRO)) :=
  propLogicHSOW4744KAQM _ _ fact3HLWNXDDWRH6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spMEANAEIDRQRO)))
private theorem factO6KG2YQNKFDW : ¬(TopologyByExample.RigidSpace (spMEANAEIDRQRO)) :=
  have _h504 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h505 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factSLUWBSDXBKTV : ¬(∃ o : LinearOrder (spMEANAEIDRQRO), @OrderTopology (spMEANAEIDRQRO) _ o.toPreorder) :=
  have _h508 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h509 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factDM6I6SGKD7C6 Shared01.fact4YJUOTCGMGOU («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact4CV7NBWA5OJI : ¬(TopologyByExample.EmbeddableInRealLine (spMEANAEIDRQRO)) :=
  have _h512 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h513 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicJTINVRQPEKBV _ _ _ Shared01.factHDIPKDJR7POB («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3UJRKQWIOYTW : ¬(TopologyByExample.DimAtMostOneSpace (spMEANAEIDRQRO)) :=
  have _h516 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h517 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicJTINVRQPEKBV _ _ _ Shared01.factXSQCGGVWBCWI («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factE7PO7L5H5I67 : TopologyByExample.FiniteDimensionalSpace (spMEANAEIDRQRO) :=
  propLogicOEBMWQOFVK6O _ _ _ _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factJLCILHQU55O2 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact6JZNCMA7WG7D : TopologyByExample.CountableDimensionalSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factXX2IP5AIBPUC Shared01.fact2YPTSUVSKELW (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factFSBSZ7A5MU7A : NormalSpace (spMEANAEIDRQRO) :=
  have _h525 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic4OFN7ABRPNTA _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factNYNLM2I2XZFZ («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factXQJAXRTPPC3B : TopologyByExample.WeaklyInfiniteDimensionalSpace (spMEANAEIDRQRO) :=
  propLogicIRMZMUXRMMDI _ _ _ factFSBSZ7A5MU7A factE7PO7L5H5I67 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spMEANAEIDRQRO)))
private theorem factHPAOHEB4GCSY : TopologicalSpace.IsCompletelyMetrizableSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact4NCCQX6AJKOT Shared01.factHN6K5S4OXV2G (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factCOAQJL7ZCN3S : TopologicalSpace.SeparableSpace (spMEANAEIDRQRO) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factHBQD4VHIGSBB Shared01.fact6PRJAVDBNA2P (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factRHBEFKUTN5FZ : ¬(PreconnectedSpace (spFRXVZJWBQP7Y)) :=
  have _h533 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h534 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factRETNK4MCY4TR : ¬(TopologyByExample.PathPreconnectedSpace (spFRXVZJWBQP7Y)) :=
  have _h537 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h538 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact47SL57I3YAIA : LocallyConnectedSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJIKAH2LTSILV Shared01.factAL3ISVXPI4FE («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3DFYSJYVWA6V : ¬(TopologyByExample.BiconnectedSpace (spFRXVZJWBQP7Y)) :=
  propLogicHSOW4744KAQM _ _ factRHBEFKUTN5FZ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spFRXVZJWBQP7Y)))
private theorem factGLJA4AVB5A45 : ¬(TopologyByExample.HasCountableDispersionSet (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGMTBGSIZPCZE («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factEUGTGBGRKUFH : ¬(TopologyByExample.HasDispersionPoint (spFRXVZJWBQP7Y)) :=
  propLogicBTI3WTX5LYSO _ _ factGLJA4AVB5A45 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spFRXVZJWBQP7Y)))
private theorem factH635RTWUSBIF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBZIXS7P5OS2R («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factUPUWQ45VLL76 : ¬(TotallyDisconnectedSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact23LAGY4GUXUY («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factO2SF3ART6SYE : ¬(TotallySeparatedSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXSHB6T3VCXDS («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factCSPN2ZPXJWFM : ¬(ZeroDimensionalSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJWOUX7XWTHEB («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factY2KBTRLTFUXA : ¬(TopologyByExample.ScatteredSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWKNQONNLHSMF («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3SWONI5RKNTK : ¬(DiscreteTopology (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTBARWCBNV3TJ («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factNXENAGXH7NIU : ¬(TopologyByExample.PunctiformSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factN72QGPLBZWXQ («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factB3HQPCF56ECN : ¬(ContractibleSpace (spFRXVZJWBQP7Y)) :=
  propLogicHSOW4744KAQM _ _ factRETNK4MCY4TR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spFRXVZJWBQP7Y)))
private theorem factNOKU3VLXE7C7 : ¬(TopologyByExample.FixedPointProperty (spFRXVZJWBQP7Y)) :=
  propLogicBTI3WTX5LYSO _ _ factRHBEFKUTN5FZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spFRXVZJWBQP7Y)))
private theorem factHWTL3NCIYKVC : CompactSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDQORMFDCDOSA Shared01.factDM6I6SGKD7C6 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factXSLO7DL2FUFP : LocallyCompactSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVMBVCLNHS643 Shared01.factPGHJYHMYAZJO («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factNKIDR5HCAFT7 : SigmaCompactSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7IHJAARVWI4J Shared01.factKX45VQAOYXSO («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factGEMAYFCK2XNC : ¬(TopologyByExample.NowhereLocallyCompactSpace (spFRXVZJWBQP7Y)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3H27OAVAJ3E4 : TopologyByExample.HasIsolatedPoint (spFRXVZJWBQP7Y) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWKMCAYL74ZIN : Nontrivial TopologyByExample.RigidSquare := by
  have h578 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h578
private theorem factPNXIUOEOU535 : ¬(TopologyByExample.HomogeneousSpace (spFRXVZJWBQP7Y)) :=
  have _h577 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h579 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factZ3ROQCLJ63DT Shared01.factSZHDPGU4N6ZX («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factMIOHYAOLJMD3 : ¬(TopologyByExample.BihomogeneousSpace (spFRXVZJWBQP7Y)) :=
  propLogicHSOW4744KAQM _ _ factPNXIUOEOU535 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spFRXVZJWBQP7Y)))
private theorem factWN3B6TYAGNFG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spFRXVZJWBQP7Y)) :=
  have _h584 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h585 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ Shared01.factHBQD4VHIGSBB Shared01.fact6PRJAVDBNA2P Shared01.factZ3ROQCLJ63DT Shared01.factSZHDPGU4N6ZX Shared01.factRZLCEUUYAKTS («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factOKEZXXEN5DZV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spFRXVZJWBQP7Y)) :=
  propLogicHSOW4744KAQM _ _ factMIOHYAOLJMD3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spFRXVZJWBQP7Y)))
private theorem factE3U5UWCBNEQT : ¬(TopologyByExample.RigidSpace (spFRXVZJWBQP7Y)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factO7RLN7FKHCG5 : ¬(∃ o : LinearOrder (spFRXVZJWBQP7Y), @OrderTopology (spFRXVZJWBQP7Y) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factDQORMFDCDOSA Shared01.factDM6I6SGKD7C6 Shared01.fact4YJUOTCGMGOU («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factMCK7TNCKL7HK : ¬(TopologyByExample.EmbeddableInRealLine (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHDIPKDJR7POB («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factCCPIY6IGX6MP : ¬(TopologyByExample.DimAtMostOneSpace (spFRXVZJWBQP7Y)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXSQCGGVWBCWI («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factB2S2MRQFF2LU : TopologyByExample.FiniteDimensionalSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJWC7VIN4CLB2 Shared01.factJLCILHQU55O2 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factFY6HDXATJUUL : TopologyByExample.CountableDimensionalSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXX2IP5AIBPUC Shared01.fact2YPTSUVSKELW («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factVPRBAPS4TWOM : TopologyByExample.WeaklyInfiniteDimensionalSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factS7ZCFE72PA3K Shared01.factZUPP5U53HMLQ («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factZ47HAIZZCSVD : TopologicalSpace.IsCompletelyMetrizableSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4NCCQX6AJKOT Shared01.factHN6K5S4OXV2G («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factJEYJ5AZAHFH6 : TopologicalSpace.SeparableSpace (spFRXVZJWBQP7Y) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHBQD4VHIGSBB Shared01.fact6PRJAVDBNA2P («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h609 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h609
private theorem factFRWY4TBJMPFT : ¬(PreconnectedSpace (spP5ZJTAHB7M3M)) :=
  have _h608 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h610 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factRD5HHKFURCVK : ¬(TopologyByExample.PathPreconnectedSpace (spP5ZJTAHB7M3M)) :=
  have _h613 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h614 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factNJH36SJFAZ53 : ¬(LocallyConnectedSpace (spP5ZJTAHB7M3M)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factKGZDQQGH2OIM : ¬(TopologyByExample.BiconnectedSpace (spP5ZJTAHB7M3M)) :=
  propLogicHSOW4744KAQM _ _ factFRWY4TBJMPFT (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spP5ZJTAHB7M3M)))
private theorem fact2S4BTONPS7FK : T1Space (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factZOR4BNRAW66J («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factRGAAFVY4VEOI : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spP5ZJTAHB7M3M)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3VY4WLRSAHOD («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factK4NBXSW66FMY : ¬(TopologyByExample.HasDispersionPoint (spP5ZJTAHB7M3M)) :=
  propLogicNXLAYIACK4BU _ _ _ fact2S4BTONPS7FK factRGAAFVY4VEOI (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spP5ZJTAHB7M3M)))
private theorem factQGYWQKHCXKQT : ¬(TotallyDisconnectedSpace (spP5ZJTAHB7M3M)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM4PZJ2ZUL7AE («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact56ARZLMWZZYM : ¬(TotallySeparatedSpace (spP5ZJTAHB7M3M)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factXBT44SS75GQ7 : ¬(ZeroDimensionalSpace (spP5ZJTAHB7M3M)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2ZUTREKQ6MDB («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factTZ2IVQUHGJ4P : ¬(TopologyByExample.ScatteredSpace (spP5ZJTAHB7M3M)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5YX57WKN47BR : ¬(DiscreteTopology (spP5ZJTAHB7M3M)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factYZSZMD4AOHAM : ¬(TopologyByExample.PunctiformSpace (spP5ZJTAHB7M3M)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4ATK6ZD5QV23 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factRNWNNWRJHF6P : TopologyByExample.HasCountableDispersionSet (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factYLCXRUTIPU5L («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factPWVTD75BHEWK : ¬(ContractibleSpace (spP5ZJTAHB7M3M)) :=
  propLogicHSOW4744KAQM _ _ factRD5HHKFURCVK (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spP5ZJTAHB7M3M)))
private theorem factOSLXJMR6GFO5 : ¬(TopologyByExample.FixedPointProperty (spP5ZJTAHB7M3M)) :=
  propLogicBTI3WTX5LYSO _ _ factFRWY4TBJMPFT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spP5ZJTAHB7M3M)))
private theorem fact2B6CMSG4CYWN : CompactSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factJ3UC2RHH7UXC («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5WF7LY4ND3WR : LocallyCompactSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factL7CWIFC6KQ4S («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factIM5AQ33IYFSS : SigmaCompactSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factKV4EFRE4USZN («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factOMMPP257AZ3F : ¬(TopologyByExample.NowhereLocallyCompactSpace (spP5ZJTAHB7M3M)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factRHFXDT2UNJ3I : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factTVPPVCXOZJQN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem factMHQJOWJFUAW4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factZOR4BNRAW66J factRHFXDT2UNJ3I (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact3PWZXMSDIRJQ : ¬(TopologyByExample.HasIsolatedPoint (spP5ZJTAHB7M3M)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3U4CR55TYHCD factMHQJOWJFUAW4 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63QZDCAEQGTF : Nontrivial TopologyByExample.RigidDendrite := by
  have h660 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h660
private theorem factCXWY6QOT25BI : ¬(TopologyByExample.HomogeneousSpace (spP5ZJTAHB7M3M)) :=
  have _h659 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h661 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.fact23SI44P6WRE5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factN7627OFKHSPT : ¬(TopologyByExample.BihomogeneousSpace (spP5ZJTAHB7M3M)) :=
  propLogicHSOW4744KAQM _ _ factCXWY6QOT25BI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spP5ZJTAHB7M3M)))
private theorem factAYFPIEYTUVUG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spP5ZJTAHB7M3M)) :=
  have _h666 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h667 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factKUXIFN5RZK33 Shared01.factY4JKAKQJQ4AV Shared01.fact23SI44P6WRE5 Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact3SHJZBJEHMAE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spP5ZJTAHB7M3M)) :=
  propLogicHSOW4744KAQM _ _ factN7627OFKHSPT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spP5ZJTAHB7M3M)))
private theorem factO4A5VMTOF4RY : ¬(TopologyByExample.RigidSpace (spP5ZJTAHB7M3M)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52YGXFR6FJTY : ¬(∃ o : LinearOrder (spP5ZJTAHB7M3M), @OrderTopology (spP5ZJTAHB7M3M) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factJ3UC2RHH7UXC Shared01.factLYBU27RU4FWY («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact3AOQBIBBCXBL : ¬(TopologyByExample.EmbeddableInRealLine (spP5ZJTAHB7M3M)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factD4TATKTA5UQ2 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factF3PZRS24F7UB : TopologyByExample.DimAtMostOneSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.factHMRJB5UTK4CT («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factFKXHOOFKLFDL : TopologyByExample.FiniteDimensionalSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factZIXPL2TRMJH3 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factHB2B52L3LADQ : TopologyByExample.CountableDimensionalSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factAOOGWMPHJ2WH («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factPKNN7R3RRR4B : TopologyByExample.WeaklyInfiniteDimensionalSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factSGXHSJOIP2FC («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factGSCVFDBDLPEB : TopologicalSpace.IsCompletelyMetrizableSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factBHEO7RU42RHV («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factTSYCKUDOBC2T : TopologicalSpace.SeparableSpace (spP5ZJTAHB7M3M) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factKUXIFN5RZK33 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factMPZFXTPZHIAM : ¬(PreconnectedSpace (sp53SDRLT7ZAIB)) :=
  have _h690 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h691 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicEORSNBC7IGRK _ _ _ Shared01.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factYS7TKLZDBCSL : ¬(TopologyByExample.PathPreconnectedSpace (sp53SDRLT7ZAIB)) :=
  have _h694 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h695 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7SIMYLZ75VH3 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact5YX3NL5DUVWC : LocallyConnectedSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact2MCFDMHWQWU4 Shared01.factJIKAH2LTSILV (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factA7VGSES6K63Z : ¬(TopologyByExample.BiconnectedSpace (sp53SDRLT7ZAIB)) :=
  have _h700 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h701 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact7UXGMLMFPG3S («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factBNYWGPXV76LJ : ¬(TopologyByExample.HasDispersionPoint (sp53SDRLT7ZAIB)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLEUEWRP47GMS («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factBQZL2FYG6IZT : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53SDRLT7ZAIB)) :=
  have _h706 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h707 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3VY4WLRSAHOD («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factVBV57IXBP2XH : ¬(TotallyDisconnectedSpace (sp53SDRLT7ZAIB)) :=
  have _h710 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h711 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM4PZJ2ZUL7AE («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factHLNNWEVM5EFG : ¬(TotallySeparatedSpace (sp53SDRLT7ZAIB)) :=
  have _h714 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h715 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact3M2IMURS37Y7 : ¬(ZeroDimensionalSpace (sp53SDRLT7ZAIB)) :=
  have _h718 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h719 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2ZUTREKQ6MDB («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factQA7W7OZNEV4F : ¬(TopologyByExample.ScatteredSpace (sp53SDRLT7ZAIB)) :=
  have _h722 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h723 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSYGIYOP2NSBF («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factWEEQGWZ2CMFJ : ¬(DiscreteTopology (sp53SDRLT7ZAIB)) :=
  have _h726 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact3W4HCFE2WRUQ : ¬(TopologyByExample.PunctiformSpace (sp53SDRLT7ZAIB)) :=
  have _h729 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h730 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.fact4ATK6ZD5QV23 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factYC5KLZXCSHK5 : TopologyByExample.HasCountableDispersionSet (sp53SDRLT7ZAIB) :=
  have _h733 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h734 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicJOZRWJ2RXML3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factYLCXRUTIPU5L Shared01.factDSAVAFEVTSED Shared01.factZ3ROQCLJ63DT («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factPJB7LE6GEPAW : ¬(ContractibleSpace (sp53SDRLT7ZAIB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQVOHYBF2FZE6 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factXRTM3R743WVC : ¬(TopologyByExample.FixedPointProperty (sp53SDRLT7ZAIB)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6UGMLAWJWQMX («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factZIW3YNZHDPW3 : CompactSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJ3UC2RHH7UXC Shared01.factDQORMFDCDOSA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factM5ICNFPJEUDZ : LocallyCompactSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factL7CWIFC6KQ4S Shared01.factVMBVCLNHS643 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact6H55JIISD5WD : SigmaCompactSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factKV4EFRE4USZN Shared01.fact7IHJAARVWI4J (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factMKNWM6MXKAQL : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  have _h748 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogic27A7SAUGIGCQ _ _ Shared01.factPSQ5DNBSVYAS (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem factT4AD2FUVCKLH : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp53SDRLT7ZAIB)) :=
  propLogicSDYYPOFVIXUN _ _ _ factMKNWM6MXKAQL Shared01.factW2WRIPCSCDLL («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact5U375TMHWK7T : ¬(TopologyByExample.HasIsolatedPoint (sp53SDRLT7ZAIB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factMHQJOWJFUAW4 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factMAVZJS7AY3QH : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem factAQ7LD2JMBBD4 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factMAVZJS7AY3QH (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
private theorem factBJXPWUP5ICTL : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAQ7LD2JMBBD4 Shared01.factEEO7UPNIHAN2 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem factW3TCTY4JXLMU : ¬(TopologyByExample.HomogeneousSpace (sp53SDRLT7ZAIB)) :=
  have _h760 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h761 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic2GX5JUZRBCA2 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 factBJXPWUP5ICTL Shared01.factZ3ROQCLJ63DT («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factZCNGYAL5J46U : ¬(TopologyByExample.BihomogeneousSpace (sp53SDRLT7ZAIB)) :=
  propLogicHSOW4744KAQM _ _ factW3TCTY4JXLMU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp53SDRLT7ZAIB)))
private theorem factDETBBQMSR7SI : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp53SDRLT7ZAIB)) :=
  have _h766 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h767 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicY3T5RINM6D7D _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factQPQ4FORIZAMK factBJXPWUP5ICTL Shared01.factZ3ROQCLJ63DT Shared01.factHBQD4VHIGSBB («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factOPLXHLLYQI2U : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp53SDRLT7ZAIB)) :=
  propLogicHSOW4744KAQM _ _ factZCNGYAL5J46U (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp53SDRLT7ZAIB)))
private theorem factAXAXSROJ2IEX : ¬(TopologyByExample.RigidSpace (sp53SDRLT7ZAIB)) :=
  have _h772 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h773 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factKN25J76HDOI7 : ¬(∃ o : LinearOrder (sp53SDRLT7ZAIB), @OrderTopology (sp53SDRLT7ZAIB) _ o.toPreorder) :=
  have _h776 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h777 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.factJ3UC2RHH7UXC Shared01.factLYBU27RU4FWY («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factAEQIRU237YP3 : ¬(TopologyByExample.EmbeddableInRealLine (sp53SDRLT7ZAIB)) :=
  have _h780 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h781 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.factD4TATKTA5UQ2 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact2W7SOUR6IN27 : RegularSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factVMN5SHBZ6YUH Shared01.factIMZZWLN3YTDU (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factSFMY4S6HFRZE : T1Space (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZOR4BNRAW66J Shared01.factIVLTXHFEXM4G (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factIQCDSK6M4RSC : TopologyByExample.DimAtMostOneSpace (sp53SDRLT7ZAIB) :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ fact6H55JIISD5WD fact2W7SOUR6IN27 factSFMY4S6HFRZE factYC5KLZXCSHK5 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp53SDRLT7ZAIB)))
private theorem factTXHMYNJDTPTK : TopologyByExample.FiniteDimensionalSpace (sp53SDRLT7ZAIB) :=
  propLogic2ONNXVYZFURY _ _ factIQCDSK6M4RSC (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp53SDRLT7ZAIB)))
private theorem factUOUOZFGZMW7K : TopologyByExample.CountableDimensionalSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factAOOGWMPHJ2WH Shared01.factXX2IP5AIBPUC (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factW5SAY6URPVBJ : SecondCountableTopology (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factQPQ4FORIZAMK Shared01.factXPUREMU64WBM (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factARDI7ZSXZLS2 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ Shared01.factBNF5MKGZRWIZ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem factD2PTO6TZFLR7 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factARDI7ZSXZLS2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem factZ3EKRDQBPTHR : CompletelyNormalSpace (sp53SDRLT7ZAIB) :=
  have _h801 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicO42LYDPA36XR _ _ _ Shared01.fact7MBE5QM3AHDX factD2PTO6TZFLR7 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact3VDPMZDHM2J2 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp53SDRLT7ZAIB) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factW5SAY6URPVBJ factZ3EKRDQBPTHR factUOUOZFGZMW7K (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp53SDRLT7ZAIB)))
private theorem factGB6MXZENH477 : TopologicalSpace.IsCompletelyMetrizableSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factBHEO7RU42RHV Shared01.fact4NCCQX6AJKOT (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factOVDC2AD727GK : TopologicalSpace.SeparableSpace (sp53SDRLT7ZAIB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factKUXIFN5RZK33 Shared01.factHBQD4VHIGSBB (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact32DQ6MGYJ2FJ : ¬(PreconnectedSpace (spZVUYDOQC5QBL)) :=
  have _h809 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h810 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factMRMFNQQ6ED5E : ¬(TopologyByExample.PathPreconnectedSpace (spZVUYDOQC5QBL)) :=
  have _h813 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h814 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factDCPJWVW3RGNK : LocallyConnectedSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2MCFDMHWQWU4 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact6LE3WXB2WJK3 : ¬(TopologyByExample.BiconnectedSpace (spZVUYDOQC5QBL)) :=
  propLogicHSOW4744KAQM _ _ fact32DQ6MGYJ2FJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spZVUYDOQC5QBL)))
private theorem factNACDSUKDMRWB : T1Space (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZOR4BNRAW66J Shared01.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factGJKMNF3HDCRW : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3VY4WLRSAHOD («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factOZPVO4OIEC2K : ¬(TopologyByExample.HasDispersionPoint (spZVUYDOQC5QBL)) :=
  propLogicNXLAYIACK4BU _ _ _ factNACDSUKDMRWB factGJKMNF3HDCRW (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spZVUYDOQC5QBL)))
private theorem factEL3G4Z4N3ZGN : ¬(TotallyDisconnectedSpace (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM4PZJ2ZUL7AE («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factD3ATBK5VRWID : ¬(TotallySeparatedSpace (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factQPTGUCLLQ2H3 : ¬(ZeroDimensionalSpace (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2ZUTREKQ6MDB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factX3B6RENWRF5U : ¬(TopologyByExample.ScatteredSpace (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSYGIYOP2NSBF («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factEEO5GXADJXKY : ¬(DiscreteTopology (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factO55UPJ2GFBSM : ¬(TopologyByExample.PunctiformSpace (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4ATK6ZD5QV23 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact4OTRWX5ECXFE : TopologyByExample.HasCountableDispersionSet (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYLCXRUTIPU5L Shared01.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factJE5ZTMXHAW65 : ¬(ContractibleSpace (spZVUYDOQC5QBL)) :=
  propLogicHSOW4744KAQM _ _ factMRMFNQQ6ED5E (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spZVUYDOQC5QBL)))
private theorem factGQTST36YY3SS : ¬(TopologyByExample.FixedPointProperty (spZVUYDOQC5QBL)) :=
  propLogicBTI3WTX5LYSO _ _ fact32DQ6MGYJ2FJ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spZVUYDOQC5QBL)))
private theorem factVI3KBCFGHET5 : CompactSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJ3UC2RHH7UXC Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factPY2XDTCP2724 : LocallyCompactSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factL7CWIFC6KQ4S Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factT2DQC6677DBR : SigmaCompactSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKV4EFRE4USZN Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factSVXWBORKVB7Q : ¬(TopologyByExample.NowhereLocallyCompactSpace (spZVUYDOQC5QBL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factPD4K52TE52MZ : TopologyByExample.HasIsolatedPoint (spZVUYDOQC5QBL) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factHA5PDFF6WLV5 : ¬(TopologyByExample.HomogeneousSpace (spZVUYDOQC5QBL)) :=
  have _h855 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h856 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factWV36JFBCEW2C : ¬(TopologyByExample.BihomogeneousSpace (spZVUYDOQC5QBL)) :=
  propLogicHSOW4744KAQM _ _ factHA5PDFF6WLV5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZVUYDOQC5QBL)))
private theorem factY4J5DQFN3VOM : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZVUYDOQC5QBL)) :=
  have _h861 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h862 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicPAVYAJCRGYYI _ _ _ _ _ _ _ _ _ _ _ Shared01.factKUXIFN5RZK33 Shared01.factHBQD4VHIGSBB Shared01.fact23SI44P6WRE5 Shared01.factZ3ROQCLJ63DT Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact4CAGF4BUXBWA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZVUYDOQC5QBL)) :=
  propLogicHSOW4744KAQM _ _ factWV36JFBCEW2C (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZVUYDOQC5QBL)))
private theorem factIJPDNEJXKP6E : ¬(TopologyByExample.RigidSpace (spZVUYDOQC5QBL)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact4Q7USAXPW2NI : ¬(∃ o : LinearOrder (spZVUYDOQC5QBL), @OrderTopology (spZVUYDOQC5QBL) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factJ3UC2RHH7UXC Shared01.factDQORMFDCDOSA Shared01.factLYBU27RU4FWY («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factJ6IWDGEBQYZ3 : ¬(TopologyByExample.EmbeddableInRealLine (spZVUYDOQC5QBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factD4TATKTA5UQ2 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factYXUVPEPVE7XT : TopologyByExample.DimAtMostOneSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHMRJB5UTK4CT Shared01.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factIGNDOC7VP6XY : TopologyByExample.FiniteDimensionalSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZIXPL2TRMJH3 Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact5PF2BT773YBS : TopologyByExample.CountableDimensionalSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAOOGWMPHJ2WH Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factQ6KT33ZU4X2P : TopologyByExample.WeaklyInfiniteDimensionalSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSGXHSJOIP2FC Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factAY6PDLGXGOTV : TopologicalSpace.IsCompletelyMetrizableSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBHEO7RU42RHV Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact7X7QFNMNI6OC : TopologicalSpace.SeparableSpace (spZVUYDOQC5QBL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKUXIFN5RZK33 Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem factZLUB55SMCSBR : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ Shared01.factBFRGLX2EOOJY (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem factENPRA4KVNTAW : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factMKBUQYRUGJAX Shared01.fact5CAENBKXGFLI (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact4PK2TPPQYQRP : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factENPRA4KVNTAW Shared01.factTVPPVCXOZJQN (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem factXWNMEKN5YF7W : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ fact4PK2TPPQYQRP (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact3TRYZNQGSJ3Z : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factBJXPWUP5ICTL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact2B6SZR7KNOQT : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ Shared01.factCDXQKNSJEIR6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
private theorem factOKZO7AQEPLQW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ fact2B6SZR7KNOQT factRHFXDT2UNJ3I (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem factQHIP4XDDJNK6 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h899 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h900 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact2ZEQUPQQLYXV : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h903 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h904 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact2JS66QGOJYXL : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factQHIP4XDDJNK6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem factIWHTXSLS3NIO : T1Space ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factN2W6OTQZ2NBQ : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.factXMEK3QJDUOQB Shared01.fact3XDCPFZ2Y5CU («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factW7GSR2HUG52K : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicNDFIW4KYMVYV _ _ _ factIWHTXSLS3NIO factN2W6OTQZ2NBQ (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact3N67ZSFOXBFS : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factV6SRVIS74AII («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factDIHIZ7PLPQAE : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factXCMSGCPA5PXO : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXVIM4DI57N57 Shared01.factHLFWBCIC7ETO («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factQY5FW7TKFCDM : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factI6M7N4X37LMJ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact4MGIWCE3U4EU : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factAJWD6K7PRGF4 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factIWO4M7OL4TPM : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.factVEAI6L7Z6URU («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact4J5UNJUBIIUO : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factUNCWH4XWQIQH : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ fact2ZEQUPQQLYXV (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem factX6Z6UHOWUI5P : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factQHIP4XDDJNK6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem factNSWDS2TCGSNL : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factPNCIRQSNYZND : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h937 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h938 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQWYIEXF7PNPU _ _ _ Shared01.factZ66TQWN3CUB6 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factAHZSCFLR5SJM : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factPNCIRQSNYZND (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem factVIJ35TW6AZUW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factAHZSCFLR5SJM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem factQ3BX74LPTBUM : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGFPUZ7BUWGMR : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h947 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h946 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared01.factD66FVHDWD7OV Shared01.factDQORMFDCDOSA Shared01.fact5RWTF7NYENFW Shared01.factGYGYREBIPDVU h947
    exact h946
private theorem fact7QYRCMEHHAS4 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO6WFHAJMKSQZ Shared01.factUALHLJXZ5F6V («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factSJYCNK4V3KPV : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factXRVJIFYKM2MC : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factQ5PGWIG4JJ56 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factLOWRYSAMFAZN : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem factVAAD2DLHDCED : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ Shared01.factXL7AENA73XYE (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem factGSCPT63T5BYS : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CountableErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.factJWFTSLQACJYN (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDCGB56OZRWRB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CountableErdosStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factGSCPT63T5BYS Shared01.factSBHVI5AG2ASJ (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWXOWEDV7I4N2 : ¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) := by
  have h965 : (SecondCountableTopology TopologyByExample.CountableErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CountableErdosStar.Space
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CountableErdosStar.Space := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)
  have h964 : ¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) (∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.CountableErdosStar.Space) Shared01.factSVYKKFHJEZ5S Shared01.fact5MZQODFIRSQO h965
  exact h964
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYTSLPFE4FBPN : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h967 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h967
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMRPAHX75OA4W : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h969 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h969
private theorem factAYLVA4IOSV4T : ¬(PreconnectedSpace (spI7P5UI6R7XTU)) :=
  have _h968 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h970 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factD6WON266KRBK : ¬(TopologyByExample.PathPreconnectedSpace (spI7P5UI6R7XTU)) :=
  have _h973 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h974 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact244WDTDELSGY : ¬(LocallyConnectedSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factSB2DSSY5HOL5 : ¬(TopologyByExample.BiconnectedSpace (spI7P5UI6R7XTU)) :=
  propLogicHSOW4744KAQM _ _ factAYLVA4IOSV4T (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spI7P5UI6R7XTU)))
private theorem factT7OADACGLMU6 : ¬(TopologyByExample.HasCountableDispersionSet (spI7P5UI6R7XTU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZNDV625VWTK2 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factSGDGBVX7PTOH : ¬(TopologyByExample.HasDispersionPoint (spI7P5UI6R7XTU)) :=
  propLogicBTI3WTX5LYSO _ _ factT7OADACGLMU6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spI7P5UI6R7XTU)))
private theorem fact64QONSF6DRQZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spI7P5UI6R7XTU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ2ASWCQ643KO («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factFMA7DC677TDC : ¬(TotallyDisconnectedSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK4CARY73YC2L («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact5M73K3XNSYUJ : ¬(TotallySeparatedSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTCP5GNAMVZVP («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factV46GUAN5AWZR : ¬(ZeroDimensionalSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMKNDOBB2M5AB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factJPFDPY273BNM : ¬(TopologyByExample.ScatteredSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZIXXVMONW3NC («conditional_rule.sum-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact2QT54NKHWAAZ : ¬(DiscreteTopology (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factETSVVFYVPUT3 («conditional_rule.sum-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factS53I6PCCCA2A : ¬(TopologyByExample.PunctiformSpace (spI7P5UI6R7XTU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDUVGR3ORX5GR («conditional_rule.sum-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factVLKIWNIIM72X : ¬(ContractibleSpace (spI7P5UI6R7XTU)) :=
  propLogicHSOW4744KAQM _ _ factD6WON266KRBK (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spI7P5UI6R7XTU)))
private theorem factQNO4R5XNI73Z : ¬(TopologyByExample.FixedPointProperty (spI7P5UI6R7XTU)) :=
  propLogicBTI3WTX5LYSO _ _ factAYLVA4IOSV4T (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spI7P5UI6R7XTU)))
private theorem fact4L7S2N5GZA42 : ¬(CompactSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factAIFXXMMO7FCJ : ¬(LocallyCompactSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact2ROQ2EEPMBMR : ¬(SigmaCompactSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact6X5AYVVL3GER : TopologyByExample.NowhereLocallyCompactSpace (spI7P5UI6R7XTU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSH6ETXVLWJPG Shared01.factMHW7TSDRPKK3 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact7KTT5DRAAZ6Z : ¬(TopologyByExample.HasIsolatedPoint (spI7P5UI6R7XTU)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factXOTS7HPI7XVM Shared01.factLIL2HYB5KA52 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factMMGM2FUZYYQZ : ¬(TopologyByExample.HomogeneousSpace (spI7P5UI6R7XTU)) :=
  have _h1013 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1014 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicTFPEMK7M3Q2Y _ _ _ Shared01.factH2JPQK4TX4SS Shared01.factNDFQ6DZMFJTG («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factK5R72VYLZS7K : ¬(TopologyByExample.BihomogeneousSpace (spI7P5UI6R7XTU)) :=
  propLogicHSOW4744KAQM _ _ factMMGM2FUZYYQZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spI7P5UI6R7XTU)))
private theorem factYD3XR5J45X5R : SecondCountableTopology (spI7P5UI6R7XTU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSVYKKFHJEZ5S Shared01.factGFWPRTPLKDPA («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factV6ITHTYSIDK6 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicCEAWPNL42FWE _ _ _ Shared01.factS4A2KAWRQVP5 Shared01.factXL7AENA73XYE (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact455ZMCO373TM : ¬(TopologyByExample.OpenOrbitsSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factV6ITHTYSIDK6 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factG2HLJNVQW7X5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spI7P5UI6R7XTU)) :=
  propLogicNDFIW4KYMVYV _ _ _ factYD3XR5J45X5R fact455ZMCO373TM (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spI7P5UI6R7XTU)))
private theorem fact23A3RAUKTEVY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spI7P5UI6R7XTU)) :=
  propLogicHSOW4744KAQM _ _ factK5R72VYLZS7K (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spI7P5UI6R7XTU)))
private theorem factWTBFAZ536MYY : ¬(TopologyByExample.RigidSpace (spI7P5UI6R7XTU)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4LOAZ7XPHCP5 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factHSKNLP5DHMRQ : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factNDFQ6DZMFJTG Shared01.fact3FCRC4J3CGW2 (fun _ _ ↦ «conditional_rule.locally-orderable-locally-connected-implies-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factJFBRL45VON2N : ¬(TopologyByExample.LocallyOrderableSpace (spI7P5UI6R7XTU)) :=
  propLogicJTINVRQPEKBV _ _ _ factHSKNLP5DHMRQ («conditional_rule.sum-locally-orderable-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOBAVOSGBWP6X : ¬(∃ o : LinearOrder (spI7P5UI6R7XTU), @OrderTopology (spI7P5UI6R7XTU) _ o.toPreorder) := by
  have h1035 : (∃ o : LinearOrder (spI7P5UI6R7XTU), @OrderTopology (spI7P5UI6R7XTU) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spI7P5UI6R7XTU)) := by
    clear * -
    let X : Type _ := spI7P5UI6R7XTU
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spI7P5UI6R7XTU))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spI7P5UI6R7XTU))
  have h1030 : ¬(∃ o : LinearOrder (spI7P5UI6R7XTU), @OrderTopology (spI7P5UI6R7XTU) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spI7P5UI6R7XTU), @OrderTopology (spI7P5UI6R7XTU) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spI7P5UI6R7XTU)) factJFBRL45VON2N h1035
  exact h1030
private theorem factCRUGRALICWYG : ¬(TopologyByExample.EmbeddableInRealLine (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factLK5ANZIVJMD7 : ¬(TopologyByExample.DimAtMostOneSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact3WYNKOMCAHLT : ¬(TopologyByExample.FiniteDimensionalSpace (spI7P5UI6R7XTU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factMDNG4YBZIX2T : TopologyByExample.CountableDimensionalSpace (spI7P5UI6R7XTU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBKFH3FUBJNF5 Shared01.factDFLXRORPN6G7 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factRVCQX3PDO3LO : TopologyByExample.WeaklyInfiniteDimensionalSpace (spI7P5UI6R7XTU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKQMSWSQCXCP2 Shared01.factBU7PLKDXPHI5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factCBPZGWTYTQ5Q : TopologicalSpace.IsCompletelyMetrizableSpace (spI7P5UI6R7XTU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPKNNCNXOI3V3 Shared01.fact6QALYVFFZBPI («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factGNI4NFER37WI : TopologicalSpace.SeparableSpace (spI7P5UI6R7XTU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTS634CBUQCXM Shared01.factGXI33XMOHIRK («conditional_rule.sum-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h1051 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h1051
private theorem factFKWZJHRSERW4 : ¬(PreconnectedSpace (spHDW6YDHX66TM)) :=
  have _h1052 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1053 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factKC4LKDRRK4Y6 : ¬(TopologyByExample.PathPreconnectedSpace (spHDW6YDHX66TM)) :=
  have _h1056 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1057 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factNDJ7IONDJSLI : ¬(LocallyConnectedSpace (spHDW6YDHX66TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factJMZPAI4B5J7G : ¬(TopologyByExample.BiconnectedSpace (spHDW6YDHX66TM)) :=
  propLogicHSOW4744KAQM _ _ factFKWZJHRSERW4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spHDW6YDHX66TM)))
private theorem factGVFBRUO2A6QS : T1Space (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOVXCWNN4WN4W Shared01.factWUIB2H35SPF6 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factTMF7SDTW6AKR : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factQ3AJVYLPZGUN : ¬(TopologyByExample.HasDispersionPoint (spHDW6YDHX66TM)) :=
  propLogicNXLAYIACK4BU _ _ _ factGVFBRUO2A6QS factTMF7SDTW6AKR (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spHDW6YDHX66TM)))
private theorem factP64BTJIJRUHY : ¬(TotallyDisconnectedSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factBO6YJY6Q6QNJ : ¬(TotallySeparatedSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZ7RTDNUP3QS4 : ¬(ZeroDimensionalSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factVD7MD4JNSEB5 : ¬(TopologyByExample.ScatteredSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factREPF4SDREVZ7 : ¬(DiscreteTopology (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factBXJR6YKMD45V : ¬(TopologyByExample.PunctiformSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factD2Z4JKXZRIJ4 : TopologyByExample.HasCountableDispersionSet (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYNCBYVREKFPJ Shared01.factI2ICZRIEUI2S («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact6OFCASO3RPSQ : ¬(ContractibleSpace (spHDW6YDHX66TM)) :=
  propLogicHSOW4744KAQM _ _ factKC4LKDRRK4Y6 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spHDW6YDHX66TM)))
private theorem factA3SGWDGBVPEK : ¬(TopologyByExample.FixedPointProperty (spHDW6YDHX66TM)) :=
  propLogicBTI3WTX5LYSO _ _ factFKWZJHRSERW4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spHDW6YDHX66TM)))
private theorem fact7MTFRQVZZ73W : ¬(CompactSpace (spHDW6YDHX66TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factQGLBA25762Z3 : ¬(LocallyCompactSpace (spHDW6YDHX66TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact424UI5MAO6OT : ¬(SigmaCompactSpace (spHDW6YDHX66TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact4C4OASX757KS : ¬(TopologyByExample.NowhereLocallyCompactSpace (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factNBV6IAJJDG7W : ¬(TopologyByExample.HasIsolatedPoint (spHDW6YDHX66TM)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factG3RFBMITES34 Shared01.factXOTS7HPI7XVM («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factAXIMWETVATHO : ¬(TopologyByExample.HomogeneousSpace (spHDW6YDHX66TM)) :=
  have _h1098 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1099 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicWRSDH7H7KJWP _ _ _ Shared01.factBAXPULWZJPXK Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact4PYYXWAIPS5S : ¬(TopologyByExample.BihomogeneousSpace (spHDW6YDHX66TM)) :=
  propLogicHSOW4744KAQM _ _ factAXIMWETVATHO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spHDW6YDHX66TM)))
private theorem factCYAMB2YJ7FJZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spHDW6YDHX66TM)) :=
  propLogicRYZR3Y7QGOGD _ _ _ _ _ _ _ _ _ _ Shared01.factTGINRJEPPBZW Shared01.factTS634CBUQCXM Shared01.factK6TBV6VPJPSI Shared01.factSH6ETXVLWJPG Shared01.factHDFBJ7QSZZFS («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factHYQTEFEJ7R3L : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHDW6YDHX66TM)) :=
  propLogicHSOW4744KAQM _ _ fact4PYYXWAIPS5S (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spHDW6YDHX66TM)))
private theorem factDBDKGVTNHXOK : ¬(TopologyByExample.RigidSpace (spHDW6YDHX66TM)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFHNP54HAVHF5 : SecondCountableTopology (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZMIH2WLE7WN7 Shared01.factSVYKKFHJEZ5S («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDABR7YYFUS3Z : ¬(TopologyByExample.EmbeddableInRealLine (spHDW6YDHX66TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65EWJ5YTFNSS : ¬(∃ o : LinearOrder (spHDW6YDHX66TM), @OrderTopology (spHDW6YDHX66TM) _ o.toPreorder) := by
  have h1114 : (SecondCountableTopology (spHDW6YDHX66TM)) → (∃ o : LinearOrder (spHDW6YDHX66TM), @OrderTopology (spHDW6YDHX66TM) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spHDW6YDHX66TM)) := by
    clear * -
    let X : Type _ := spHDW6YDHX66TM
    intro h1 h2
    let : SecondCountableTopology (spHDW6YDHX66TM) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spHDW6YDHX66TM))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spHDW6YDHX66TM))
  have h1109 : ¬(∃ o : LinearOrder (spHDW6YDHX66TM), @OrderTopology (spHDW6YDHX66TM) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spHDW6YDHX66TM)) (∃ o : LinearOrder (spHDW6YDHX66TM), @OrderTopology (spHDW6YDHX66TM) _ o.toPreorder) (SecondCountableTopology (spHDW6YDHX66TM)) factFHNP54HAVHF5 factDABR7YYFUS3Z h1114
  exact h1109
private theorem fact2PW7LI4QWFBQ : ¬(TopologyByExample.DimAtMostOneSpace (spHDW6YDHX66TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factP2NZ3HL2MWDO : ¬(TopologyByExample.FiniteDimensionalSpace (spHDW6YDHX66TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factOC5RYTKGDCBI : TopologyByExample.CountableDimensionalSpace (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFSQKY2ONKWHO Shared01.factBKFH3FUBJNF5 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factATPPJXSF4PRW : TopologyByExample.WeaklyInfiniteDimensionalSpace (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWDQNWTA3PCSZ Shared01.factKQMSWSQCXCP2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factKSHME55EEK3M : TopologicalSpace.IsCompletelyMetrizableSpace (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKXM4P5V2OUKI Shared01.factPKNNCNXOI3V3 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factOJ25RZ5N3JNI : TopologicalSpace.SeparableSpace (spHDW6YDHX66TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTGINRJEPPBZW Shared01.factTS634CBUQCXM («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factG3NY6KRJH2RI : ¬(PreconnectedSpace (spRBBIYQETQJDG)) :=
  have _h1128 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1129 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7M7JDDUDOBOG : ¬(TopologyByExample.PathPreconnectedSpace (spRBBIYQETQJDG)) :=
  have _h1132 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1133 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factBYYIPB7PSOZ6 : ¬(LocallyConnectedSpace (spRBBIYQETQJDG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factUXUKTTYZ3BVX : ¬(TopologyByExample.BiconnectedSpace (spRBBIYQETQJDG)) :=
  propLogicHSOW4744KAQM _ _ factG3NY6KRJH2RI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spRBBIYQETQJDG)))
private theorem factAGFONE5Y6NEY : ¬(TopologyByExample.HasDispersionPoint (spRBBIYQETQJDG)) :=
  propLogicBTI3WTX5LYSO _ _ factUXUKTTYZ3BVX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spRBBIYQETQJDG)))
private theorem factFUQU7Z3VY77M : TopologyByExample.TotallyPathDisconnectedSpace (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factEGENOL3BGMX2 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7YBJU2VJ7U7D : ¬(TotallyDisconnectedSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factK4CARY73YC2L («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factUNIAMQTNU24G : ¬(TotallySeparatedSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTCP5GNAMVZVP («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFA34TOSOVLTY : ¬(ZeroDimensionalSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMKNDOBB2M5AB («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDZJIAWIGCLH4 : ¬(TopologyByExample.ScatteredSpace (spRBBIYQETQJDG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factE5PXE5GBSLEV : ¬(DiscreteTopology (spRBBIYQETQJDG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact6NISVNEVPVY7 : TopologyByExample.PunctiformSpace (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.factOUTMDIGHU36T («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factEVJP325C5CDC : TopologyByExample.HasCountableDispersionSet (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factI2ICZRIEUI2S («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factAE327FAWED66 : ¬(ContractibleSpace (spRBBIYQETQJDG)) :=
  propLogicHSOW4744KAQM _ _ fact7M7JDDUDOBOG (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spRBBIYQETQJDG)))
private theorem factMVVCR26TSLYZ : ¬(TopologyByExample.FixedPointProperty (spRBBIYQETQJDG)) :=
  propLogicBTI3WTX5LYSO _ _ factG3NY6KRJH2RI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spRBBIYQETQJDG)))
private theorem factLJHZQHIHUK6N : ¬(CompactSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factN5ZDJXVKMSQS : ¬(LocallyCompactSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factTEURK6PCNWPR : ¬(SigmaCompactSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact6SNDJ7YSUQW3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRBBIYQETQJDG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact3JHPZ2JKBIDA : ¬(TopologyByExample.HasIsolatedPoint (spRBBIYQETQJDG)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3U4CR55TYHCD Shared01.factXOTS7HPI7XVM («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factLDFGKG2JSMGQ : ¬(TopologyByExample.HomogeneousSpace (spRBBIYQETQJDG)) :=
  have _h1172 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1173 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factK4CARY73YC2L («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7AOHCKNEOXNA : ¬(TopologyByExample.BihomogeneousSpace (spRBBIYQETQJDG)) :=
  propLogicHSOW4744KAQM _ _ factLDFGKG2JSMGQ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRBBIYQETQJDG)))
private theorem factS4KXTGW3NVV3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRBBIYQETQJDG)) :=
  propLogicEMPK6NSFJ7RF _ _ _ _ _ _ _ _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factTS634CBUQCXM Shared01.factTTOL2UZI6OBG Shared01.factSH6ETXVLWJPG Shared01.factHDFBJ7QSZZFS («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factAPQ3ZRGOEUBC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRBBIYQETQJDG)) :=
  propLogicHSOW4744KAQM _ _ fact7AOHCKNEOXNA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spRBBIYQETQJDG)))
private theorem factFHAYRK5T5U5J : ¬(TopologyByExample.RigidSpace (spRBBIYQETQJDG)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factXEEID3AWHRVV : SecondCountableTopology (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factSVYKKFHJEZ5S («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factOMTY2EWD25UJ : ¬(TopologyByExample.EmbeddableInRealLine (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKLSTXXHULCD6 : ¬(∃ o : LinearOrder (spRBBIYQETQJDG), @OrderTopology (spRBBIYQETQJDG) _ o.toPreorder) := by
  have h1188 : (SecondCountableTopology (spRBBIYQETQJDG)) → (∃ o : LinearOrder (spRBBIYQETQJDG), @OrderTopology (spRBBIYQETQJDG) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spRBBIYQETQJDG)) := by
    clear * -
    let X : Type _ := spRBBIYQETQJDG
    intro h1 h2
    let : SecondCountableTopology (spRBBIYQETQJDG) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spRBBIYQETQJDG))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spRBBIYQETQJDG))
  have h1183 : ¬(∃ o : LinearOrder (spRBBIYQETQJDG), @OrderTopology (spRBBIYQETQJDG) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spRBBIYQETQJDG)) (∃ o : LinearOrder (spRBBIYQETQJDG), @OrderTopology (spRBBIYQETQJDG) _ o.toPreorder) (SecondCountableTopology (spRBBIYQETQJDG)) factXEEID3AWHRVV factOMTY2EWD25UJ h1188
  exact h1183
private theorem factKVOE3UX3EA63 : ¬(TopologyByExample.DimAtMostOneSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factLCPONSTMSEZH : ¬(TopologyByExample.FiniteDimensionalSpace (spRBBIYQETQJDG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factN4MF32XX6IPS : TopologyByExample.CountableDimensionalSpace (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factBKFH3FUBJNF5 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factYS5265MWXHQM : TopologyByExample.WeaklyInfiniteDimensionalSpace (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factKQMSWSQCXCP2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factYATQ5ZB5FUAV : TopologicalSpace.IsCompletelyMetrizableSpace (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factPKNNCNXOI3V3 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factMMF6STTLSPPA : TopologicalSpace.SeparableSpace (spRBBIYQETQJDG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factTS634CBUQCXM («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact65YQOAII4HWV, fact5NUKLJ2DBSWG, factUI4S4B6JLLKH, fact6TWJWZ4ARAFD, factXZD67S3D7S7T, factTG7FK4J5WSPF, fact2SEQSCV55YZA, fact46RTYCF7M6BX, factWO3JX56TTYEB, factFDYGGLOFHOE3, fact3K6P3ZJTQ6LF, factBTMHVYK77ZRY, factGH3RBDK24QMQ, factTSANBYBHGGI7, factPG7RCIO2X6SW, fact4ZMRSJDSWNJZ, factNLZNFEEN5FEN, factQRN65BIDBVPJ, factW4GA3CAHWB7A, factARDJK6LB22LE, fact2RLVUM7O5RBC, factZJLDOA5QU3BY, factRXKY4HL57PHL, factUTASRWVMHC4T, factXX3TJV2LNUGR, factMQAP24RBIRA6, fact266BUYIK5DXR, factPVFL533X2GNO, factLTXVVN2ABHRG, factZLFAPKQB2CDL, factLEECMFNYGBHZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact65YQOAII4HWV) (dec_false fact5NUKLJ2DBSWG) (dec_true factUI4S4B6JLLKH) (dec_false fact6TWJWZ4ARAFD) (dec_false factXZD67S3D7S7T) (dec_false factTG7FK4J5WSPF) (dec_false fact2SEQSCV55YZA) (dec_false fact46RTYCF7M6BX) (dec_false factWO3JX56TTYEB) (dec_false factFDYGGLOFHOE3) (dec_false fact3K6P3ZJTQ6LF) (dec_false factBTMHVYK77ZRY) (dec_false factGH3RBDK24QMQ) (dec_false factTSANBYBHGGI7) (dec_false factPG7RCIO2X6SW) (dec_false fact4ZMRSJDSWNJZ) (dec_false factNLZNFEEN5FEN) (dec_true factQRN65BIDBVPJ) (dec_false factW4GA3CAHWB7A) (dec_false factARDJK6LB22LE) (dec_false fact2RLVUM7O5RBC) (dec_false factZJLDOA5QU3BY) (dec_false factRXKY4HL57PHL) (dec_false factUTASRWVMHC4T) (dec_false factXX3TJV2LNUGR) (dec_false factMQAP24RBIRA6) (dec_false fact266BUYIK5DXR) (dec_false factPVFL533X2GNO) (dec_false factLTXVVN2ABHRG) (dec_false factZLFAPKQB2CDL) (dec_false factLEECMFNYGBHZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact3XR3HUFZCJOV, factAAODIL6ARRQY⟩, realises12⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact4JEBPHRY7D75, factW7F7L5OZZNCW, factPPK65SPVAR27, factFOABW6WJUIJB, fact7HXDHO6TJE7R, factGKZQXJF6NWKR, factTM2DFJGOPM54, factFHGT7HZSWR2Y, factJWHBKUDZS4AI, factAEEQPWKLV6SC, factA3YLH4OGCW3K, factBU7QRZLLCDIX, fact5H42B5NCKJTT, factA3PTGEJVAM7C, fact7GSVBSOC5NAA, fact5NVYEY7M434L, factYKYGEJP5P7RD, fact6MEUGVV4ADTM, factRX4EAVNOLS72, factJTCLE4234DJN, factYEWJDZOY7AZM, factO7P2AJ6MI34M, factPZIYYK62ATY3, factI24UHXYMDREE, factFCOBG5PBSCOB, fact4ZLWLQYZIEIK, factBVS7Z5PWMY5I, factRWDBFARNCO2A, factLYCBXHZOTU23, factN2NU3XYMP65J, fact3IB3TCK3SSQZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact4JEBPHRY7D75) (dec_false factW7F7L5OZZNCW) (dec_true factPPK65SPVAR27) (dec_false factFOABW6WJUIJB) (dec_false fact7HXDHO6TJE7R) (dec_false factGKZQXJF6NWKR) (dec_false factTM2DFJGOPM54) (dec_false factFHGT7HZSWR2Y) (dec_false factJWHBKUDZS4AI) (dec_false factAEEQPWKLV6SC) (dec_false factA3YLH4OGCW3K) (dec_false factBU7QRZLLCDIX) (dec_false fact5H42B5NCKJTT) (dec_false factA3PTGEJVAM7C) (dec_false fact7GSVBSOC5NAA) (dec_false fact5NVYEY7M434L) (dec_false factYKYGEJP5P7RD) (dec_true fact6MEUGVV4ADTM) (dec_false factRX4EAVNOLS72) (dec_true factJTCLE4234DJN) (dec_false factYEWJDZOY7AZM) (dec_false factO7P2AJ6MI34M) (dec_false factPZIYYK62ATY3) (dec_false factI24UHXYMDREE) (dec_false factFCOBG5PBSCOB) (dec_false fact4ZLWLQYZIEIK) (dec_false factBVS7Z5PWMY5I) (dec_false factRWDBFARNCO2A) (dec_false factLYCBXHZOTU23) (dec_false factN2NU3XYMP65J) (dec_false fact3IB3TCK3SSQZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨factDRACUKSZIT7T, factO6OVXTI7T7HS⟩, realises30⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact7NCE4QNZSGSX, factLV3UJL7DHFEY, factM3RQKN57OLWU, factMRMCZMEBHOCW, factLJGRKGQG6EN3, factS4IVH6O5H72B, factTKROGV6RAEQ7, factBWF5ZQFPJFCE, fact5FIAQT6HMVPI, fact3Q4DNPFAH6LJ, factZ53K6XS46KKU, factCHCGQZ7S4GXW, factDDLOTSDXHNDH, factKX4FK3BW64HB, factDHVXY4WAVZK3, factYATG63EUN3IG, factC4GXA3XKUCSW, factVGKC4VIPFP56, fact5H5USBRDHJQ4, factRG6COE63GBVX, fact36X7AET7K6O2, factAPYQ7ANOAX6F, factE3UF2CHSMPHL, fact6CHXPBMP4KVG, factYBXDWCAA3NHL, fact4GRTO4HDN3FV, factPAX5DO5YTEQL, factNRK23OOEVBJN, factADRZV6CJCMPS, factZHIAO2OJ2QAU, factLJSXHQVZWZSD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact7NCE4QNZSGSX) (dec_false factLV3UJL7DHFEY) (dec_true factM3RQKN57OLWU) (dec_false factMRMCZMEBHOCW) (dec_false factLJGRKGQG6EN3) (dec_false factS4IVH6O5H72B) (dec_false factTKROGV6RAEQ7) (dec_false factBWF5ZQFPJFCE) (dec_false fact5FIAQT6HMVPI) (dec_false fact3Q4DNPFAH6LJ) (dec_false factZ53K6XS46KKU) (dec_false factCHCGQZ7S4GXW) (dec_false factDDLOTSDXHNDH) (dec_false factKX4FK3BW64HB) (dec_false factDHVXY4WAVZK3) (dec_false factYATG63EUN3IG) (dec_false factC4GXA3XKUCSW) (dec_false factVGKC4VIPFP56) (dec_false fact5H5USBRDHJQ4) (dec_true factRG6COE63GBVX) (dec_false fact36X7AET7K6O2) (dec_false factAPYQ7ANOAX6F) (dec_true factE3UF2CHSMPHL) (dec_false fact6CHXPBMP4KVG) (dec_false factYBXDWCAA3NHL) (dec_false fact4GRTO4HDN3FV) (dec_false factPAX5DO5YTEQL) (dec_false factNRK23OOEVBJN) (dec_false factADRZV6CJCMPS) (dec_false factZHIAO2OJ2QAU) (dec_false factLJSXHQVZWZSD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨factHJ7NLQP4DI6A, factJXPH4HFIXHS6⟩, realises41⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨factGCCUZ47DTQAL, factH6ICN5CFSS57, factE25OS3J7ZUVE, fact2FES5NR56HDN, factDJ7GVEWLGCWA, factZECNBVGS7DRO, fact37HGS7Q3FQ22, factHEIUNUD2V2UC, factUR545QMEHPW6, factBHOYM2QBP5TI, factQD4TKPEIH2WC, factQLNZZNYKP6CP, factHXE5X5W4N2OX, factJ5DCQCFENFL6, factWWYDA7RFLNFT, fact6II5ME4XKROU, factY3BHGIQDKDMZ, factVX44IMPK54H2, fact2SBDR5XZNX6V, factUY7C6AJ24JI2, factI5ITKZO5Y7DQ, factNNOFPOZRLD7H, factG2MTYJ425YYF, fact4MLAD2HVD6J7, fact7EYHCTOM5EII, factF5KKJUWCZRPC, fact4MALBHKCYXV6, factWGLDF27B6RQF, factVQOKMEQWK4ET, factXOWS6J6PXXYP, factAZNB2REA6BE5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false factGCCUZ47DTQAL) (dec_false factH6ICN5CFSS57) (dec_false factE25OS3J7ZUVE) (dec_false fact2FES5NR56HDN) (dec_false factDJ7GVEWLGCWA) (dec_false factZECNBVGS7DRO) (dec_false fact37HGS7Q3FQ22) (dec_false factHEIUNUD2V2UC) (dec_false factUR545QMEHPW6) (dec_false factBHOYM2QBP5TI) (dec_false factQD4TKPEIH2WC) (dec_false factQLNZZNYKP6CP) (dec_false factHXE5X5W4N2OX) (dec_false factJ5DCQCFENFL6) (dec_false factWWYDA7RFLNFT) (dec_true fact6II5ME4XKROU) (dec_true factY3BHGIQDKDMZ) (dec_true factVX44IMPK54H2) (dec_false fact2SBDR5XZNX6V) (dec_true factUY7C6AJ24JI2) (dec_false factI5ITKZO5Y7DQ) (dec_false factNNOFPOZRLD7H) (dec_true factG2MTYJ425YYF) (dec_false fact4MLAD2HVD6J7) (dec_false fact7EYHCTOM5EII) (dec_false factF5KKJUWCZRPC) (dec_false fact4MALBHKCYXV6) (dec_false factWGLDF27B6RQF) (dec_false factVQOKMEQWK4ET) (dec_false factXOWS6J6PXXYP) (dec_false factAZNB2REA6BE5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨factFG3TCGHOJEX2, factQUDUWYTNLBUK⟩, realises44⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨factOTQH5GCEK2U4, factVVNLMXVGWMKZ, fact35WQLDTBIHPC, factKRUG57YFOG3P, factYO6NDI7I2FTI, factU5YI2HSIOBIU, fact3P44UZTT6HDV, factPVFZOXBKHJFO, factIFYG3WL7LLGS, fact2O2RKD6VR4LR, factQ33UIV6WIACW, factDDX5H56SA23F, factFBJSR4KTN4RP, factBRWOIF7LYBVE, fact7SCLCBMIIKLR, factN4B27TAPAIM2, factQUOS6X74DIVN, fact5WCOJCPR3GUI, factT5GKJXD6RHL2, fact2OSQFQ2DNG4Q, factAFJGFZI64LCB, fact7T3DQ4ELM5ZA, factX4AWUDEONFP2, fact5PB57PD4QKJB, factWRIOBIH42EAW, factYPFF5A24VW63, fact2E2ZDYIA7RVK, fact6GRNOG3QRVZX, factFUJGLJVHTPHM, factF4QDQKX3KQKY, factOORZIMH242D7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false factOTQH5GCEK2U4) (dec_false factVVNLMXVGWMKZ) (dec_true fact35WQLDTBIHPC) (dec_false factKRUG57YFOG3P) (dec_false factYO6NDI7I2FTI) (dec_false factU5YI2HSIOBIU) (dec_false fact3P44UZTT6HDV) (dec_false factPVFZOXBKHJFO) (dec_false factIFYG3WL7LLGS) (dec_false fact2O2RKD6VR4LR) (dec_false factQ33UIV6WIACW) (dec_false factDDX5H56SA23F) (dec_false factFBJSR4KTN4RP) (dec_false factBRWOIF7LYBVE) (dec_false fact7SCLCBMIIKLR) (dec_true factN4B27TAPAIM2) (dec_true factQUOS6X74DIVN) (dec_true fact5WCOJCPR3GUI) (dec_false factT5GKJXD6RHL2) (dec_true fact2OSQFQ2DNG4Q) (dec_false factAFJGFZI64LCB) (dec_false fact7T3DQ4ELM5ZA) (dec_true factX4AWUDEONFP2) (dec_false fact5PB57PD4QKJB) (dec_false factWRIOBIH42EAW) (dec_false factYPFF5A24VW63) (dec_false fact2E2ZDYIA7RVK) (dec_false fact6GRNOG3QRVZX) (dec_false factFUJGLJVHTPHM) (dec_false factF4QDQKX3KQKY) (dec_false factOORZIMH242D7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨factTHEHSSQY3G77, factJV4DZVOVIBSR⟩, realises45⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨factGOH5D6USJMVD, factIYJNOJUSIN65, factK2WTCZQ7HAN4, factAIBPZJZTMX3I, factFHTCNR3CKOQN, factPNQLO3WPVRB6, factDDT52XZTKL3Y, factNPQEJWGX3ZCB, factAW7FFJH2UHJO, factKRPAET62UV7U, factTC6Y2HHZ6MGP, factWPN3P5A7LCUE, factZIOQ6RLQKYKD, factSIW4XK4XTTIU, factUUNA652Y44O3, factZISXAD33YTPL, factYAJJEXRS4SRK, factJUF2KRGJYI2B, factIEFHXXVS3OPV, factTYRFVCU3TYID, factDXZXX3OPDD5F, fact3HLWNXDDWRH6, factDQA4RQT734MO, factQEWBMBVNWCJ7, factO6KG2YQNKFDW, factSLUWBSDXBKTV, fact4CV7NBWA5OJI, fact3UJRKQWIOYTW, factE7PO7L5H5I67, fact6JZNCMA7WG7D, factXQJAXRTPPC3B⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false factGOH5D6USJMVD) (dec_false factIYJNOJUSIN65) (dec_true factK2WTCZQ7HAN4) (dec_false factAIBPZJZTMX3I) (dec_false factFHTCNR3CKOQN) (dec_false factPNQLO3WPVRB6) (dec_false factDDT52XZTKL3Y) (dec_false factNPQEJWGX3ZCB) (dec_false factAW7FFJH2UHJO) (dec_false factKRPAET62UV7U) (dec_false factTC6Y2HHZ6MGP) (dec_false factWPN3P5A7LCUE) (dec_false factZIOQ6RLQKYKD) (dec_false factSIW4XK4XTTIU) (dec_false factUUNA652Y44O3) (dec_true factZISXAD33YTPL) (dec_true factYAJJEXRS4SRK) (dec_true factJUF2KRGJYI2B) (dec_false factIEFHXXVS3OPV) (dec_false factTYRFVCU3TYID) (dec_false factDXZXX3OPDD5F) (dec_false fact3HLWNXDDWRH6) (dec_false factDQA4RQT734MO) (dec_false factQEWBMBVNWCJ7) (dec_false factO6KG2YQNKFDW) (dec_false factSLUWBSDXBKTV) (dec_false fact4CV7NBWA5OJI) (dec_false fact3UJRKQWIOYTW) (dec_true factE7PO7L5H5I67) (dec_true fact6JZNCMA7WG7D) (dec_true factXQJAXRTPPC3B)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨factHPAOHEB4GCSY, factCOAQJL7ZCN3S⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨factRHBEFKUTN5FZ, factRETNK4MCY4TR, fact47SL57I3YAIA, fact3DFYSJYVWA6V, factEUGTGBGRKUFH, factH635RTWUSBIF, factUPUWQ45VLL76, factO2SF3ART6SYE, factCSPN2ZPXJWFM, factY2KBTRLTFUXA, fact3SWONI5RKNTK, factNXENAGXH7NIU, factGLJA4AVB5A45, factB3HQPCF56ECN, factNOKU3VLXE7C7, factHWTL3NCIYKVC, factXSLO7DL2FUFP, factNKIDR5HCAFT7, factGEMAYFCK2XNC, fact3H27OAVAJ3E4, factPNXIUOEOU535, factMIOHYAOLJMD3, factWN3B6TYAGNFG, factOKEZXXEN5DZV, factE3U5UWCBNEQT, factO7RLN7FKHCG5, factMCK7TNCKL7HK, factCCPIY6IGX6MP, factB2S2MRQFF2LU, factFY6HDXATJUUL, factVPRBAPS4TWOM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false factRHBEFKUTN5FZ) (dec_false factRETNK4MCY4TR) (dec_true fact47SL57I3YAIA) (dec_false fact3DFYSJYVWA6V) (dec_false factEUGTGBGRKUFH) (dec_false factH635RTWUSBIF) (dec_false factUPUWQ45VLL76) (dec_false factO2SF3ART6SYE) (dec_false factCSPN2ZPXJWFM) (dec_false factY2KBTRLTFUXA) (dec_false fact3SWONI5RKNTK) (dec_false factNXENAGXH7NIU) (dec_false factGLJA4AVB5A45) (dec_false factB3HQPCF56ECN) (dec_false factNOKU3VLXE7C7) (dec_true factHWTL3NCIYKVC) (dec_true factXSLO7DL2FUFP) (dec_true factNKIDR5HCAFT7) (dec_false factGEMAYFCK2XNC) (dec_true fact3H27OAVAJ3E4) (dec_false factPNXIUOEOU535) (dec_false factMIOHYAOLJMD3) (dec_false factWN3B6TYAGNFG) (dec_false factOKEZXXEN5DZV) (dec_false factE3U5UWCBNEQT) (dec_false factO7RLN7FKHCG5) (dec_false factMCK7TNCKL7HK) (dec_false factCCPIY6IGX6MP) (dec_true factB2S2MRQFF2LU) (dec_true factFY6HDXATJUUL) (dec_true factVPRBAPS4TWOM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨factZ47HAIZZCSVD, factJEYJ5AZAHFH6⟩, realises85⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨factFRWY4TBJMPFT, factRD5HHKFURCVK, factNJH36SJFAZ53, factKGZDQQGH2OIM, factK4NBXSW66FMY, factRGAAFVY4VEOI, factQGYWQKHCXKQT, fact56ARZLMWZZYM, factXBT44SS75GQ7, factTZ2IVQUHGJ4P, fact5YX57WKN47BR, factYZSZMD4AOHAM, factRNWNNWRJHF6P, factPWVTD75BHEWK, factOSLXJMR6GFO5, fact2B6CMSG4CYWN, fact5WF7LY4ND3WR, factIM5AQ33IYFSS, factOMMPP257AZ3F, fact3PWZXMSDIRJQ, factCXWY6QOT25BI, factN7627OFKHSPT, factAYFPIEYTUVUG, fact3SHJZBJEHMAE, factO4A5VMTOF4RY, fact52YGXFR6FJTY, fact3AOQBIBBCXBL, factF3PZRS24F7UB, factFKXHOOFKLFDL, factHB2B52L3LADQ, factPKNN7R3RRR4B⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false factFRWY4TBJMPFT) (dec_false factRD5HHKFURCVK) (dec_false factNJH36SJFAZ53) (dec_false factKGZDQQGH2OIM) (dec_false factK4NBXSW66FMY) (dec_false factRGAAFVY4VEOI) (dec_false factQGYWQKHCXKQT) (dec_false fact56ARZLMWZZYM) (dec_false factXBT44SS75GQ7) (dec_false factTZ2IVQUHGJ4P) (dec_false fact5YX57WKN47BR) (dec_false factYZSZMD4AOHAM) (dec_true factRNWNNWRJHF6P) (dec_false factPWVTD75BHEWK) (dec_false factOSLXJMR6GFO5) (dec_true fact2B6CMSG4CYWN) (dec_true fact5WF7LY4ND3WR) (dec_true factIM5AQ33IYFSS) (dec_false factOMMPP257AZ3F) (dec_false fact3PWZXMSDIRJQ) (dec_false factCXWY6QOT25BI) (dec_false factN7627OFKHSPT) (dec_false factAYFPIEYTUVUG) (dec_false fact3SHJZBJEHMAE) (dec_false factO4A5VMTOF4RY) (dec_false fact52YGXFR6FJTY) (dec_false fact3AOQBIBBCXBL) (dec_true factF3PZRS24F7UB) (dec_true factFKXHOOFKLFDL) (dec_true factHB2B52L3LADQ) (dec_true factPKNN7R3RRR4B)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨factGSCVFDBDLPEB, factTSYCKUDOBC2T⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨factMPZFXTPZHIAM, factYS7TKLZDBCSL, fact5YX3NL5DUVWC, factA7VGSES6K63Z, factBNYWGPXV76LJ, factBQZL2FYG6IZT, factVBV57IXBP2XH, factHLNNWEVM5EFG, fact3M2IMURS37Y7, factQA7W7OZNEV4F, factWEEQGWZ2CMFJ, fact3W4HCFE2WRUQ, factYC5KLZXCSHK5, factPJB7LE6GEPAW, factXRTM3R743WVC, factZIW3YNZHDPW3, factM5ICNFPJEUDZ, fact6H55JIISD5WD, factT4AD2FUVCKLH, fact5U375TMHWK7T, factW3TCTY4JXLMU, factZCNGYAL5J46U, factDETBBQMSR7SI, factOPLXHLLYQI2U, factAXAXSROJ2IEX, factKN25J76HDOI7, factAEQIRU237YP3, factIQCDSK6M4RSC, factTXHMYNJDTPTK, factUOUOZFGZMW7K, fact3VDPMZDHM2J2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false factMPZFXTPZHIAM) (dec_false factYS7TKLZDBCSL) (dec_true fact5YX3NL5DUVWC) (dec_false factA7VGSES6K63Z) (dec_false factBNYWGPXV76LJ) (dec_false factBQZL2FYG6IZT) (dec_false factVBV57IXBP2XH) (dec_false factHLNNWEVM5EFG) (dec_false fact3M2IMURS37Y7) (dec_false factQA7W7OZNEV4F) (dec_false factWEEQGWZ2CMFJ) (dec_false fact3W4HCFE2WRUQ) (dec_true factYC5KLZXCSHK5) (dec_false factPJB7LE6GEPAW) (dec_false factXRTM3R743WVC) (dec_true factZIW3YNZHDPW3) (dec_true factM5ICNFPJEUDZ) (dec_true fact6H55JIISD5WD) (dec_false factT4AD2FUVCKLH) (dec_false fact5U375TMHWK7T) (dec_false factW3TCTY4JXLMU) (dec_false factZCNGYAL5J46U) (dec_false factDETBBQMSR7SI) (dec_false factOPLXHLLYQI2U) (dec_false factAXAXSROJ2IEX) (dec_false factKN25J76HDOI7) (dec_false factAEQIRU237YP3) (dec_true factIQCDSK6M4RSC) (dec_true factTXHMYNJDTPTK) (dec_true factUOUOZFGZMW7K) (dec_true fact3VDPMZDHM2J2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨factGB6MXZENH477, factOVDC2AD727GK⟩, realises119⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact32DQ6MGYJ2FJ, factMRMFNQQ6ED5E, factDCPJWVW3RGNK, fact6LE3WXB2WJK3, factOZPVO4OIEC2K, factGJKMNF3HDCRW, factEL3G4Z4N3ZGN, factD3ATBK5VRWID, factQPTGUCLLQ2H3, factX3B6RENWRF5U, factEEO5GXADJXKY, factO55UPJ2GFBSM, fact4OTRWX5ECXFE, factJE5ZTMXHAW65, factGQTST36YY3SS, factVI3KBCFGHET5, factPY2XDTCP2724, factT2DQC6677DBR, factSVXWBORKVB7Q, factPD4K52TE52MZ, factHA5PDFF6WLV5, factWV36JFBCEW2C, factY4J5DQFN3VOM, fact4CAGF4BUXBWA, factIJPDNEJXKP6E, fact4Q7USAXPW2NI, factJ6IWDGEBQYZ3, factYXUVPEPVE7XT, factIGNDOC7VP6XY, fact5PF2BT773YBS, factQ6KT33ZU4X2P⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact32DQ6MGYJ2FJ) (dec_false factMRMFNQQ6ED5E) (dec_true factDCPJWVW3RGNK) (dec_false fact6LE3WXB2WJK3) (dec_false factOZPVO4OIEC2K) (dec_false factGJKMNF3HDCRW) (dec_false factEL3G4Z4N3ZGN) (dec_false factD3ATBK5VRWID) (dec_false factQPTGUCLLQ2H3) (dec_false factX3B6RENWRF5U) (dec_false factEEO5GXADJXKY) (dec_false factO55UPJ2GFBSM) (dec_true fact4OTRWX5ECXFE) (dec_false factJE5ZTMXHAW65) (dec_false factGQTST36YY3SS) (dec_true factVI3KBCFGHET5) (dec_true factPY2XDTCP2724) (dec_true factT2DQC6677DBR) (dec_false factSVXWBORKVB7Q) (dec_true factPD4K52TE52MZ) (dec_false factHA5PDFF6WLV5) (dec_false factWV36JFBCEW2C) (dec_false factY4J5DQFN3VOM) (dec_false fact4CAGF4BUXBWA) (dec_false factIJPDNEJXKP6E) (dec_false fact4Q7USAXPW2NI) (dec_false factJ6IWDGEBQYZ3) (dec_true factYXUVPEPVE7XT) (dec_true factIGNDOC7VP6XY) (dec_true fact5PF2BT773YBS) (dec_true factQ6KT33ZU4X2P)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨factAY6PDLGXGOTV, fact7X7QFNMNI6OC⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared01.fact23SI44P6WRE5, factZLUB55SMCSBR, Shared01.fact2MCFDMHWQWU4, fact4PK2TPPQYQRP, factXWNMEKN5YF7W, Shared01.fact3VY4WLRSAHOD, Shared01.factM4PZJ2ZUL7AE, Shared01.factRI5SVWIPDNZM, Shared01.fact2ZUTREKQ6MDB, Shared01.factSYGIYOP2NSBF, Shared01.factTVPPVCXOZJQN, Shared01.fact4ATK6ZD5QV23, Shared01.factYLCXRUTIPU5L, Shared01.factBFRGLX2EOOJY, Shared01.factCDXQKNSJEIR6, Shared01.factJ3UC2RHH7UXC, Shared01.factL7CWIFC6KQ4S, Shared01.factKV4EFRE4USZN, factMKNWM6MXKAQL, factMHQJOWJFUAW4, factBJXPWUP5ICTL, fact3TRYZNQGSJ3Z, Shared01.factKWMVFUOKVHNZ, factOKZO7AQEPLQW, Shared01.factFDPGZ3E24H55, Shared01.factLYBU27RU4FWY, Shared01.factD4TATKTA5UQ2, Shared01.factHMRJB5UTK4CT, Shared01.factZIXPL2TRMJH3, Shared01.factAOOGWMPHJ2WH, Shared01.factSGXHSJOIP2FC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared01.fact23SI44P6WRE5) (dec_true factZLUB55SMCSBR) (dec_true Shared01.fact2MCFDMHWQWU4) (dec_false fact4PK2TPPQYQRP) (dec_false factXWNMEKN5YF7W) (dec_false Shared01.fact3VY4WLRSAHOD) (dec_false Shared01.factM4PZJ2ZUL7AE) (dec_false Shared01.factRI5SVWIPDNZM) (dec_false Shared01.fact2ZUTREKQ6MDB) (dec_false Shared01.factSYGIYOP2NSBF) (dec_false Shared01.factTVPPVCXOZJQN) (dec_false Shared01.fact4ATK6ZD5QV23) (dec_true Shared01.factYLCXRUTIPU5L) (dec_true Shared01.factBFRGLX2EOOJY) (dec_true Shared01.factCDXQKNSJEIR6) (dec_true Shared01.factJ3UC2RHH7UXC) (dec_true Shared01.factL7CWIFC6KQ4S) (dec_true Shared01.factKV4EFRE4USZN) (dec_false factMKNWM6MXKAQL) (dec_false factMHQJOWJFUAW4) (dec_false factBJXPWUP5ICTL) (dec_false fact3TRYZNQGSJ3Z) (dec_false Shared01.factKWMVFUOKVHNZ) (dec_false factOKZO7AQEPLQW) (dec_true Shared01.factFDPGZ3E24H55) (dec_false Shared01.factLYBU27RU4FWY) (dec_false Shared01.factD4TATKTA5UQ2) (dec_true Shared01.factHMRJB5UTK4CT) (dec_true Shared01.factZIXPL2TRMJH3) (dec_true Shared01.factAOOGWMPHJ2WH) (dec_true Shared01.factSGXHSJOIP2FC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared01.factBHEO7RU42RHV, Shared01.factKUXIFN5RZK33⟩, realises155⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨factQHIP4XDDJNK6, fact2ZEQUPQQLYXV, factYMJSFRDBR62F, fact2JS66QGOJYXL, factW7GSR2HUG52K, fact3N67ZSFOXBFS, factDIHIZ7PLPQAE, factXCMSGCPA5PXO, factQY5FW7TKFCDM, fact4MGIWCE3U4EU, factAJWD6K7PRGF4, factIWO4M7OL4TPM, fact4J5UNJUBIIUO, factUNCWH4XWQIQH, factX6Z6UHOWUI5P, factAIMHPUDNVZ5B, factYOIUCELHAO3E, factNQY6IMUWMDR2, factNSWDS2TCGSNL, factACZU5LMLX4AF, factPNCIRQSNYZND, factAHZSCFLR5SJM, factRIXNGIQ2P64N, factVIJ35TW6AZUW, factQ3BX74LPTBUM, factGFPUZ7BUWGMR, fact7QYRCMEHHAS4, factSJYCNK4V3KPV, factXRVJIFYKM2MC, factQ5PGWIG4JJ56, factLOWRYSAMFAZN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false factQHIP4XDDJNK6) (dec_false fact2ZEQUPQQLYXV) (dec_false factYMJSFRDBR62F) (dec_false fact2JS66QGOJYXL) (dec_false factW7GSR2HUG52K) (dec_true fact3N67ZSFOXBFS) (dec_true factDIHIZ7PLPQAE) (dec_true factXCMSGCPA5PXO) (dec_true factQY5FW7TKFCDM) (dec_false fact4MGIWCE3U4EU) (dec_false factAJWD6K7PRGF4) (dec_true factIWO4M7OL4TPM) (dec_true fact4J5UNJUBIIUO) (dec_false factUNCWH4XWQIQH) (dec_false factX6Z6UHOWUI5P) (dec_true factAIMHPUDNVZ5B) (dec_true factYOIUCELHAO3E) (dec_true factNQY6IMUWMDR2) (dec_false factNSWDS2TCGSNL) (dec_true factACZU5LMLX4AF) (dec_false factPNCIRQSNYZND) (dec_false factAHZSCFLR5SJM) (dec_true factRIXNGIQ2P64N) (dec_false factVIJ35TW6AZUW) (dec_false factQ3BX74LPTBUM) (dec_true factGFPUZ7BUWGMR) (dec_true fact7QYRCMEHHAS4) (dec_true factSJYCNK4V3KPV) (dec_true factXRVJIFYKM2MC) (dec_true factQ5PGWIG4JJ56) (dec_true factLOWRYSAMFAZN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨factJQBVNPXNOVNT, factCUTSLUMMYR3T⟩, realises181⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨Shared01.factR65YE3TFKFCS, Shared01.factU43GAX5HT2PZ, Shared01.factZ66TQWN3CUB6, Shared01.factEEBQX33CKPRJ, Shared01.factFLRVMLW33VNH, Shared01.factJENTAEOU43NR, Shared01.factY4JKAKQJQ4AV, Shared01.factXVIM4DI57N57, Shared01.factGEQMZFXENIYF, Shared01.factNNXT7O6VL4F6, Shared01.factM6MNJHGZ2VKI, Shared01.factY2RQGTUFGCS6, Shared01.factOILS73XWGSG5, Shared01.factF6K452PFFS6X, Shared01.fact5ITE72PPFH2G, Shared01.factD66FVHDWD7OV, Shared01.factTTOL2UZI6OBG, Shared01.factH2QKYGLQH4PR, Shared01.fact3AJ6HM64QSIP, Shared01.fact3U4CR55TYHCD, Shared01.factZ4LIDUUYOPXW, Shared01.factMSWEGO4TOT2V, Shared01.factVDT2UMRDJT5N, Shared01.factJJDDGIYBJJG7, Shared01.factSQAA5WZHYY7Z, Shared01.fact5RWTF7NYENFW, Shared01.factO6WFHAJMKSQZ, Shared01.fact5VIXBCMLH6JQ, Shared01.fact5SAU2OFNOG4O, Shared01.factZDS34OKY6BV2, Shared01.factHCNIYY7Z4PX2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false Shared01.factR65YE3TFKFCS) (dec_false Shared01.factU43GAX5HT2PZ) (dec_false Shared01.factZ66TQWN3CUB6) (dec_false Shared01.factEEBQX33CKPRJ) (dec_false Shared01.factFLRVMLW33VNH) (dec_true Shared01.factJENTAEOU43NR) (dec_true Shared01.factY4JKAKQJQ4AV) (dec_true Shared01.factXVIM4DI57N57) (dec_true Shared01.factGEQMZFXENIYF) (dec_false Shared01.factNNXT7O6VL4F6) (dec_false Shared01.factM6MNJHGZ2VKI) (dec_true Shared01.factY2RQGTUFGCS6) (dec_true Shared01.factOILS73XWGSG5) (dec_false Shared01.factF6K452PFFS6X) (dec_false Shared01.fact5ITE72PPFH2G) (dec_true Shared01.factD66FVHDWD7OV) (dec_true Shared01.factTTOL2UZI6OBG) (dec_true Shared01.factH2QKYGLQH4PR) (dec_false Shared01.fact3AJ6HM64QSIP) (dec_false Shared01.fact3U4CR55TYHCD) (dec_true Shared01.factZ4LIDUUYOPXW) (dec_true Shared01.factMSWEGO4TOT2V) (dec_true Shared01.factVDT2UMRDJT5N) (dec_true Shared01.factJJDDGIYBJJG7) (dec_false Shared01.factSQAA5WZHYY7Z) (dec_true Shared01.fact5RWTF7NYENFW) (dec_true Shared01.factO6WFHAJMKSQZ) (dec_true Shared01.fact5VIXBCMLH6JQ) (dec_true Shared01.fact5SAU2OFNOG4O) (dec_true Shared01.factZDS34OKY6BV2) (dec_true Shared01.factHCNIYY7Z4PX2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared01.factF3TXXHE7LFMZ, Shared01.factK6ZP6FDQYJS2⟩, realises185⟩
-- 1001110000011010001000000000011: countable-dimensional-erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (PreconnectedSpace TopologyByExample.CountableErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) := ⟨Shared01.factS4A2KAWRQVP5, Shared01.factSIWANHW3R2PM, Shared01.factH2JPQK4TX4SS, Shared01.factASJP3TT2HGJZ, Shared01.factZWGC2A43I7EG, Shared01.factEGENOL3BGMX2, Shared01.factK4CARY73YC2L, Shared01.factTCP5GNAMVZVP, Shared01.factMKNDOBB2M5AB, Shared01.factZIXXVMONW3NC, Shared01.factETSVVFYVPUT3, Shared01.factOUTMDIGHU36T, Shared01.factI2ICZRIEUI2S, Shared01.factKFZ5YE2BU3V7, Shared01.factJWFTSLQACJYN, Shared01.factNZ2WBKO4D665, Shared01.factWPHSV3WNLLDV, Shared01.factHA7SWGPAOKQX, Shared01.factSH6ETXVLWJPG, Shared01.factXOTS7HPI7XVM, Shared01.factXL7AENA73XYE, factVAAD2DLHDCED, Shared01.factHDFBJ7QSZZFS, factDCGB56OZRWRB, Shared01.fact4LOAZ7XPHCP5, factWXOWEDV7I4N2, Shared01.fact5MZQODFIRSQO, Shared01.factB3HO5UBT6NBJ, Shared01.fact6SSVONLYLHAJ, Shared01.factBKFH3FUBJNF5, Shared01.factKQMSWSQCXCP2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow (TopologyByExample.CountableErdosStar.Space) = (fun i ↦ (1610897465 : Nat).testBit i.val) :=
  Core.mk_realises 1610897465 (dec_true Shared01.factS4A2KAWRQVP5) (dec_false Shared01.factSIWANHW3R2PM) (dec_false Shared01.factH2JPQK4TX4SS) (dec_true Shared01.factASJP3TT2HGJZ) (dec_true Shared01.factZWGC2A43I7EG) (dec_true Shared01.factEGENOL3BGMX2) (dec_false Shared01.factK4CARY73YC2L) (dec_false Shared01.factTCP5GNAMVZVP) (dec_false Shared01.factMKNDOBB2M5AB) (dec_false Shared01.factZIXXVMONW3NC) (dec_false Shared01.factETSVVFYVPUT3) (dec_true Shared01.factOUTMDIGHU36T) (dec_true Shared01.factI2ICZRIEUI2S) (dec_false Shared01.factKFZ5YE2BU3V7) (dec_true Shared01.factJWFTSLQACJYN) (dec_false Shared01.factNZ2WBKO4D665) (dec_false Shared01.factWPHSV3WNLLDV) (dec_false Shared01.factHA7SWGPAOKQX) (dec_true Shared01.factSH6ETXVLWJPG) (dec_false Shared01.factXOTS7HPI7XVM) (dec_false Shared01.factXL7AENA73XYE) (dec_false factVAAD2DLHDCED) (dec_false Shared01.factHDFBJ7QSZZFS) (dec_false factDCGB56OZRWRB) (dec_false Shared01.fact4LOAZ7XPHCP5) (dec_false factWXOWEDV7I4N2) (dec_false Shared01.fact5MZQODFIRSQO) (dec_false Shared01.factB3HO5UBT6NBJ) (dec_false Shared01.fact6SSVONLYLHAJ) (dec_true Shared01.factBKFH3FUBJNF5) (dec_true Shared01.factKQMSWSQCXCP2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610897465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableErdosStar.Space), inferInstance, ⟨Shared01.factPKNNCNXOI3V3, Shared01.factTS634CBUQCXM⟩, realises234⟩
-- 0000000000000000001000000000011: sum(countable-dimensional-erdos-star, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨factAYLVA4IOSV4T, factD6WON266KRBK, fact244WDTDELSGY, factSB2DSSY5HOL5, factSGDGBVX7PTOH, fact64QONSF6DRQZ, factFMA7DC677TDC, fact5M73K3XNSYUJ, factV46GUAN5AWZR, factJPFDPY273BNM, fact2QT54NKHWAAZ, factS53I6PCCCA2A, factT7OADACGLMU6, factVLKIWNIIM72X, factQNO4R5XNI73Z, fact4L7S2N5GZA42, factAIFXXMMO7FCJ, fact2ROQ2EEPMBMR, fact6X5AYVVL3GER, fact7KTT5DRAAZ6Z, factMMGM2FUZYYQZ, factK5R72VYLZS7K, factG2HLJNVQW7X5, fact23A3RAUKTEVY, factWTBFAZ536MYY, factOBAVOSGBWP6X, factCRUGRALICWYG, factLK5ANZIVJMD7, fact3WYNKOMCAHLT, factMDNG4YBZIX2T, factRVCQX3PDO3LO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610874880 : Nat).testBit i.val) :=
  Core.mk_realises 1610874880 (dec_false factAYLVA4IOSV4T) (dec_false factD6WON266KRBK) (dec_false fact244WDTDELSGY) (dec_false factSB2DSSY5HOL5) (dec_false factSGDGBVX7PTOH) (dec_false fact64QONSF6DRQZ) (dec_false factFMA7DC677TDC) (dec_false fact5M73K3XNSYUJ) (dec_false factV46GUAN5AWZR) (dec_false factJPFDPY273BNM) (dec_false fact2QT54NKHWAAZ) (dec_false factS53I6PCCCA2A) (dec_false factT7OADACGLMU6) (dec_false factVLKIWNIIM72X) (dec_false factQNO4R5XNI73Z) (dec_false fact4L7S2N5GZA42) (dec_false factAIFXXMMO7FCJ) (dec_false fact2ROQ2EEPMBMR) (dec_true fact6X5AYVVL3GER) (dec_false fact7KTT5DRAAZ6Z) (dec_false factMMGM2FUZYYQZ) (dec_false factK5R72VYLZS7K) (dec_false factG2HLJNVQW7X5) (dec_false fact23A3RAUKTEVY) (dec_false factWTBFAZ536MYY) (dec_false factOBAVOSGBWP6X) (dec_false factCRUGRALICWYG) (dec_false factLK5ANZIVJMD7) (dec_false fact3WYNKOMCAHLT) (dec_true factMDNG4YBZIX2T) (dec_true factRVCQX3PDO3LO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610874880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨factCBPZGWTYTQ5Q, factGNI4NFER37WI⟩, realises237⟩
-- 0000000000001000000000000000011: sum(circle, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨factFKWZJHRSERW4, factKC4LKDRRK4Y6, factNDJ7IONDJSLI, factJMZPAI4B5J7G, factQ3AJVYLPZGUN, factTMF7SDTW6AKR, factP64BTJIJRUHY, factBO6YJY6Q6QNJ, factZ7RTDNUP3QS4, factVD7MD4JNSEB5, factREPF4SDREVZ7, factBXJR6YKMD45V, factD2Z4JKXZRIJ4, fact6OFCASO3RPSQ, factA3SGWDGBVPEK, fact7MTFRQVZZ73W, factQGLBA25762Z3, fact424UI5MAO6OT, fact4C4OASX757KS, factNBV6IAJJDG7W, factAXIMWETVATHO, fact4PYYXWAIPS5S, factCYAMB2YJ7FJZ, factHYQTEFEJ7R3L, factDBDKGVTNHXOK, fact65EWJ5YTFNSS, factDABR7YYFUS3Z, fact2PW7LI4QWFBQ, factP2NZ3HL2MWDO, factOC5RYTKGDCBI, factATPPJXSF4PRW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610616832 : Nat).testBit i.val) :=
  Core.mk_realises 1610616832 (dec_false factFKWZJHRSERW4) (dec_false factKC4LKDRRK4Y6) (dec_false factNDJ7IONDJSLI) (dec_false factJMZPAI4B5J7G) (dec_false factQ3AJVYLPZGUN) (dec_false factTMF7SDTW6AKR) (dec_false factP64BTJIJRUHY) (dec_false factBO6YJY6Q6QNJ) (dec_false factZ7RTDNUP3QS4) (dec_false factVD7MD4JNSEB5) (dec_false factREPF4SDREVZ7) (dec_false factBXJR6YKMD45V) (dec_true factD2Z4JKXZRIJ4) (dec_false fact6OFCASO3RPSQ) (dec_false factA3SGWDGBVPEK) (dec_false fact7MTFRQVZZ73W) (dec_false factQGLBA25762Z3) (dec_false fact424UI5MAO6OT) (dec_false fact4C4OASX757KS) (dec_false factNBV6IAJJDG7W) (dec_false factAXIMWETVATHO) (dec_false fact4PYYXWAIPS5S) (dec_false factCYAMB2YJ7FJZ) (dec_false factHYQTEFEJ7R3L) (dec_false factDBDKGVTNHXOK) (dec_false fact65EWJ5YTFNSS) (dec_false factDABR7YYFUS3Z) (dec_false fact2PW7LI4QWFBQ) (dec_false factP2NZ3HL2MWDO) (dec_true factOC5RYTKGDCBI) (dec_true factATPPJXSF4PRW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610616832 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨factKSHME55EEK3M, factOJ25RZ5N3JNI⟩, realises242⟩
-- 0000010000011000000000000000011: sum(cantor-set, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨factG3NY6KRJH2RI, fact7M7JDDUDOBOG, factBYYIPB7PSOZ6, factUXUKTTYZ3BVX, factAGFONE5Y6NEY, factFUQU7Z3VY77M, fact7YBJU2VJ7U7D, factUNIAMQTNU24G, factFA34TOSOVLTY, factDZJIAWIGCLH4, factE5PXE5GBSLEV, fact6NISVNEVPVY7, factEVJP325C5CDC, factAE327FAWED66, factMVVCR26TSLYZ, factLJHZQHIHUK6N, factN5ZDJXVKMSQS, factTEURK6PCNWPR, fact6SNDJ7YSUQW3, fact3JHPZ2JKBIDA, factLDFGKG2JSMGQ, fact7AOHCKNEOXNA, factS4KXTGW3NVV3, factAPQ3ZRGOEUBC, factFHAYRK5T5U5J, factKLSTXXHULCD6, factOMTY2EWD25UJ, factKVOE3UX3EA63, factLCPONSTMSEZH, factN4MF32XX6IPS, factYS5265MWXHQM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610618912 : Nat).testBit i.val) :=
  Core.mk_realises 1610618912 (dec_false factG3NY6KRJH2RI) (dec_false fact7M7JDDUDOBOG) (dec_false factBYYIPB7PSOZ6) (dec_false factUXUKTTYZ3BVX) (dec_false factAGFONE5Y6NEY) (dec_true factFUQU7Z3VY77M) (dec_false fact7YBJU2VJ7U7D) (dec_false factUNIAMQTNU24G) (dec_false factFA34TOSOVLTY) (dec_false factDZJIAWIGCLH4) (dec_false factE5PXE5GBSLEV) (dec_true fact6NISVNEVPVY7) (dec_true factEVJP325C5CDC) (dec_false factAE327FAWED66) (dec_false factMVVCR26TSLYZ) (dec_false factLJHZQHIHUK6N) (dec_false factN5ZDJXVKMSQS) (dec_false factTEURK6PCNWPR) (dec_false fact6SNDJ7YSUQW3) (dec_false fact3JHPZ2JKBIDA) (dec_false factLDFGKG2JSMGQ) (dec_false fact7AOHCKNEOXNA) (dec_false factS4KXTGW3NVV3) (dec_false factAPQ3ZRGOEUBC) (dec_false factFHAYRK5T5U5J) (dec_false factKLSTXXHULCD6) (dec_false factOMTY2EWD25UJ) (dec_false factKVOE3UX3EA63) (dec_false factLCPONSTMSEZH) (dec_true factN4MF32XX6IPS) (dec_true factYS5265MWXHQM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610618912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨factYATQ5ZB5FUAV, factMMF6STTLSPPA⟩, realises252⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
