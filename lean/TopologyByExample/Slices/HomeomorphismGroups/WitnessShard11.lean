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
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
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
import TopologyByExample.Theorems.CuratedHundredResolutions
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.HasClosedPoint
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
import TopologyByExample.Theorems.LocalCountabilityObstructions
import TopologyByExample.Theorems.LocalProperties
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
import TopologyByExample.Theorems.OrdinalRayArcs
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev spLYJTFOGDBXBH := (Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev spEHY3O73DWPSX := (CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev spHV7A7TOFQEIA := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)
private noncomputable abbrev spV37ONDVHMOOJ := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp4GXKLFEFK2N7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev spQZDATVPHZQN5 := Topology.WithUpperSet TopologyByExample.OmegaOne
private noncomputable abbrev spGSIOYSJMKU45 := (ℕ) × (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev spOZRPFI2WF6AU := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp2TOBCMPOG63N := (ℕ → Bool) ⊕ (Circle × unitInterval)
private noncomputable abbrev spTWXXI6XYGCIC := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact7ZVMVUU6DC32 : ¬(TopologyByExample.RigidSpace (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact35ERTFUR3A7U («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem factHK6P3LR4Y6XC : ¬(TopologyByExample.FiniteHomeomorphismGroup (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factDFQWE6BEEUNS («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem factQOBLKXLE6CEB : ¬(TopologyByExample.CountableHomeomorphismGroup (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNBOD5V3M76RA («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem factQ6WGIOH3FKHY : ¬(TopologyByExample.AbelianHomeomorphismGroup (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factJ2ITZT25VVIK («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem factFMUYZCY3BDPC : ¬(TopologyByExample.TorsionHomeomorphismGroup (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factQWG33HFA5PGD («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem factS7I6KTUF3TS6 : TopologyByExample.CompactOpenHomeoGroup (spOZRPFI2WF6AU) :=
  propLogicKYWSBY647C7G _ _ Shared01.factGRM6OWOKXTJR («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h14
private theorem factXNN2NV46ABJT : ¬(TopologyByExample.HomogeneousSpace (spOZRPFI2WF6AU)) :=
  have _h15 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem factWVACZWT7JJYD : T0Space (spOZRPFI2WF6AU) :=
  propLogicKYWSBY647C7G _ _ Shared01.factN6XS3NTYFNIT («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem factTT2QCP6P6K4W : ¬(T1Space (spOZRPFI2WF6AU)) :=
  have _h21 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem factPQZHXPFB3DJ6 : ¬(TopologyByExample.BihomogeneousSpace (spOZRPFI2WF6AU)) :=
  propLogicNXLAYIACK4BU _ _ _ factWVACZWT7JJYD factTT2QCP6P6K4W (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spOZRPFI2WF6AU)))
private theorem factWJYU2C6Y6WDK : TopologyByExample.HasClosedPoint ℝ :=
  have _h27 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
private theorem factSPBZ26IJR2C7 : TopologyByExample.HasClosedPoint (spOZRPFI2WF6AU) :=
  propLogicOVQ5B3QYRHE2 _ _ factWJYU2C6Y6WDK (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℝ)))
private theorem fact36TP62FJLBX4 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spOZRPFI2WF6AU)) :=
  propLogicWXQKIVGF57I7 _ _ _ factTT2QCP6P6K4W factSPBZ26IJR2C7 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (spOZRPFI2WF6AU)) (h2 := h2))
private theorem factEEIOEA6ZQJLI : ¬(TopologyByExample.UniquelyHomogeneousSpace (spOZRPFI2WF6AU)) :=
  propLogicBTI3WTX5LYSO _ _ factXNN2NV46ABJT (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spOZRPFI2WF6AU)))
private theorem fact4KPKW4LFS7AE : TopologyByExample.FinitelyManyOrbitsSpace (spOZRPFI2WF6AU) :=
  propLogicKYWSBY647C7G _ _ Shared01.factYLQKHMK7F6J3 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem factU53Z4MYIBYGA : ¬(TopologyByExample.OpenOrbitsSpace (spOZRPFI2WF6AU)) :=
  have _h36 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem factM3ZUUKHRBWPY : TopologyByExample.HomeomorphismFixedPointProperty (spOZRPFI2WF6AU) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem factHQIHYWTQ4MZG : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spOZRPFI2WF6AU)) :=
  propLogicBTI3WTX5LYSO _ _ factU53Z4MYIBYGA (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spOZRPFI2WF6AU)))
private theorem factSVRODOVS5IHS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOZRPFI2WF6AU)) :=
  have _h43 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem factKTFYUKEYZZXB : ¬(T2Space (spOZRPFI2WF6AU)) :=
  have _h47 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact3CHWKTQOQM52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spOZRPFI2WF6AU)) :=
  propLogicNXLAYIACK4BU _ _ _ factWVACZWT7JJYD factKTFYUKEYZZXB (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spOZRPFI2WF6AU)))
private theorem factC4IZG63TYEOU : ¬(CompactSpace (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factORBRTPO755C3 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem factES5SFN5DCHCU : TopologyByExample.PathPreconnectedSpace (spOZRPFI2WF6AU) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem factKIDIWWXYUCN4 : PreconnectedSpace (spOZRPFI2WF6AU) :=
  propLogicOVQ5B3QYRHE2 _ _ factES5SFN5DCHCU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spOZRPFI2WF6AU)))
private theorem factCFQJPNXLFK6X : ¬(TopologicalSpace.MetrizableSpace (spOZRPFI2WF6AU)) :=
  propLogicHSOW4744KAQM _ _ factKTFYUKEYZZXB (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spOZRPFI2WF6AU)))
private theorem factWVXDZPO2WXJU : ¬(ZeroDimensionalSpace (spOZRPFI2WF6AU)) :=
  have _h60 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem factNEV5IVLJX47J : ¬(DiscreteTopology (spOZRPFI2WF6AU)) :=
  propLogicHSOW4744KAQM _ _ factWVXDZPO2WXJU (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (spOZRPFI2WF6AU)))
private theorem factGR2426E26RJ7 : ¬(Finite (spOZRPFI2WF6AU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factEHXG6KG7HX76 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem factR3IDZRXQUCV5 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem factH5GD6HYLLC5D : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem factPRBYCIUTUXSJ : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem factUP7PI5QZ5PRL : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem factSLNHPT6PXNEY : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem factSZK62QEXEFSH : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
private theorem factFH3OWNN27C3T : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27A7SAUGIGCQ _ _ factSZK62QEXEFSH (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (ℝ)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h80 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h80
  have h79 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h80
    exact (inferInstance))
  exact h79
private theorem factVMOUJT2B2EPD : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h78 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h81 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.factRSWT63ZE73VV Shared01.factGRM6OWOKXTJR Shared01.fact7CFA3XEKTBXX factFH3OWNN27C3T («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem factNL6WZINCSBOQ : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact6YMX73T23BJ4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
private theorem factAMP52YROIRVI : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h86 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h87 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMZQVVX55HZD _ _ _ _ _ factNL6WZINCSBOQ Shared01.factUVHLNSEAZAAW («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem factRNNF3WRL736J : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factAMP52YROIRVI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem factS3EIJEL6TKU5 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h93 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h94 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact5NAPMU2TGSHO : ¬(TotallySeparatedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factNL6WZINCSBOQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
private theorem factQBW534QLQGDZ : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact76T6A3WZIB4D : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicYFONIEFLNX4A _ _ _ factS3EIJEL6TKU5 factQBW534QLQGDZ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem factJMKBEVJNSE7N : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem factLDZL5B4YE2SR : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicLWJE4IVQAAPA _ _ _ factS3EIJEL6TKU5 factJMKBEVJNSE7N (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem factRSRBI2NYRNCA : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factYLQKHMK7F6J3 Shared01.factMBKX3KC6WEL3 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact6HY7KDKBXEKP : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
private theorem factNAWIMDTG2VVS : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ fact6HY7KDKBXEKP (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
private theorem factXCEYWIV2M2QH : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7XPW3ZPNTAOP factNAWIMDTG2VVS («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem factJVSWAF7YZD4T : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.fact4ZITIS3LSJUD Shared01.factGFKFR5NLJZ3A («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem factGBPPMPPF2GEH : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIFUZKMYVQ2NW fact6HY7KDKBXEKP («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem factDEW7IBQ3TMLS : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factQAHQQ64WXGSH Shared01.fact5KWQUD5MS5TH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem factGRMLHB45GQ3O : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factRNNF3WRL736J (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem factMPCZAU43AHI5 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factX7E4JT5B7UY7 Shared01.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact24ATURATLAUT : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factL2R2SRW6CPR6 Shared01.factSKNEE3JBF5W7 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem factQBZGSOW2EXU5 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem factR7WP3S7S2IMR : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJBDAY6ADIMF2 Shared01.fact3PQJRGBLGRZY («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact3FTROS5WXGB5 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem factABAMHEDR4AMC : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factN6XS3NTYFNIT Shared01.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h134 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h136 : Nonempty unitInterval := inferInstance
  exact h136
private theorem factKRQ4HBG2PRVP : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h135 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h137 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factCIKWFC6WYNTR : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h140 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h141 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factGLFI637JXYDA («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact4W3BNRFUIDK5 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h144 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h145 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factVSCMPKVDORVT («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factLDDG2JYIYKAR : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h148 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h149 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact5XGENBAJDT2P («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factLOX6MCWMYVFR : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h152 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h153 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factX3D5YINU6XVZ («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factFAFCU67425EM : CompactSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZDGZINGKFVX6 Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factMMY3VN6GXYDO : T2Space (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factWAWTMTDH57HF Shared01.factSS6P6ERTSIAR (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factF7ZWTKLRO7VY : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ factFAFCU67425EM factMMY3VN6GXYDO (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem factDLRY25YRGWL5 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem factZRUOTPVXFVGF : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factDLRY25YRGWL5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem factO5P5E7ROB6Y3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ factZRUOTPVXFVGF (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem factGXXFGHL34JS2 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ factDLRY25YRGWL5 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem factZ5YGNU5PGL6X : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem factPBVHPKIU4UIR : PreconnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact7IOEVKABKI3D Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factE6T65M22NDRQ : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogicCEAWPNL42FWE _ _ _ factPBVHPKIU4UIR factDLRY25YRGWL5 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem factK6OV4BCKQJHV : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h172 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h173 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factTUXUVAZD7S7E : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ factE6T65M22NDRQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem factMIQEADWWAXHN : WeaklyLocallyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ Shared01.factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
private theorem factKXM4P5V2OUKI : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factIY3QLZ5QH3WA factMIQEADWWAXHN (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
private theorem factQ4ELNGA45CVM : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ factKXM4P5V2OUKI Shared01.factDRIPGJVWVZKG (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factDKELHJR4QY3V : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTGINRJEPPBZW Shared01.factT7JRU7IEPCOS (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact2EQETW5VIBJO : LocallyCompactSpace unitInterval :=
  propLogicIRMZMUXRMMDI _ _ _ fact6JIIX4VPO64F Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem factMN6AM77UNZDY : LocallyCompactSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factK6TBV6VPJPSI fact2EQETW5VIBJO (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact3HJN4DT7BPR7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogicSP3Q2EB54K4Z _ _ _ _ _ _ factQ4ELNGA45CVM factDKELHJR4QY3V factPBVHPKIU4UIR factMN6AM77UNZDY factZRUOTPVXFVGF (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem factZT3V626TFATM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factZRUOTPVXFVGF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem factKLGINKHKFCX2 : T1Space (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factOVXCWNN4WN4W Shared01.factG5PJV4MCKXPT (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factHAR2MI22O2XY : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factIY3QLZ5QH3WA Shared01.factPWAVRZOKONXE (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factVHBR5MCFZ5AJ : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h198 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem factP533VYPSJPCE : ¬(Finite (Circle × unitInterval)) :=
  have _h201 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h202 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factJETZUMMSPDJB («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem factR4YAZVKCM2SQ : T0Space (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factHJL5TOA66M42 Shared01.factRUTNTL5GGJM3 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factVMXRRZJMMDBQ : ¬(TopologyByExample.RigidSpace (sp2TOBCMPOG63N)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factSBFMRSJ2MF4R : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2TOBCMPOG63N)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factJNZQUIQNP5H4 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factMOGSPO3ZU4P6 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2TOBCMPOG63N)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factQD4XOBC7PB3Y («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factLK27XPDPVMZB : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2TOBCMPOG63N)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factCUE3PJ65QAKL («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factWEG4UU5MHM62 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2TOBCMPOG63N)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factNB64YOUWEL55 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact5SHT3Y5WQPIP : CompactSpace (sp2TOBCMPOG63N) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV factFAFCU67425EM («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factY4VFYPOUGC3S : T2Space (sp2TOBCMPOG63N) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST factMMY3VN6GXYDO («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact4N4ZDMNNMPXL : TopologyByExample.CompactOpenHomeoGroup (sp2TOBCMPOG63N) :=
  propLogicB6XQEAJICZUX _ _ _ fact5SHT3Y5WQPIP factY4VFYPOUGC3S (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2TOBCMPOG63N)))
private theorem factZ66TQWN3CUB6 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ Shared01.factL2AEPAGEGLDJ («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem factMXZWGAOPM7Z6 : LocallyConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact6JIIX4VPO64F (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem factAXWW6XADYPZ7 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factBAXPULWZJPXK factMXZWGAOPM7Z6 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h229 : Nonempty (ℕ → Bool) := inferInstance
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionP3YEKET6ZBYM : Nonempty (Circle × unitInterval) := by
  have h232 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h232
  have h233 : Nonempty unitInterval := conditionVFLEODVY2N7W
  let : Nonempty unitInterval := h233
  have h231 : Nonempty (Circle × unitInterval) := inferInstance
  exact h231
private theorem factN4XS6AXUDRYM : ¬(TopologyByExample.HomogeneousSpace (sp2TOBCMPOG63N)) :=
  have _h230 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h234 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  propLogicQWYIEXF7PNPU _ _ _ factZ66TQWN3CUB6 factAXWW6XADYPZ7 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factF2AVESQPRX6R : ¬(TopologyByExample.BihomogeneousSpace (sp2TOBCMPOG63N)) :=
  propLogicHSOW4744KAQM _ _ factN4XS6AXUDRYM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2TOBCMPOG63N)))
private theorem factYX5LZR3J6YA6 : ¬(PreconnectedSpace (sp2TOBCMPOG63N)) :=
  have _h240 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h241 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factR4LJZUCV6ZKY : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h245 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h246 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem factT7RETU4EACO7 : ¬(TotallySeparatedSpace (sp2TOBCMPOG63N)) :=
  propLogicEORSNBC7IGRK _ _ _ factR4LJZUCV6ZKY («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact7EO4HG3UGCUQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2TOBCMPOG63N)) :=
  propLogicYFONIEFLNX4A _ _ _ factYX5LZR3J6YA6 factT7RETU4EACO7 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2TOBCMPOG63N)) (h2 := h2))
private theorem factOTEOEE6OILMJ : ¬(DiscreteTopology (sp2TOBCMPOG63N)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factWXJLJ4HGS4QN : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2TOBCMPOG63N)) :=
  propLogicLWJE4IVQAAPA _ _ _ factYX5LZR3J6YA6 factOTEOEE6OILMJ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2TOBCMPOG63N)) (h2 := h2))
private theorem factF7T2JIRORBON : TopologyByExample.FinitelyManyOrbitsSpace (sp2TOBCMPOG63N) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact3BELMNYEYRYN factZ5YGNU5PGL6X (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factCY5OYSSTMK5Q : ¬(TopologyByExample.OpenOrbitsSpace (sp2TOBCMPOG63N)) :=
  propLogicEORSNBC7IGRK _ _ _ factE6T65M22NDRQ («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factJZBI2H3JNIGP : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2TOBCMPOG63N)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.factXMEK3QJDUOQB factK6OV4BCKQJHV («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact2NGH6Q3K3ZDU : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2TOBCMPOG63N)) :=
  propLogicEORSNBC7IGRK _ _ _ factTUXUVAZD7S7E («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem factIXWVKI57XSFA : SecondCountableTopology (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZMIH2WLE7WN7 factMKMWRJW6O4OG (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact2F23JH3M24S2 : SecondCountableTopology (sp2TOBCMPOG63N) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBT7MKTLRPNFQ factIXWVKI57XSFA («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factUFIGJ3CYKM2C : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2TOBCMPOG63N)) :=
  propLogicNDFIW4KYMVYV _ _ _ fact2F23JH3M24S2 factCY5OYSSTMK5Q (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2TOBCMPOG63N)))
private theorem factJZY34TOOTPJ3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2TOBCMPOG63N)) :=
  propLogicHSOW4744KAQM _ _ factF2AVESQPRX6R (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2TOBCMPOG63N)))
private theorem factX3NYJOVLJ7RP : T1Space (sp2TOBCMPOG63N) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5GLI347YJ3VN factKLGINKHKFCX2 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factVXSPGFDHAECE : TopologicalSpace.MetrizableSpace (sp2TOBCMPOG63N) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIFD54UPLY4ZX factHAR2MI22O2XY («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factIH7OL4D5GGAR : ¬(Finite (sp2TOBCMPOG63N)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem factUZ6VYVBDMQ2T : T0Space (sp2TOBCMPOG63N) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXKCA2SNCBRKI factR4YAZVKCM2SQ («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact7I54GU5AGYZL : ¬(TopologyByExample.RigidSpace (spHV7A7TOFQEIA)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factN6IG7SBVAM3P («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factASWC6JPDO5AL : ¬(TopologyByExample.FiniteHomeomorphismGroup (spHV7A7TOFQEIA)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factIEGXHYGMSNSN («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factKBPIVBPOCJES : ¬(TopologyByExample.CountableHomeomorphismGroup (spHV7A7TOFQEIA)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factXY6QV6IW5PE7 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact4QSPXRMGBPPO : ¬(TopologyByExample.AbelianHomeomorphismGroup (spHV7A7TOFQEIA)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factY76TC7AJDGHE («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factYTV2WD5IZEBS : ¬(TopologyByExample.TorsionHomeomorphismGroup (spHV7A7TOFQEIA)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factLOX6MCWMYVFR («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factQRCEIM24TYAB : CompactSpace (spHV7A7TOFQEIA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact74RRFT5PSA3N factFAFCU67425EM («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factNXTQY6IXF544 : T2Space (spHV7A7TOFQEIA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBZPXOXY5VBP factMMY3VN6GXYDO («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factACYY7AYTYMQP : TopologyByExample.CompactOpenHomeoGroup (spHV7A7TOFQEIA) :=
  propLogicB6XQEAJICZUX _ _ _ factQRCEIM24TYAB factNXTQY6IXF544 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (spHV7A7TOFQEIA)))
private theorem fact3ZDTAQPN7RKZ : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem factILACWWG2SPAU : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factS4YV24X5KP5V : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factILACWWG2SPAU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factWWQCEFJX4WJT : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.fact6T573DSU623A factS4YV24X5KP5V (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVJRPSX6ZI6J : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h303 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h303
private theorem factY7IT7VJLZSVX : ¬(TopologyByExample.HomogeneousSpace (spHV7A7TOFQEIA)) :=
  have _h304 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h305 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  propLogicQWYIEXF7PNPU _ _ _ factWWQCEFJX4WJT factAXWW6XADYPZ7 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factWKRDYIQRBASZ : ¬(TopologyByExample.BihomogeneousSpace (spHV7A7TOFQEIA)) :=
  propLogicHSOW4744KAQM _ _ factY7IT7VJLZSVX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spHV7A7TOFQEIA)))
private theorem factGLZ3H4LKWYM5 : ¬(PreconnectedSpace (spHV7A7TOFQEIA)) :=
  have _h311 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h312 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factHWAXWMRGVB5E : ¬(TotallySeparatedSpace (spHV7A7TOFQEIA)) :=
  propLogicEORSNBC7IGRK _ _ _ factR4LJZUCV6ZKY («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factBLC3MTM4LHFY : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spHV7A7TOFQEIA)) :=
  propLogicYFONIEFLNX4A _ _ _ factGLZ3H4LKWYM5 factHWAXWMRGVB5E (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spHV7A7TOFQEIA)) (h2 := h2))
private theorem factYIFHSDNNVNCR : ¬(DiscreteTopology (spHV7A7TOFQEIA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4TP4JYPY73PA («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factETMO4GKGJXS4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spHV7A7TOFQEIA)) :=
  propLogicLWJE4IVQAAPA _ _ _ factGLZ3H4LKWYM5 factYIFHSDNNVNCR (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spHV7A7TOFQEIA)) (h2 := h2))
private theorem factFXJVEJ7LZP4X : TopologyByExample.FinitelyManyOrbitsSpace (spHV7A7TOFQEIA) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXTLT5NU2JV7T factZ5YGNU5PGL6X (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factKV37IKNYGZJ6 : ¬(TopologyByExample.OpenOrbitsSpace (spHV7A7TOFQEIA)) :=
  propLogicEORSNBC7IGRK _ _ _ factE6T65M22NDRQ («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factSKLAKNRITN7Y : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spHV7A7TOFQEIA)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.factZQZNJ3G72QT6 factK6OV4BCKQJHV («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact6ZOGV3NEDSE3 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spHV7A7TOFQEIA)) :=
  propLogicEORSNBC7IGRK _ _ _ factTUXUVAZD7S7E («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factWKTIXZNSETWW : ¬(TopologicalSpace.SeparableSpace (spHV7A7TOFQEIA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDUF7CBHZXH56 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factUSNKJH3IC2VJ : TopologyByExample.CountableDenseHomogeneousSpace (spHV7A7TOFQEIA) :=
  propLogicCMPIRBUYC3IY _ _ factWKTIXZNSETWW (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spHV7A7TOFQEIA)) (h1 := h1))
private theorem factGLDMNWQEHSHI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHV7A7TOFQEIA)) :=
  propLogicHSOW4744KAQM _ _ factWKRDYIQRBASZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spHV7A7TOFQEIA)))
private theorem factEHGN3EC6JKQK : T1Space (spHV7A7TOFQEIA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPDNMPFDPCCR3 factKLGINKHKFCX2 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factRHKEP4R7SX57 : ¬(TopologicalSpace.MetrizableSpace (spHV7A7TOFQEIA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem factNHJ4FODGF64J : ¬(Finite (spHV7A7TOFQEIA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact5VR7532LBBW4 : T0Space (spHV7A7TOFQEIA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH5ZCAIDWEHCY factR4YAZVKCM2SQ («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVKL4Z2UN2EHR : Nonempty TopologyByExample.PostOfficeMetric := by
  have h345 : Nonempty TopologyByExample.PostOfficeMetric := inferInstance
  exact h345
private theorem factLVB2VD2VUIWZ : ¬(TopologyByExample.RigidSpace (spGSIOYSJMKU45)) :=
  have _h344 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h346 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicAQEP42RROULG _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factJDIRAKUC5S7G : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGSIOYSJMKU45)) :=
  have _h349 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h350 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicAQEP42RROULG _ _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.product-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factOTPCFAIPYFES : ¬(TopologyByExample.CountableHomeomorphismGroup (spGSIOYSJMKU45)) :=
  have _h353 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h354 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicAQEP42RROULG _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factCGKGQSCB6UNJ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spGSIOYSJMKU45)) :=
  have _h357 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h358 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicAQEP42RROULG _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factVN6HLOSJZNOP : ¬(TopologyByExample.TorsionHomeomorphismGroup (spGSIOYSJMKU45)) :=
  have _h361 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h362 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicAQEP42RROULG _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factBH3RMI2FLAIH : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric := inferInstance
private theorem factAHSY5QDG3KZN : T2Space TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factBH3RMI2FLAIH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factMMYLEHDFIXJD : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
private theorem factSLZTVABXNOOH : TopologyByExample.ScatteredSpace TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factMMYLEHDFIXJD (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact43QUH7IZ3GTP : RegularSpace TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factBH3RMI2FLAIH (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factPBVCL23VSV7V : FirstCountableTopology TopologyByExample.PostOfficeMetric :=
  propLogicOVQ5B3QYRHE2 _ _ factBH3RMI2FLAIH (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factBX4VGVNRVAM4 : FrechetUrysohnSpace TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factPBVCL23VSV7V (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factTIC7RR66MRFQ : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
private theorem factIHMRIXGJ7LMV : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric) :=
  propLogicOZGEHFF4T52M _ _ _ _ _ factSLZTVABXNOOH fact43QUH7IZ3GTP factBX4VGVNRVAM4 factTIC7RR66MRFQ (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factWPGATYSE46UL : ¬(TopologyByExample.CompactOpenHomeoGroup (spGSIOYSJMKU45)) :=
  have _h377 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic7VBNBZ2AMHZD _ _ _ _ Shared01.factSKNEE3JBF5W7 factAHSY5QDG3KZN factIHMRIXGJ7LMV («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factJ5TQ42GP2WWU : TopologyByExample.ScatteredSpace (spGSIOYSJMKU45) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJY2G4VY62ZXB factSLZTVABXNOOH (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factMUKSZYU4BUEY : ¬(DiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogicHSOW4744KAQM _ _ factTIC7RR66MRFQ (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factHVWKMA6SPJ5A : ¬(DiscreteTopology (spGSIOYSJMKU45)) :=
  have _h385 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ factMUKSZYU4BUEY («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factT5ZYIO4GUPGY : ¬(TopologyByExample.HomogeneousSpace (spGSIOYSJMKU45)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJ5TQ42GP2WWU factHVWKMA6SPJ5A (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spGSIOYSJMKU45)))
private theorem factY7CB2OZOCSTL : ¬(TopologyByExample.BihomogeneousSpace (spGSIOYSJMKU45)) :=
  propLogicHSOW4744KAQM _ _ factT5ZYIO4GUPGY (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spGSIOYSJMKU45)))
private theorem factIW6ZVSOXTSRJ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGSIOYSJMKU45)) :=
  propLogicBTI3WTX5LYSO _ _ factY7CB2OZOCSTL (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spGSIOYSJMKU45)))
private theorem factXMFRQ3PW4R2I : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGSIOYSJMKU45)) :=
  have _h393 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h394 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.factHGPMQ6ALBPPA Shared01.factECCDRE7LBHV6 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factUH4PITQVVJ5R : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factMMYLEHDFIXJD (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factGHXTD6VUVVX2 : TopologyByExample.FinitelyManyOrbitsSpace (spGSIOYSJMKU45) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factMBKX3KC6WEL3 factUH4PITQVVJ5R (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factV23UNG56KTAQ : ¬(TopologyByExample.OpenOrbitsSpace (spGSIOYSJMKU45)) :=
  propLogic7P4VMALEVM6E _ _ _ factJ5TQ42GP2WWU factHVWKMA6SPJ5A (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (spGSIOYSJMKU45)))
private theorem fact7ZEJ2ZK377WD : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spGSIOYSJMKU45)) :=
  have _h403 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h404 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicAQEP42RROULG _ _ _ Shared01.factGFKFR5NLJZ3A («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact3MH3UB4SLQWQ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGSIOYSJMKU45)) :=
  propLogicBTI3WTX5LYSO _ _ factV23UNG56KTAQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spGSIOYSJMKU45)))
private theorem fact4YXUX4P53FVG : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_locallyCountable
private theorem factKCXGINAJCJAS : ¬(Countable TopologyByExample.PostOfficeMetric) :=
  propLogicHSOW4744KAQM _ _ fact4YXUX4P53FVG (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factUUWRZWYYCXVP : ¬(∀ S : Set (Set TopologyByExample.PostOfficeMetric), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic35ABAMOZBBM3 _ _ _ factMMYLEHDFIXJD factKCXGINAJCJAS (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.PostOfficeMetric)) (h2 := h2))
private theorem factJRIKO65U4IPW : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factUUWRZWYYCXVP (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factP47O6VGUJ4BL : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric :=
  propLogicCMPIRBUYC3IY _ _ factJRIKO65U4IPW (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem factMJLYI27C6QXX : TopologyByExample.CountableDenseHomogeneousSpace (spGSIOYSJMKU45) :=
  propLogicNQK6ZN2NMTCG _ _ _ _ _ Shared01.factRSWT63ZE73VV factP47O6VGUJ4BL («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factORJSV5IAOGYE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGSIOYSJMKU45)) :=
  propLogicHSOW4744KAQM _ _ factY7CB2OZOCSTL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spGSIOYSJMKU45)))
private theorem factMMOD6LLWKEMD : T1Space TopologyByExample.PostOfficeMetric :=
  propLogicOVQ5B3QYRHE2 _ _ factAHSY5QDG3KZN (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factYIZAZUZGKDLL : T1Space (spGSIOYSJMKU45) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJLP57V5TYRIU factMMOD6LLWKEMD (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact45O5AFCN26UE : T2Space (spGSIOYSJMKU45) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factSKNEE3JBF5W7 factAHSY5QDG3KZN (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factL27WPMWTONOM : ¬(CompactSpace (spGSIOYSJMKU45)) :=
  have _h427 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h428 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factVIICZQSQPM53 : ¬(PreconnectedSpace (spGSIOYSJMKU45)) :=
  have _h431 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h432 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factCNNXADDPIPGU : TopologicalSpace.MetrizableSpace (spGSIOYSJMKU45) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact3PQJRGBLGRZY factBH3RMI2FLAIH (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factC3RE7AORRHHJ : ¬(Finite (spGSIOYSJMKU45)) :=
  have _h437 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h438 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factCQRPWL3URVTJ : T0Space TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factSLZTVABXNOOH (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact2GYZ4W6WD62V : T0Space (spGSIOYSJMKU45) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact653MRF5ZY6ZJ factCQRPWL3URVTJ (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factHAJ5J22ODDZ3 : ¬(TopologyByExample.RigidSpace (sp4GXKLFEFK2N7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact7L77DS4VZZ4U : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4GXKLFEFK2N7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factTWY3SKUGJO6M : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4GXKLFEFK2N7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factU7RXO45NOL4G : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4GXKLFEFK2N7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factHOB6PSOAGJSZ : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4GXKLFEFK2N7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact6IMVNUS577Y6 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4GXKLFEFK2N7)) :=
  propLogicJTINVRQPEKBV _ _ _ factIHMRIXGJ7LMV («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factMKSE7YRNURK4 : TotallyDisconnectedSpace TopologyByExample.PostOfficeMetric :=
  propLogicVXPYTCAQVOBL _ _ _ factSLZTVABXNOOH factMMOD6LLWKEMD (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVOUPCFAS55WX : Nontrivial (CofiniteTopology ℕ) := by
  have h460 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h460
  have h459 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h460
    exact (inferInstance))
  exact h459
private theorem factDHQUPKBMNQHE : ¬(TopologyByExample.HomogeneousSpace (sp4GXKLFEFK2N7)) :=
  have _h461 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h462 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST factMKSE7YRNURK4 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factFIWQPAQECEF5 : ¬(TopologyByExample.BihomogeneousSpace (sp4GXKLFEFK2N7)) :=
  propLogicHSOW4744KAQM _ _ factDHQUPKBMNQHE (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4GXKLFEFK2N7)))
private theorem factTURRW6RZ6FBF : ¬(T2Space (sp4GXKLFEFK2N7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h471 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h471
  have h470 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h471
    exact (inferInstance))
  exact h470
private theorem factGNENVNNCBCF2 : ¬(PreirreducibleSpace (sp4GXKLFEFK2N7)) :=
  have _h472 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h473 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factAO2FMERR7E66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4GXKLFEFK2N7)) :=
  propLogicMOXRQAPASZVF _ _ _ factTURRW6RZ6FBF factGNENVNNCBCF2 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (sp4GXKLFEFK2N7)) (h2 := h2))
private theorem factSUEVOWB3UI6N : ¬(PreconnectedSpace (sp4GXKLFEFK2N7)) :=
  have _h478 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h479 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factOVCXGFWR77CQ : ¬(DiscreteTopology (sp4GXKLFEFK2N7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact5DVT5A4OYD2X : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4GXKLFEFK2N7)) :=
  propLogicLWJE4IVQAAPA _ _ _ factSUEVOWB3UI6N factOVCXGFWR77CQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4GXKLFEFK2N7)) (h2 := h2))
private theorem factK7MU4B5ESYVY : TopologyByExample.FinitelyManyOrbitsSpace (sp4GXKLFEFK2N7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT factUH4PITQVVJ5R (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factZILPMW7QGH3V : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric) :=
  propLogic5WFBFOOQH3TN _ _ factMMYLEHDFIXJD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factAVLS2RAZSGJR : ¬(TopologyByExample.OpenOrbitsSpace (sp4GXKLFEFK2N7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZILPMW7QGH3V («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factHYBYHRXUPGMQ : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric :=
  propLogic2ONNXVYZFURY _ _ factMMYLEHDFIXJD (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factH6MGPNJ5JYK3 : TopologyByExample.HomeomorphismFixedPointProperty (sp4GXKLFEFK2N7) :=
  have _h493 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h494 : Nonempty TopologyByExample.PostOfficeMetric := conditionVKL4Z2UN2EHR
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST factMKSE7YRNURK4 factHYBYHRXUPGMQ («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factUCR5X4W6SCBX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factZILPMW7QGH3V (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact3DHWP2UMNFXE : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4GXKLFEFK2N7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factUCR5X4W6SCBX («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factLSNJF4TITCUR : ¬(TopologicalSpace.SeparableSpace (sp4GXKLFEFK2N7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factJRIKO65U4IPW («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact7QD5BDRXK4PY : TopologyByExample.CountableDenseHomogeneousSpace (sp4GXKLFEFK2N7) :=
  propLogicCMPIRBUYC3IY _ _ factLSNJF4TITCUR (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4GXKLFEFK2N7)) (h1 := h1))
private theorem factI3B7SNSJWBEM : ¬(CompletelyRegularSpace (sp4GXKLFEFK2N7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factBRIO4ZDI2JPM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4GXKLFEFK2N7)) :=
  propLogicHSOW4744KAQM _ _ factI3B7SNSJWBEM (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4GXKLFEFK2N7)))
private theorem factUCQVYDOVGI5U : T1Space (sp4GXKLFEFK2N7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 factMMOD6LLWKEMD («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factAJKQ5XLCT2OH : ¬(CompactSpace TopologyByExample.PostOfficeMetric) :=
  propLogicHSOW4744KAQM _ _ factTIC7RR66MRFQ (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact3AT7CBNLZSMY : ¬(CompactSpace (sp4GXKLFEFK2N7)) :=
  propLogicFV2LFWBCLOWO _ _ _ factAJKQ5XLCT2OH («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact2S57KN3A6XSX : ¬(TopologicalSpace.MetrizableSpace (sp4GXKLFEFK2N7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factPNDRVEQDELHY : ¬(Finite (sp4GXKLFEFK2N7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem factSDFTM7WOU6EN : T0Space (sp4GXKLFEFK2N7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS factCQRPWL3URVTJ («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact5PZV227J7QLY : ¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factSLZTVABXNOOH factMMOD6LLWKEMD factMUKSZYU4BUEY (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factJDDIAZKGVPH5 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic4UB2S7LKD7V7 _ _ _ factUH4PITQVVJ5R factKCXGINAJCJAS (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factUCX6EVWKDGZF : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factJDDIAZKGVPH5 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact26W7B3J3AYAJ : ¬(Finite TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factAJKQ5XLCT2OH (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factP2UY3EGUKU32 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogicDYFBLI66A5FD _ _ _ _ factSLZTVABXNOOH factMMOD6LLWKEMD fact26W7B3J3AYAJ (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factCMTC5523USLD : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ fact43QUH7IZ3GTP factSLZTVABXNOOH fact26W7B3J3AYAJ (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factV5R6FURSW5RK : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSLZTVABXNOOH factMUKSZYU4BUEY (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact6AHCYGOTNW56 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogicHSOW4744KAQM _ _ factV5R6FURSW5RK (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factHWCIAZ6QIKBP : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ fact6AHCYGOTNW56 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact3VTG2MFYTE5L : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factV5R6FURSW5RK (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact5YJDQHKLJHTD : ¬(Subsingleton TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factMUKSZYU4BUEY (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factBVBSEWHSIL46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric) :=
  propLogicPO62FX7M2V75 _ _ _ factHYBYHRXUPGMQ fact5YJDQHKLJHTD (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact3YJRMRXIYU3O : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
private theorem factVNXBJ4PUKR3F : ¬(IndiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogicBTI3WTX5LYSO _ _ factAJKQ5XLCT2OH (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem factVI33GOBBE75C : ¬(PreconnectedSpace TopologyByExample.PostOfficeMetric) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3YJRMRXIYU3O factVNXBJ4PUKR3F (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact6B42D25S77T6 : ¬(TopologyByExample.RigidSpace (spV37ONDVHMOOJ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factPZO6OBITIBMD («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact5RLJJC2VYLWR : ¬(TopologyByExample.FiniteHomeomorphismGroup (spV37ONDVHMOOJ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact7M7AF3B7PXR4 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPEY6F4GDET4B : ¬(TopologyByExample.CountableHomeomorphismGroup (spV37ONDVHMOOJ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factF7VSCRFPUFIZ («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factUDFPFHHNET56 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spV37ONDVHMOOJ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact74NJ5NH3FEGV («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factOEKCA2NPU6P7 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spV37ONDVHMOOJ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact3HRQSEWRCWA4 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYD467XQHQ3N7 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h560 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h560
private theorem fact5TG45BGMHWWW : TopologyByExample.CompactOpenHomeoGroup (spV37ONDVHMOOJ) :=
  have _h559 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h561 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factYG3RYW3GQG45 Shared01.factRVO4HR4FUZVT Shared01.factPVAOYRUDNQY7 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factLXPDOBBRQLAI : ¬(TopologyByExample.HomogeneousSpace (spV37ONDVHMOOJ)) :=
  have _h564 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h565 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factYG3RYW3GQG45 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factEU5FAHNHFHQO : ¬(TopologyByExample.BihomogeneousSpace (spV37ONDVHMOOJ)) :=
  propLogicHSOW4744KAQM _ _ factLXPDOBBRQLAI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spV37ONDVHMOOJ)))
private theorem fact6CGTOJYQ6GSF : ¬(T2Space (spV37ONDVHMOOJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factJFEIKSQ3CXBZ : ¬(PreirreducibleSpace (spV37ONDVHMOOJ)) :=
  have _h573 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h574 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPHFAKKPEY2KM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spV37ONDVHMOOJ)) :=
  propLogicMOXRQAPASZVF _ _ _ fact6CGTOJYQ6GSF factJFEIKSQ3CXBZ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spV37ONDVHMOOJ)) (h2 := h2))
private theorem factEWZXGDX7MYVP : ¬(PreconnectedSpace (spV37ONDVHMOOJ)) :=
  have _h579 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h580 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factCYFMG2WJOKMD : ¬(DiscreteTopology (spV37ONDVHMOOJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSJ6HWXWMFZT3 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact22JPCHD5DERZ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spV37ONDVHMOOJ)) :=
  propLogicLWJE4IVQAAPA _ _ _ factEWZXGDX7MYVP factCYFMG2WJOKMD (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spV37ONDVHMOOJ)) (h2 := h2))
private theorem factUPXCO2NANVQ6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spV37ONDVHMOOJ)) :=
  have _h586 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h587 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factYG3RYW3GQG45 Shared01.factUFQE6Z36GTVG («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factK53L3NOV4RGX : ¬(TopologyByExample.OpenOrbitsSpace (spV37ONDVHMOOJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factABA426W5TNHQ («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factXVDKZ5ZXWB76 : TopologyByExample.HomeomorphismFixedPointProperty (spV37ONDVHMOOJ) :=
  have _h592 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h593 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factYG3RYW3GQG45 Shared01.fact3Z6IFDCTLF6U («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factE4MJCCSUN63U : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spV37ONDVHMOOJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5MWAX7IOSQHU («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact2WLNX3EH3A3G : ¬(TopologicalSpace.SeparableSpace (spV37ONDVHMOOJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQCXVDIWNNY3G («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factTFUAB7ZLNKFJ : TopologyByExample.CountableDenseHomogeneousSpace (spV37ONDVHMOOJ) :=
  propLogicCMPIRBUYC3IY _ _ fact2WLNX3EH3A3G (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spV37ONDVHMOOJ)) (h1 := h1))
private theorem factTSMMWU7SERXF : ¬(CompletelyRegularSpace (spV37ONDVHMOOJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factZERQVDRP4ZPH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spV37ONDVHMOOJ)) :=
  propLogicHSOW4744KAQM _ _ factTSMMWU7SERXF (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spV37ONDVHMOOJ)))
private theorem fact3YJTUT6BF4V4 : T1Space (spV37ONDVHMOOJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.fact4QRXM5GZXIKM («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factKBZT74F3VHXZ : CompactSpace (spV37ONDVHMOOJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVBONXKV6KFI6 Shared01.factNDQ53TSBUXHU («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factLGZJGFPFSV5N : ¬(TopologicalSpace.MetrizableSpace (spV37ONDVHMOOJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGW3PWAKDWMXW («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact5WMUAW32YJ6M : ¬(Finite (spV37ONDVHMOOJ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPO3CHGZ4KQ2Y («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factLSDSVVYBNOE4 : T0Space (spV37ONDVHMOOJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.fact7CFGPFQGNJCG («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factKRUAR4E5D6Z3 : ¬(TopologyByExample.RigidSpace (spLYJTFOGDBXBH)) :=
  propLogicNACS6WE5I6RT _ _ _ factKRQ4HBG2PRVP («conditional_rule.sum-not-rigid-clauses» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factOEVOP7WHVKOC : ¬(TopologyByExample.FiniteHomeomorphismGroup (spLYJTFOGDBXBH)) :=
  propLogicNACS6WE5I6RT _ _ _ factCIKWFC6WYNTR («conditional_rule.sum-finite-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factHW75W3UXPBST : ¬(TopologyByExample.CountableHomeomorphismGroup (spLYJTFOGDBXBH)) :=
  propLogicNACS6WE5I6RT _ _ _ fact4W3BNRFUIDK5 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDXEKYBPLTZIN : ¬(TopologyByExample.AbelianHomeomorphismGroup (spLYJTFOGDBXBH)) :=
  propLogicNACS6WE5I6RT _ _ _ factLDDG2JYIYKAR («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factEE5ZWCCVPQZD : ¬(TopologyByExample.TorsionHomeomorphismGroup (spLYJTFOGDBXBH)) :=
  propLogicNACS6WE5I6RT _ _ _ factLOX6MCWMYVFR («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact5MFRNPFVCK63 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBLYAKANVLBQS : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h630 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h630
  have h631 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h630
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h631
  have h629 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h630
    let h_infinite := h631
    exact (inferInstance))
  exact h629
private theorem factZDSNTJWBHA5T : TopologyByExample.CompactOpenHomeoGroup (spLYJTFOGDBXBH) :=
  have _h628 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  have _h632 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact2THHJDDUCC6Q factF7ZWTKLRO7VY Shared01.factSJLJEIMQ2AVQ fact5MFRNPFVCK63 («conditional_rule.sum-nd-compact-open» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factSOG7BMYIJ3UQ : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h636 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h637 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact2LMINLMIZOXM : ¬(TopologyByExample.HomogeneousSpace (spLYJTFOGDBXBH)) :=
  have _h639 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  have _h640 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicYKPW44Q5KJOU _ _ _ _ _ factSOG7BMYIJ3UQ Shared01.factXC5ZBSVKEHAS («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factBPVMZHGC3CB5 : ¬(TopologyByExample.BihomogeneousSpace (spLYJTFOGDBXBH)) :=
  propLogicHSOW4744KAQM _ _ fact2LMINLMIZOXM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLYJTFOGDBXBH)))
private theorem factFHAOKFTNTVE4 : ¬(PreconnectedSpace (spLYJTFOGDBXBH)) :=
  have _h646 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  have _h647 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factHDVKYSEA5B4V : ¬(TotallySeparatedSpace (spLYJTFOGDBXBH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factR4LJZUCV6ZKY («conditional_rule.sum-totally-separated» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDLXM3QL5FKD5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spLYJTFOGDBXBH)) :=
  propLogicYFONIEFLNX4A _ _ _ factFHAOKFTNTVE4 factHDVKYSEA5B4V (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spLYJTFOGDBXBH)) (h2 := h2))
private theorem factAXLUAHONXXFT : ¬(DiscreteTopology (spLYJTFOGDBXBH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factVHBR5MCFZ5AJ («conditional_rule.sum-discrete» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZ4APDXG2N7AD : ¬(TopologyByExample.UniquelyHomogeneousSpace (spLYJTFOGDBXBH)) :=
  propLogicLWJE4IVQAAPA _ _ _ factFHAOKFTNTVE4 factAXLUAHONXXFT (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spLYJTFOGDBXBH)) (h2 := h2))
private theorem factR3L75QXG3GMC : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h661 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factOXSKYCW27TVM : TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factR3L75QXG3GMC (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact3WVUMIISBNIB : TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factOXSKYCW27TVM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact5LD7LKUB3MHQ : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact3WVUMIISBNIB (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact4KL6ERGTELB4 : TopologyByExample.FinitelyManyOrbitsSpace (spLYJTFOGDBXBH) :=
  propLogicNA4FZDH3CX7X _ _ _ factZ5YGNU5PGL6X fact5LD7LKUB3MHQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact4YMNN6P6DEOP : ¬(TopologyByExample.OpenOrbitsSpace (spLYJTFOGDBXBH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factE6T65M22NDRQ («conditional_rule.sum-open-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factMRVWKX7R2EUY : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spLYJTFOGDBXBH)) :=
  propLogic6XSIBGJM5SVG _ _ _ factK6OV4BCKQJHV Shared01.fact5RLT5SHYEUUC («conditional_rule.sum-hfpp-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factE735LIYIDPJQ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spLYJTFOGDBXBH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTUXUVAZD7S7E («conditional_rule.sum-strongly-locally-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factR55VUDJJPE7O : ¬(TopologicalSpace.SeparableSpace (spLYJTFOGDBXBH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factFFSE3OL7IDGY : TopologyByExample.CountableDenseHomogeneousSpace (spLYJTFOGDBXBH) :=
  propLogicCMPIRBUYC3IY _ _ factR55VUDJJPE7O (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spLYJTFOGDBXBH)) (h1 := h1))
private theorem factIP75VUJY7PFR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLYJTFOGDBXBH)) :=
  propLogicHSOW4744KAQM _ _ factBPVMZHGC3CB5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLYJTFOGDBXBH)))
private theorem fact5V3C2NFMRRK2 : T1Space (spLYJTFOGDBXBH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKLGINKHKFCX2 Shared01.factVHQ3Z4DNMRF2 («conditional_rule.sum-t1» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factYH6KJY6S2IX3 : T2Space (spLYJTFOGDBXBH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMMY3VN6GXYDO Shared01.fact3RSABESDTSZO («conditional_rule.sum-t2» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact5AJZG5RRAASV : ¬(CompactSpace (spLYJTFOGDBXBH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact6R46EGSUCGKH : TopologicalSpace.MetrizableSpace (spLYJTFOGDBXBH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHAR2MI22O2XY Shared01.factPGHOQJTX7H3C («conditional_rule.sum-metrizable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factBGOVAVHBUXRG : ¬(Finite (spLYJTFOGDBXBH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factP533VYPSJPCE («conditional_rule.sum-finite» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDLAQMBIA2JMG : T0Space (spLYJTFOGDBXBH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factR4YAZVKCM2SQ Shared01.factHG6SFC4PNP6K («conditional_rule.sum-t0» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factIZBUKDWOFPJI : ¬(TopologyByExample.RigidSpace (spTWXXI6XYGCIC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factPYPQSYB6RJKW : ¬(TopologyByExample.FiniteHomeomorphismGroup (spTWXXI6XYGCIC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factDTFWS3TRZLYL : ¬(TopologyByExample.CountableHomeomorphismGroup (spTWXXI6XYGCIC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factHY6XI25P7RIV : ¬(TopologyByExample.AbelianHomeomorphismGroup (spTWXXI6XYGCIC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact4FOKJFQQRZX7 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spTWXXI6XYGCIC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact6CFNNTPLIH3T : TopologyByExample.CompactOpenHomeoGroup (spTWXXI6XYGCIC) :=
  have _h702 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h703 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factUVHLNSEAZAAW Shared01.factRVO4HR4FUZVT Shared01.fact7CFA3XEKTBXX («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factT2A4TPTUJTLC : ¬(TopologyByExample.HomogeneousSpace (spTWXXI6XYGCIC)) :=
  have _h706 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h707 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factUVHLNSEAZAAW («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factQIP6R7D266LY : ¬(TopologyByExample.BihomogeneousSpace (spTWXXI6XYGCIC)) :=
  propLogicHSOW4744KAQM _ _ factT2A4TPTUJTLC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTWXXI6XYGCIC)))
private theorem factMHE2WWSFDFJ2 : ¬(T2Space (spTWXXI6XYGCIC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factRWSJM4BHNMML : ¬(PreirreducibleSpace (spTWXXI6XYGCIC)) :=
  have _h715 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h716 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factDSJ3QKVAITCO : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spTWXXI6XYGCIC)) :=
  propLogicMOXRQAPASZVF _ _ _ factMHE2WWSFDFJ2 factRWSJM4BHNMML (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spTWXXI6XYGCIC)) (h2 := h2))
private theorem factBSHT5N2IGHAP : ¬(PreconnectedSpace (spTWXXI6XYGCIC)) :=
  have _h721 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h722 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factFIZ4QNBVJX4X : ¬(DiscreteTopology (spTWXXI6XYGCIC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factVTHQ2S2RYPNI : ¬(TopologyByExample.UniquelyHomogeneousSpace (spTWXXI6XYGCIC)) :=
  propLogicLWJE4IVQAAPA _ _ _ factBSHT5N2IGHAP factFIZ4QNBVJX4X (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spTWXXI6XYGCIC)) (h2 := h2))
private theorem factBAV6USLWES4Q : TopologyByExample.FinitelyManyOrbitsSpace (spTWXXI6XYGCIC) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT Shared01.factMBKX3KC6WEL3 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factZOY6YZ2CPWKJ : TopologyByExample.OpenOrbitsSpace (spTWXXI6XYGCIC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSEJJBNTGHRKK factNAWIMDTG2VVS («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factIFVFAGFQXGYZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spTWXXI6XYGCIC)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factRM37QVHJLTIX Shared01.factGFKFR5NLJZ3A («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact7QXGLKJ3ZFET : TopologyByExample.StronglyLocallyHomogeneousSpace (spTWXXI6XYGCIC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBW5AC2VPIGY2 fact6HY7KDKBXEKP («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factPWDIIVIMSXT7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTWXXI6XYGCIC)) :=
  propLogicFKMO4B3AQ6YO _ _ _ _ _ _ _ Shared01.fact4P6RP6FBJUFD Shared01.factQKYQHGSQS6WJ Shared01.factS75TC3KILXIM Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factSGWWZL7IHGXR : ¬(CompletelyRegularSpace (spTWXXI6XYGCIC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact3V2Z4ABSLURM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTWXXI6XYGCIC)) :=
  propLogicHSOW4744KAQM _ _ factSGWWZL7IHGXR (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spTWXXI6XYGCIC)))
private theorem factD5PYWKGGCFGE : T1Space (spTWXXI6XYGCIC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact7J7SXZ3XXLKL : ¬(CompactSpace (spTWXXI6XYGCIC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact2MTZMU7A2MZV : ¬(TopologicalSpace.MetrizableSpace (spTWXXI6XYGCIC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factOCCTT6LMBXLA : ¬(Finite (spTWXXI6XYGCIC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factJUXOABVZS7DN : T0Space (spTWXXI6XYGCIC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem factLW2A5C7O2Q3B : ¬(TopologyByExample.RigidSpace (spEHY3O73DWPSX)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact4XUJ2BOBA4MM : ¬(TopologyByExample.FiniteHomeomorphismGroup (spEHY3O73DWPSX)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZWHH7HIQKEED : ¬(TopologyByExample.CountableHomeomorphismGroup (spEHY3O73DWPSX)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factRHJE4DAZZ55M : ¬(TopologyByExample.AbelianHomeomorphismGroup (spEHY3O73DWPSX)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factUIGBUGRFTL65 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spEHY3O73DWPSX)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factNGQ5FIC2QVTW : TopologyByExample.CompactOpenHomeoGroup (spEHY3O73DWPSX) :=
  have _h762 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h763 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factXC5ZBSVKEHAS Shared01.factRVO4HR4FUZVT Shared01.factSJLJEIMQ2AVQ («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDYF4EGNGPR6A : ¬(TopologyByExample.HomogeneousSpace (spEHY3O73DWPSX)) :=
  have _h766 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h767 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factXC5ZBSVKEHAS («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factREPZUQIKKAXD : ¬(TopologyByExample.BihomogeneousSpace (spEHY3O73DWPSX)) :=
  propLogicHSOW4744KAQM _ _ factDYF4EGNGPR6A (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEHY3O73DWPSX)))
private theorem factR4PYX3TTY6XO : ¬(T2Space (spEHY3O73DWPSX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factXZCAABLWKFCJ : ¬(PreirreducibleSpace (spEHY3O73DWPSX)) :=
  have _h775 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h776 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factTW4WA4MYZVBA : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spEHY3O73DWPSX)) :=
  propLogicMOXRQAPASZVF _ _ _ factR4PYX3TTY6XO factXZCAABLWKFCJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spEHY3O73DWPSX)) (h2 := h2))
private theorem factXNWW6FMNVANN : ¬(PreconnectedSpace (spEHY3O73DWPSX)) :=
  have _h781 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h782 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact6JVHQCGJTOVL : ¬(DiscreteTopology (spEHY3O73DWPSX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factFZQQ4R6AO3TK : ¬(TopologyByExample.UniquelyHomogeneousSpace (spEHY3O73DWPSX)) :=
  propLogicLWJE4IVQAAPA _ _ _ factXNWW6FMNVANN fact6JVHQCGJTOVL (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spEHY3O73DWPSX)) (h2 := h2))
private theorem factH4GAJP2LI6EP : TopologyByExample.FinitelyManyOrbitsSpace (spEHY3O73DWPSX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT fact5LD7LKUB3MHQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factQ257ODJTRKLD : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factO76NN7LGIBXP : TopologyByExample.OpenOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factQ257ODJTRKLD (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact6D6ELI3IEKHF : TopologyByExample.OpenOrbitsSpace (spEHY3O73DWPSX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSEJJBNTGHRKK factO76NN7LGIBXP («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factW6JLQUJVIMLU : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spEHY3O73DWPSX)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factRM37QVHJLTIX Shared01.fact5RLT5SHYEUUC («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factTOL4KHM44HRJ : TopologyByExample.StronglyLocallyHomogeneousSpace (spEHY3O73DWPSX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBW5AC2VPIGY2 factQ257ODJTRKLD («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factX27K76VVAEDS : ¬(TopologicalSpace.SeparableSpace (spEHY3O73DWPSX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZZW6HAIBTEUZ : TopologyByExample.CountableDenseHomogeneousSpace (spEHY3O73DWPSX) :=
  propLogicCMPIRBUYC3IY _ _ factX27K76VVAEDS (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spEHY3O73DWPSX)) (h1 := h1))
private theorem factHTDJRNKYW7BJ : ¬(CompletelyRegularSpace (spEHY3O73DWPSX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factWJXGGMNITFRJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEHY3O73DWPSX)) :=
  propLogicHSOW4744KAQM _ _ factHTDJRNKYW7BJ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spEHY3O73DWPSX)))
private theorem factUPESYTW2W7IW : T1Space (spEHY3O73DWPSX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.factVHQ3Z4DNMRF2 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factA2EA3F7MFLEH : ¬(CompactSpace (spEHY3O73DWPSX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factE4JFGHSKXRJZ : ¬(TopologicalSpace.MetrizableSpace (spEHY3O73DWPSX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact4Q2XM7X3PFN4 : ¬(Finite (spEHY3O73DWPSX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factGDHMFNAY5ZGA : T0Space (spEHY3O73DWPSX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.factHG6SFC4PNP6K («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factLAX3BZ24ZNYA : TopologyByExample.RigidSpace (spQZDATVPHZQN5) := TopologyByExample.closedRayOmegaOne_rigidSpace
private theorem fact4G6LBYBVN3XY : TopologyByExample.FiniteHomeomorphismGroup (spQZDATVPHZQN5) :=
  propLogicOVQ5B3QYRHE2 _ _ factLAX3BZ24ZNYA (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (spQZDATVPHZQN5)))
private theorem factMFNLGGLYQCKM : TopologyByExample.CountableHomeomorphismGroup (spQZDATVPHZQN5) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4G6LBYBVN3XY (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spQZDATVPHZQN5)))
private theorem fact4NSQ6B5BXZKU : TopologyByExample.AbelianHomeomorphismGroup (spQZDATVPHZQN5) :=
  propLogicOVQ5B3QYRHE2 _ _ factLAX3BZ24ZNYA (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (spQZDATVPHZQN5)))
private theorem factIIHXMKZDNZH5 : TopologyByExample.TorsionHomeomorphismGroup (spQZDATVPHZQN5) :=
  propLogic2ONNXVYZFURY _ _ fact4G6LBYBVN3XY (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spQZDATVPHZQN5)))
private theorem factHTL3B5XWCJXF : TopologyByExample.CompactOpenHomeoGroup (spQZDATVPHZQN5) :=
  propLogicOVQ5B3QYRHE2 _ _ factLAX3BZ24ZNYA (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (spQZDATVPHZQN5)))
private theorem fact7B627SWUKM4W : CompactSpace (spQZDATVPHZQN5) :=
  have h830 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h830
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
private theorem factFJ5BOVTOV5LY : T0Space (spQZDATVPHZQN5) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGFZCFARUSZEJ : Nonempty (spQZDATVPHZQN5) := by
  have h833 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h834 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h833
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h834
  have h832 : Nonempty (spQZDATVPHZQN5) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h833
    let h_nonempty := h834
    exact (inferInstance))
  exact h832
private theorem factQOWFFPRJLLMP : TopologyByExample.HasClosedPoint (spQZDATVPHZQN5) :=
  have _h835 : Nonempty (spQZDATVPHZQN5) := conditionGFZCFARUSZEJ
  propLogicB6XQEAJICZUX _ _ _ fact7B627SWUKM4W factFJ5BOVTOV5LY (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (spQZDATVPHZQN5)))
private theorem factB4XWXWW4KVOV : ¬(TopologyByExample.DSpace (spQZDATVPHZQN5)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
private theorem fact2RVA4GC5M6QG : ¬(T1Space (spQZDATVPHZQN5)) :=
  propLogicBTI3WTX5LYSO _ _ factB4XWXWW4KVOV (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (spQZDATVPHZQN5)))
private theorem factCUZLF55EBAEZ : ¬(TopologyByExample.HomogeneousSpace (spQZDATVPHZQN5)) :=
  propLogicYBXLQPAK6EFF _ _ _ factQOWFFPRJLLMP fact2RVA4GC5M6QG (fun _ _ ↦ «conditional_rule.homogeneous-has-closed-point-implies-t1» (X := (spQZDATVPHZQN5)))
private theorem factAMXGXZHMCRG7 : ¬(TopologyByExample.BihomogeneousSpace (spQZDATVPHZQN5)) :=
  propLogicNXLAYIACK4BU _ _ _ factFJ5BOVTOV5LY fact2RVA4GC5M6QG (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spQZDATVPHZQN5)))
private theorem factAUP5ZH4YD2WK : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spQZDATVPHZQN5)) :=
  propLogicWXQKIVGF57I7 _ _ _ fact2RVA4GC5M6QG factQOWFFPRJLLMP (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (spQZDATVPHZQN5)) (h2 := h2))
private theorem factH7X334P7NR6E : ¬(TopologyByExample.UniquelyHomogeneousSpace (spQZDATVPHZQN5)) :=
  propLogicBTI3WTX5LYSO _ _ factCUZLF55EBAEZ (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spQZDATVPHZQN5)))
private theorem factGMPPYVUBMK4I : ¬(TopologyByExample.ScottTopologySpace (spQZDATVPHZQN5)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
private theorem fact45S6WUOGXS6J : ¬(Finite (spQZDATVPHZQN5)) :=
  propLogicHSOW4744KAQM _ _ factGMPPYVUBMK4I (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (spQZDATVPHZQN5)))
private theorem factORXTCNO6VK7P : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spQZDATVPHZQN5)) :=
  propLogicHXGCY2TARWSJ _ _ _ fact4G6LBYBVN3XY fact45S6WUOGXS6J (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (spQZDATVPHZQN5)))
private theorem fact376HTXWAC65F : ¬(TopologyByExample.OpenOrbitsSpace (spQZDATVPHZQN5)) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ fact7B627SWUKM4W factFJ5BOVTOV5LY fact2RVA4GC5M6QG (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (spQZDATVPHZQN5)))
private theorem factARF43N3Z6O7R : ¬(TopologyByExample.ArcConnectedSpace (spQZDATVPHZQN5)) := TopologyByExample.OrdinalRayArcs.closedRay.1
private theorem factQJRAPPPFCRQP : ¬(Subsingleton (spQZDATVPHZQN5)) :=
  propLogicBTI3WTX5LYSO _ _ factARF43N3Z6O7R (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (spQZDATVPHZQN5)))
private theorem fact53A5U6J2FPCS : TopologyByExample.HomeomorphismFixedPointProperty (spQZDATVPHZQN5) :=
  propLogicZAO4KPUPURWI _ _ _ factLAX3BZ24ZNYA factQJRAPPPFCRQP (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (spQZDATVPHZQN5)) (h2 := h2))
private theorem fact5UCG5IIDRHUM : ¬(TopologyByExample.LocallyArcConnectedSpace (spQZDATVPHZQN5)) := TopologyByExample.OrdinalRayArcs.closedRay.2
private theorem factLZDEFB2LUPBP : ¬(DiscreteTopology (spQZDATVPHZQN5)) :=
  propLogicHSOW4744KAQM _ _ fact5UCG5IIDRHUM (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (spQZDATVPHZQN5)))
private theorem factQBUEZGUDU425 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spQZDATVPHZQN5)) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ fact4NSQ6B5BXZKU factFJ5BOVTOV5LY factLZDEFB2LUPBP (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (spQZDATVPHZQN5)))
private theorem factF763DLOGBV6J : ¬(TopologicalSpace.SeparableSpace (spQZDATVPHZQN5)) :=
  have h862 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h862
  have h863 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h862
    let h_countable_bounded := h863
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
private theorem fact33MC2YXSFYMS : TopologyByExample.CountableDenseHomogeneousSpace (spQZDATVPHZQN5) :=
  propLogicCMPIRBUYC3IY _ _ factF763DLOGBV6J (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spQZDATVPHZQN5)) (h1 := h1))
private theorem factXKDB7GT5325K : ¬(T2Space (spQZDATVPHZQN5)) :=
  propLogicBTI3WTX5LYSO _ _ fact2RVA4GC5M6QG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (spQZDATVPHZQN5)))
private theorem fact2WZFIPCPFGVH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQZDATVPHZQN5)) :=
  propLogicNXLAYIACK4BU _ _ _ factFJ5BOVTOV5LY factXKDB7GT5325K (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spQZDATVPHZQN5)))
private theorem fact5IZBDQ5MPTII : TopologyByExample.HereditarilyConnectedSpace (spQZDATVPHZQN5) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
private theorem factNYTJLDBO6CM3 : TopologyByExample.UltraconnectedSpace (spQZDATVPHZQN5) :=
  propLogic2ONNXVYZFURY _ _ fact5IZBDQ5MPTII (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (spQZDATVPHZQN5)))
private theorem factBCIWIBANWISA : TopologyByExample.PathPreconnectedSpace (spQZDATVPHZQN5) :=
  propLogicOVQ5B3QYRHE2 _ _ factNYTJLDBO6CM3 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (spQZDATVPHZQN5)))
private theorem fact35G5YYOMQKP6 : PreconnectedSpace (spQZDATVPHZQN5) :=
  propLogicOVQ5B3QYRHE2 _ _ factBCIWIBANWISA (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spQZDATVPHZQN5)))
private theorem factQ3K3DE3TD7EN : ¬(TopologicalSpace.MetrizableSpace (spQZDATVPHZQN5)) :=
  propLogicHSOW4744KAQM _ _ factXKDB7GT5325K (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spQZDATVPHZQN5)))
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact7ZVMVUU6DC32, factHK6P3LR4Y6XC, factQOBLKXLE6CEB, factQ6WGIOH3FKHY, factFMUYZCY3BDPC, factS7I6KTUF3TS6, factXNN2NV46ABJT, factPQZHXPFB3DJ6, fact36TP62FJLBX4, factEEIOEA6ZQJLI, fact4KPKW4LFS7AE, factU53Z4MYIBYGA, factM3ZUUKHRBWPY, factHQIHYWTQ4MZG, factSVRODOVS5IHS, fact3CHWKTQOQM52, factTT2QCP6P6K4W, factKTFYUKEYZZXB, factC4IZG63TYEOU, factKIDIWWXYUCN4, factCFQJPNXLFK6X, factNEV5IVLJX47J, factGR2426E26RJ7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact7ZVMVUU6DC32) (dec_false factHK6P3LR4Y6XC) (dec_false factQOBLKXLE6CEB) (dec_false factQ6WGIOH3FKHY) (dec_false factFMUYZCY3BDPC) (dec_true factS7I6KTUF3TS6) (dec_false factXNN2NV46ABJT) (dec_false factPQZHXPFB3DJ6) (dec_false fact36TP62FJLBX4) (dec_false factEEIOEA6ZQJLI) (dec_true fact4KPKW4LFS7AE) (dec_false factU53Z4MYIBYGA) (dec_true factM3ZUUKHRBWPY) (dec_false factHQIHYWTQ4MZG) (dec_false factSVRODOVS5IHS) (dec_false fact3CHWKTQOQM52) (dec_false factTT2QCP6P6K4W) (dec_false factKTFYUKEYZZXB) (dec_false factC4IZG63TYEOU) (dec_true factKIDIWWXYUCN4) (dec_false factCFQJPNXLFK6X) (dec_false factNEV5IVLJX47J) (dec_false factGR2426E26RJ7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, factWVACZWT7JJYD, realises11⟩
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨factR3IDZRXQUCV5, factH5GD6HYLLC5D, factPRBYCIUTUXSJ, factUP7PI5QZ5PRL, factSLNHPT6PXNEY, factVMOUJT2B2EPD, factAMP52YROIRVI, factRNNF3WRL736J, fact76T6A3WZIB4D, factLDZL5B4YE2SR, factRSRBI2NYRNCA, factXCEYWIV2M2QH, factJVSWAF7YZD4T, factGBPPMPPF2GEH, factDEW7IBQ3TMLS, factGRMLHB45GQ3O, factMPCZAU43AHI5, fact24ATURATLAUT, factQBZGSOW2EXU5, factS3EIJEL6TKU5, factR7WP3S7S2IMR, factJMKBEVJNSE7N, fact3FTROS5WXGB5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false factR3IDZRXQUCV5) (dec_false factH5GD6HYLLC5D) (dec_false factPRBYCIUTUXSJ) (dec_false factUP7PI5QZ5PRL) (dec_false factSLNHPT6PXNEY) (dec_true factVMOUJT2B2EPD) (dec_false factAMP52YROIRVI) (dec_false factRNNF3WRL736J) (dec_false fact76T6A3WZIB4D) (dec_false factLDZL5B4YE2SR) (dec_true factRSRBI2NYRNCA) (dec_true factXCEYWIV2M2QH) (dec_false factJVSWAF7YZD4T) (dec_true factGBPPMPPF2GEH) (dec_true factDEW7IBQ3TMLS) (dec_false factGRMLHB45GQ3O) (dec_true factMPCZAU43AHI5) (dec_true fact24ATURATLAUT) (dec_false factQBZGSOW2EXU5) (dec_false factS3EIJEL6TKU5) (dec_true factR7WP3S7S2IMR) (dec_false factJMKBEVJNSE7N) (dec_false fact3FTROS5WXGB5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, factABAMHEDR4AMC, realises17⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨factKRQ4HBG2PRVP, factCIKWFC6WYNTR, fact4W3BNRFUIDK5, factLDDG2JYIYKAR, factLOX6MCWMYVFR, factF7ZWTKLRO7VY, factDLRY25YRGWL5, factZRUOTPVXFVGF, factO5P5E7ROB6Y3, factGXXFGHL34JS2, factZ5YGNU5PGL6X, factE6T65M22NDRQ, factK6OV4BCKQJHV, factTUXUVAZD7S7E, fact3HJN4DT7BPR7, factZT3V626TFATM, factKLGINKHKFCX2, factMMY3VN6GXYDO, factFAFCU67425EM, factPBVHPKIU4UIR, factHAR2MI22O2XY, factVHBR5MCFZ5AJ, factP533VYPSJPCE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false factKRQ4HBG2PRVP) (dec_false factCIKWFC6WYNTR) (dec_false fact4W3BNRFUIDK5) (dec_false factLDDG2JYIYKAR) (dec_false factLOX6MCWMYVFR) (dec_true factF7ZWTKLRO7VY) (dec_false factDLRY25YRGWL5) (dec_false factZRUOTPVXFVGF) (dec_false factO5P5E7ROB6Y3) (dec_false factGXXFGHL34JS2) (dec_true factZ5YGNU5PGL6X) (dec_false factE6T65M22NDRQ) (dec_false factK6OV4BCKQJHV) (dec_false factTUXUVAZD7S7E) (dec_false fact3HJN4DT7BPR7) (dec_false factZT3V626TFATM) (dec_true factKLGINKHKFCX2) (dec_true factMMY3VN6GXYDO) (dec_true factFAFCU67425EM) (dec_true factPBVHPKIU4UIR) (dec_true factHAR2MI22O2XY) (dec_false factVHBR5MCFZ5AJ) (dec_false factP533VYPSJPCE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, factR4YAZVKCM2SQ, realises57⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨factVMXRRZJMMDBQ, factSBFMRSJ2MF4R, factMOGSPO3ZU4P6, factLK27XPDPVMZB, factWEG4UU5MHM62, fact4N4ZDMNNMPXL, factN4XS6AXUDRYM, factF2AVESQPRX6R, fact7EO4HG3UGCUQ, factWXJLJ4HGS4QN, factF7T2JIRORBON, factCY5OYSSTMK5Q, factJZBI2H3JNIGP, fact2NGH6Q3K3ZDU, factUFIGJ3CYKM2C, factJZY34TOOTPJ3, factX3NYJOVLJ7RP, factY4VFYPOUGC3S, fact5SHT3Y5WQPIP, factYX5LZR3J6YA6, factVXSPGFDHAECE, factOTEOEE6OILMJ, factIH7OL4D5GGAR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false factVMXRRZJMMDBQ) (dec_false factSBFMRSJ2MF4R) (dec_false factMOGSPO3ZU4P6) (dec_false factLK27XPDPVMZB) (dec_false factWEG4UU5MHM62) (dec_true fact4N4ZDMNNMPXL) (dec_false factN4XS6AXUDRYM) (dec_false factF2AVESQPRX6R) (dec_false fact7EO4HG3UGCUQ) (dec_false factWXJLJ4HGS4QN) (dec_true factF7T2JIRORBON) (dec_false factCY5OYSSTMK5Q) (dec_false factJZBI2H3JNIGP) (dec_false fact2NGH6Q3K3ZDU) (dec_false factUFIGJ3CYKM2C) (dec_false factJZY34TOOTPJ3) (dec_true factX3NYJOVLJ7RP) (dec_true factY4VFYPOUGC3S) (dec_true fact5SHT3Y5WQPIP) (dec_false factYX5LZR3J6YA6) (dec_true factVXSPGFDHAECE) (dec_false factOTEOEE6OILMJ) (dec_false factIH7OL4D5GGAR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, factUZ6VYVBDMQ2T, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact7I54GU5AGYZL, factASWC6JPDO5AL, factKBPIVBPOCJES, fact4QSPXRMGBPPO, factYTV2WD5IZEBS, factACYY7AYTYMQP, factY7IT7VJLZSVX, factWKRDYIQRBASZ, factBLC3MTM4LHFY, factETMO4GKGJXS4, factFXJVEJ7LZP4X, factKV37IKNYGZJ6, factSKLAKNRITN7Y, fact6ZOGV3NEDSE3, factUSNKJH3IC2VJ, factGLDMNWQEHSHI, factEHGN3EC6JKQK, factNXTQY6IXF544, factQRCEIM24TYAB, factGLZ3H4LKWYM5, factRHKEP4R7SX57, factYIFHSDNNVNCR, factNHJ4FODGF64J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact7I54GU5AGYZL) (dec_false factASWC6JPDO5AL) (dec_false factKBPIVBPOCJES) (dec_false fact4QSPXRMGBPPO) (dec_false factYTV2WD5IZEBS) (dec_true factACYY7AYTYMQP) (dec_false factY7IT7VJLZSVX) (dec_false factWKRDYIQRBASZ) (dec_false factBLC3MTM4LHFY) (dec_false factETMO4GKGJXS4) (dec_true factFXJVEJ7LZP4X) (dec_false factKV37IKNYGZJ6) (dec_false factSKLAKNRITN7Y) (dec_false fact6ZOGV3NEDSE3) (dec_true factUSNKJH3IC2VJ) (dec_false factGLDMNWQEHSHI) (dec_true factEHGN3EC6JKQK) (dec_true factNXTQY6IXF544) (dec_true factQRCEIM24TYAB) (dec_false factGLZ3H4LKWYM5) (dec_false factRHKEP4R7SX57) (dec_false factYIFHSDNNVNCR) (dec_false factNHJ4FODGF64J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact5VR7532LBBW4, realises71⟩
-- 00000000001000101100100: product(discrete-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (T2Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.PostOfficeMetric)))) := ⟨factLVB2VD2VUIWZ, factJDIRAKUC5S7G, factOTPCFAIPYFES, factCGKGQSCB6UNJ, factVN6HLOSJZNOP, factWPGATYSE46UL, factT5ZYIO4GUPGY, factY7CB2OZOCSTL, factIW6ZVSOXTSRJ, factXMFRQ3PW4R2I, factGHXTD6VUVVX2, factV23UNG56KTAQ, fact7ZEJ2ZK377WD, fact3MH3UB4SLQWQ, factMJLYI27C6QXX, factORJSV5IAOGYE, factYIZAZUZGKDLL, fact45O5AFCN26UE, factL27WPMWTONOM, factVIICZQSQPM53, factCNNXADDPIPGU, factHVWKMA6SPJ5A, factC3RE7AORRHHJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ) × (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  Core.mk_realises 1262592 (dec_false factLVB2VD2VUIWZ) (dec_false factJDIRAKUC5S7G) (dec_false factOTPCFAIPYFES) (dec_false factCGKGQSCB6UNJ) (dec_false factVN6HLOSJZNOP) (dec_false factWPGATYSE46UL) (dec_false factT5ZYIO4GUPGY) (dec_false factY7CB2OZOCSTL) (dec_false factIW6ZVSOXTSRJ) (dec_false factXMFRQ3PW4R2I) (dec_true factGHXTD6VUVVX2) (dec_false factV23UNG56KTAQ) (dec_false fact7ZEJ2ZK377WD) (dec_false fact3MH3UB4SLQWQ) (dec_true factMJLYI27C6QXX) (dec_false factORJSV5IAOGYE) (dec_true factYIZAZUZGKDLL) (dec_true fact45O5AFCN26UE) (dec_false factL27WPMWTONOM) (dec_false factVIICZQSQPM53) (dec_true factCNNXADDPIPGU) (dec_false factHVWKMA6SPJ5A) (dec_false factC3RE7AORRHHJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.PostOfficeMetric)), inferInstance, fact2GYZ4W6WD62V, realises98⟩
-- 00000000001010101000000: sum(cofinite-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) := ⟨factHAJ5J22ODDZ3, fact7L77DS4VZZ4U, factTWY3SKUGJO6M, factU7RXO45NOL4G, factHOB6PSOAGJSZ, fact6IMVNUS577Y6, factDHQUPKBMNQHE, factFIWQPAQECEF5, factAO2FMERR7E66, fact5DVT5A4OYD2X, factK7MU4B5ESYVY, factAVLS2RAZSGJR, factH6MGPNJ5JYK3, fact3DHWP2UMNFXE, fact7QD5BDRXK4PY, factBRIO4ZDI2JPM, factUCQVYDOVGI5U, factTURRW6RZ6FBF, fact3AT7CBNLZSMY, factSUEVOWB3UI6N, fact2S57KN3A6XSX, factOVCXGFWR77CQ, factPNDRVEQDELHY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (87040 : Nat).testBit i.val) :=
  Core.mk_realises 87040 (dec_false factHAJ5J22ODDZ3) (dec_false fact7L77DS4VZZ4U) (dec_false factTWY3SKUGJO6M) (dec_false factU7RXO45NOL4G) (dec_false factHOB6PSOAGJSZ) (dec_false fact6IMVNUS577Y6) (dec_false factDHQUPKBMNQHE) (dec_false factFIWQPAQECEF5) (dec_false factAO2FMERR7E66) (dec_false fact5DVT5A4OYD2X) (dec_true factK7MU4B5ESYVY) (dec_false factAVLS2RAZSGJR) (dec_true factH6MGPNJ5JYK3) (dec_false fact3DHWP2UMNFXE) (dec_true fact7QD5BDRXK4PY) (dec_false factBRIO4ZDI2JPM) (dec_true factUCQVYDOVGI5U) (dec_false factTURRW6RZ6FBF) (dec_false fact3AT7CBNLZSMY) (dec_false factSUEVOWB3UI6N) (dec_false fact2S57KN3A6XSX) (dec_false factOVCXGFWR77CQ) (dec_false factPNDRVEQDELHY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)), inferInstance, factSDFTM7WOU6EN, realises104⟩
-- 00000000001010101100100: post-office-metric
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric)) ∧ (T1Space TopologyByExample.PostOfficeMetric) ∧ (T2Space TopologyByExample.PostOfficeMetric) ∧ (¬(CompactSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(PreconnectedSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric) ∧ (¬(DiscreteTopology TopologyByExample.PostOfficeMetric)) ∧ (¬(Finite TopologyByExample.PostOfficeMetric)) := ⟨fact5PZV227J7QLY, factUCX6EVWKDGZF, factJDDIAZKGVPH5, factP2UY3EGUKU32, factCMTC5523USLD, factIHMRIXGJ7LMV, factV5R6FURSW5RK, fact6AHCYGOTNW56, factHWCIAZ6QIKBP, fact3VTG2MFYTE5L, factUH4PITQVVJ5R, factZILPMW7QGH3V, factHYBYHRXUPGMQ, factUCR5X4W6SCBX, factP47O6VGUJ4BL, factBVBSEWHSIL46, factMMOD6LLWKEMD, factAHSY5QDG3KZN, factAJKQ5XLCT2OH, factVI33GOBBE75C, factBH3RMI2FLAIH, factMUKSZYU4BUEY, fact26W7B3J3AYAJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (TopologyByExample.PostOfficeMetric) = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  Core.mk_realises 1266688 (dec_false fact5PZV227J7QLY) (dec_false factUCX6EVWKDGZF) (dec_false factJDDIAZKGVPH5) (dec_false factP2UY3EGUKU32) (dec_false factCMTC5523USLD) (dec_false factIHMRIXGJ7LMV) (dec_false factV5R6FURSW5RK) (dec_false fact6AHCYGOTNW56) (dec_false factHWCIAZ6QIKBP) (dec_false fact3VTG2MFYTE5L) (dec_true factUH4PITQVVJ5R) (dec_false factZILPMW7QGH3V) (dec_true factHYBYHRXUPGMQ) (dec_false factUCR5X4W6SCBX) (dec_true factP47O6VGUJ4BL) (dec_false factBVBSEWHSIL46) (dec_true factMMOD6LLWKEMD) (dec_true factAHSY5QDG3KZN) (dec_false factAJKQ5XLCT2OH) (dec_false factVI33GOBBE75C) (dec_true factBH3RMI2FLAIH) (dec_false factMUKSZYU4BUEY) (dec_false fact26W7B3J3AYAJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PostOfficeMetric), inferInstance, factCQRPWL3URVTJ, realises106⟩
-- 00000100000010101010000: sum(cofinite-naturals, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact6B42D25S77T6, fact5RLJJC2VYLWR, factPEY6F4GDET4B, factUDFPFHHNET56, factOEKCA2NPU6P7, fact5TG45BGMHWWW, factLXPDOBBRQLAI, factEU5FAHNHFHQO, factPHFAKKPEY2KM, fact22JPCHD5DERZ, factUPXCO2NANVQ6, factK53L3NOV4RGX, factXVDKZ5ZXWB76, factE4MJCCSUN63U, factTFUAB7ZLNKFJ, factZERQVDRP4ZPH, fact3YJTUT6BF4V4, fact6CGTOJYQ6GSF, factKBZT74F3VHXZ, factEWZXGDX7MYVP, factLGZJGFPFSV5N, factCYFMG2WJOKMD, fact5WMUAW32YJ6M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (348192 : Nat).testBit i.val) :=
  Core.mk_realises 348192 (dec_false fact6B42D25S77T6) (dec_false fact5RLJJC2VYLWR) (dec_false factPEY6F4GDET4B) (dec_false factUDFPFHHNET56) (dec_false factOEKCA2NPU6P7) (dec_true fact5TG45BGMHWWW) (dec_false factLXPDOBBRQLAI) (dec_false factEU5FAHNHFHQO) (dec_false factPHFAKKPEY2KM) (dec_false fact22JPCHD5DERZ) (dec_false factUPXCO2NANVQ6) (dec_false factK53L3NOV4RGX) (dec_true factXVDKZ5ZXWB76) (dec_false factE4MJCCSUN63U) (dec_true factTFUAB7ZLNKFJ) (dec_false factZERQVDRP4ZPH) (dec_true fact3YJTUT6BF4V4) (dec_false fact6CGTOJYQ6GSF) (dec_true factKBZT74F3VHXZ) (dec_false factEWZXGDX7MYVP) (dec_false factLGZJGFPFSV5N) (dec_false factCYFMG2WJOKMD) (dec_false fact5WMUAW32YJ6M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (348192 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, factLSDSVVYBNOE4, realises133⟩
-- 00000100001000101100100: sum(closed-annulus, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨factKRUAR4E5D6Z3, factOEVOP7WHVKOC, factHW75W3UXPBST, factDXEKYBPLTZIN, factEE5ZWCCVPQZD, factZDSNTJWBHA5T, fact2LMINLMIZOXM, factBPVMZHGC3CB5, factDLXM3QL5FKD5, factZ4APDXG2N7AD, fact4KL6ERGTELB4, fact4YMNN6P6DEOP, factMRVWKX7R2EUY, factE735LIYIDPJQ, factFFSE3OL7IDGY, factIP75VUJY7PFR, fact5V3C2NFMRRK2, factYH6KJY6S2IX3, fact5AJZG5RRAASV, factFHAOKFTNTVE4, fact6R46EGSUCGKH, factAXLUAHONXXFT, factBGOVAVHBUXRG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  Core.mk_realises 1262624 (dec_false factKRUAR4E5D6Z3) (dec_false factOEVOP7WHVKOC) (dec_false factHW75W3UXPBST) (dec_false factDXEKYBPLTZIN) (dec_false factEE5ZWCCVPQZD) (dec_true factZDSNTJWBHA5T) (dec_false fact2LMINLMIZOXM) (dec_false factBPVMZHGC3CB5) (dec_false factDLXM3QL5FKD5) (dec_false factZ4APDXG2N7AD) (dec_true fact4KL6ERGTELB4) (dec_false fact4YMNN6P6DEOP) (dec_false factMRVWKX7R2EUY) (dec_false factE735LIYIDPJQ) (dec_true factFFSE3OL7IDGY) (dec_false factIP75VUJY7PFR) (dec_true fact5V3C2NFMRRK2) (dec_true factYH6KJY6S2IX3) (dec_false fact5AJZG5RRAASV) (dec_false factFHAOKFTNTVE4) (dec_true fact6R46EGSUCGKH) (dec_false factAXLUAHONXXFT) (dec_false factBGOVAVHBUXRG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, factDLAQMBIA2JMG, realises142⟩
-- 00000100001101001000000: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨factIZBUKDWOFPJI, factPYPQSYB6RJKW, factDTFWS3TRZLYL, factHY6XI25P7RIV, fact4FOKJFQQRZX7, fact6CFNNTPLIH3T, factT2A4TPTUJTLC, factQIP6R7D266LY, factDSJ3QKVAITCO, factVTHQ2S2RYPNI, factBAV6USLWES4Q, factZOY6YZ2CPWKJ, factIFVFAGFQXGYZ, fact7QXGLKJ3ZFET, factPWDIIVIMSXT7, fact3V2Z4ABSLURM, factD5PYWKGGCFGE, factMHE2WWSFDFJ2, fact7J7SXZ3XXLKL, factBSHT5N2IGHAP, fact2MTZMU7A2MZV, factFIZ4QNBVJX4X, factOCCTT6LMBXLA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (76832 : Nat).testBit i.val) :=
  Core.mk_realises 76832 (dec_false factIZBUKDWOFPJI) (dec_false factPYPQSYB6RJKW) (dec_false factDTFWS3TRZLYL) (dec_false factHY6XI25P7RIV) (dec_false fact4FOKJFQQRZX7) (dec_true fact6CFNNTPLIH3T) (dec_false factT2A4TPTUJTLC) (dec_false factQIP6R7D266LY) (dec_false factDSJ3QKVAITCO) (dec_false factVTHQ2S2RYPNI) (dec_true factBAV6USLWES4Q) (dec_true factZOY6YZ2CPWKJ) (dec_false factIFVFAGFQXGYZ) (dec_true fact7QXGLKJ3ZFET) (dec_false factPWDIIVIMSXT7) (dec_false fact3V2Z4ABSLURM) (dec_true factD5PYWKGGCFGE) (dec_false factMHE2WWSFDFJ2) (dec_false fact7J7SXZ3XXLKL) (dec_false factBSHT5N2IGHAP) (dec_false fact2MTZMU7A2MZV) (dec_false factFIZ4QNBVJX4X) (dec_false factOCCTT6LMBXLA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, factJUXOABVZS7DN, realises155⟩
-- 00000100001101101000000: sum(cofinite-naturals, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨factLW2A5C7O2Q3B, fact4XUJ2BOBA4MM, factZWHH7HIQKEED, factRHJE4DAZZ55M, factUIGBUGRFTL65, factNGQ5FIC2QVTW, factDYF4EGNGPR6A, factREPZUQIKKAXD, factTW4WA4MYZVBA, factFZQQ4R6AO3TK, factH4GAJP2LI6EP, fact6D6ELI3IEKHF, factW6JLQUJVIMLU, factTOL4KHM44HRJ, factZZW6HAIBTEUZ, factWJXGGMNITFRJ, factUPESYTW2W7IW, factR4PYX3TTY6XO, factA2EA3F7MFLEH, factXNWW6FMNVANN, factE4JFGHSKXRJZ, fact6JVHQCGJTOVL, fact4Q2XM7X3PFN4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (93216 : Nat).testBit i.val) :=
  Core.mk_realises 93216 (dec_false factLW2A5C7O2Q3B) (dec_false fact4XUJ2BOBA4MM) (dec_false factZWHH7HIQKEED) (dec_false factRHJE4DAZZ55M) (dec_false factUIGBUGRFTL65) (dec_true factNGQ5FIC2QVTW) (dec_false factDYF4EGNGPR6A) (dec_false factREPZUQIKKAXD) (dec_false factTW4WA4MYZVBA) (dec_false factFZQQ4R6AO3TK) (dec_true factH4GAJP2LI6EP) (dec_true fact6D6ELI3IEKHF) (dec_false factW6JLQUJVIMLU) (dec_true factTOL4KHM44HRJ) (dec_true factZZW6HAIBTEUZ) (dec_false factWJXGGMNITFRJ) (dec_true factUPESYTW2W7IW) (dec_false factR4PYX3TTY6XO) (dec_false factA2EA3F7MFLEH) (dec_false factXNWW6FMNVANN) (dec_false factE4JFGHSKXRJZ) (dec_false fact6JVHQCGJTOVL) (dec_false fact4Q2XM7X3PFN4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, factGDHMFNAY5ZGA, realises157⟩
-- 11111100000010100011000: closed-ray-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.RigidSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(DiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨factLAX3BZ24ZNYA, fact4G6LBYBVN3XY, factMFNLGGLYQCKM, fact4NSQ6B5BXZKU, factIIHXMKZDNZH5, factHTL3B5XWCJXF, factCUZLF55EBAEZ, factAMXGXZHMCRG7, factAUP5ZH4YD2WK, factH7X334P7NR6E, factORXTCNO6VK7P, fact376HTXWAC65F, fact53A5U6J2FPCS, factQBUEZGUDU425, fact33MC2YXSFYMS, fact2WZFIPCPFGVH, fact2RVA4GC5M6QG, factXKDB7GT5325K, fact7B627SWUKM4W, fact35G5YYOMQKP6, factQ3K3DE3TD7EN, factLZDEFB2LUPBP, fact45S6WUOGXS6J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow (Topology.WithUpperSet TopologyByExample.OmegaOne) = (fun i ↦ (806975 : Nat).testBit i.val) :=
  Core.mk_realises 806975 (dec_true factLAX3BZ24ZNYA) (dec_true fact4G6LBYBVN3XY) (dec_true factMFNLGGLYQCKM) (dec_true fact4NSQ6B5BXZKU) (dec_true factIIHXMKZDNZH5) (dec_true factHTL3B5XWCJXF) (dec_false factCUZLF55EBAEZ) (dec_false factAMXGXZHMCRG7) (dec_false factAUP5ZH4YD2WK) (dec_false factH7X334P7NR6E) (dec_false factORXTCNO6VK7P) (dec_false fact376HTXWAC65F) (dec_true fact53A5U6J2FPCS) (dec_false factQBUEZGUDU425) (dec_true fact33MC2YXSFYMS) (dec_false fact2WZFIPCPFGVH) (dec_false fact2RVA4GC5M6QG) (dec_false factXKDB7GT5325K) (dec_true fact7B627SWUKM4W) (dec_true fact35G5YYOMQKP6) (dec_false factQ3K3DE3TD7EN) (dec_false factLZDEFB2LUPBP) (dec_false fact45S6WUOGXS6J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (806975 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet TopologyByExample.OmegaOne), inferInstance, factFJ5BOVTOV5LY, realises206⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
