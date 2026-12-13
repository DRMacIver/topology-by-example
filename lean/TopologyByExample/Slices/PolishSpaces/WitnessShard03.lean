/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev spPFA2Y6QO3K4S := (ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev spAOLWMPJBPUFM := (ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev spRBSLYVXKSYVR := (ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev spCRW7SD7C54O3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
private noncomputable abbrev sp6ZU4B33WCFHE := (ℕ → ℝ) ⊕ (unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSADU7DVSWAMH : Nonempty (ℕ → ℝ) := by
  have h2 : Nonempty (ℕ → ℝ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h4 : Nonempty unitInterval := inferInstance
  exact h4
private theorem factVQYGYZLW66NW : ¬(PreconnectedSpace (sp6ZU4B33WCFHE)) :=
  have _h3 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h5 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factJ5ZC3VRNI54N : ¬(TopologyByExample.PathPreconnectedSpace (sp6ZU4B33WCFHE)) :=
  have _h8 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h9 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factKZ6MOIEPZY5M : LocallyConnectedSpace (sp6ZU4B33WCFHE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYSDKNFYBCRD7 Shared00.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factEZACYPNCOEZD : ¬(TopologyByExample.BiconnectedSpace (sp6ZU4B33WCFHE)) :=
  propLogicHSOW4744KAQM _ _ factVQYGYZLW66NW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6ZU4B33WCFHE)))
private theorem factHVQ3PVZ2SLE7 : ¬(TopologyByExample.HasCountableDispersionSet (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6MOU4W3U26MM («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3IUG4Z2BUU7P : ¬(TopologyByExample.HasDispersionPoint (sp6ZU4B33WCFHE)) :=
  propLogicBTI3WTX5LYSO _ _ factHVQ3PVZ2SLE7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6ZU4B33WCFHE)))
private theorem factESXH6TA4R6QQ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact657U7IQ2QLBM («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factUOCHJ2YNAR4H : ¬(TotallyDisconnectedSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factRDKRZTJ2HY2Q («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factXCEZ3ZD7KBZB : ¬(TotallySeparatedSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDEIWCVNVSXVX («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factXDO5UYBBG4JS : ¬(ZeroDimensionalSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEE4CLGCIJQKI («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factSCBJGNZDJUN5 : ¬(TopologyByExample.ScatteredSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4IGG6PHLSY5T («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factGOG3IKAFRKMR : ¬(DiscreteTopology (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGETCK3A3F3AO («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3T3FGKEEVWEZ : ¬(TopologyByExample.PunctiformSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUQT4WQHMHBF4 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factZVOZJ7UDCMNB : ¬(ContractibleSpace (sp6ZU4B33WCFHE)) :=
  propLogicHSOW4744KAQM _ _ factJ5ZC3VRNI54N (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6ZU4B33WCFHE)))
private theorem fact36VEH6QZGQQW : ¬(TopologyByExample.FixedPointProperty (sp6ZU4B33WCFHE)) :=
  propLogicBTI3WTX5LYSO _ _ factVQYGYZLW66NW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6ZU4B33WCFHE)))
private theorem factC6FIH7JRPN3B : ¬(CompactSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQYY5MQUMXHDH («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factO726JS2STRXZ : ¬(LocallyCompactSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factE2P7EWTN2AXP («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factB2M3GM7FNGVB : ¬(SigmaCompactSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJRHNZX4R3UDF («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factT7FL45VCYGLC : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6ZU4B33WCFHE)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factN7EF5XARPYFI («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3LOTX2PNWFWC : ¬(TopologyByExample.HasIsolatedPoint (sp6ZU4B33WCFHE)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factZX7D25WDHOXT Shared00.factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factKP2LNYRGO65X : ¬(TopologyByExample.HomogeneousSpace (sp6ZU4B33WCFHE)) :=
  have _h48 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h49 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic34STBRGUWUMU _ _ _ _ _ Shared00.factE2P7EWTN2AXP Shared00.fact2EQETW5VIBJO («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factLVMW6ZUZGMSA : ¬(TopologyByExample.BihomogeneousSpace (sp6ZU4B33WCFHE)) :=
  propLogicHSOW4744KAQM _ _ factKP2LNYRGO65X (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6ZU4B33WCFHE)))
private theorem factBUNAWIBZJ6MD : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6ZU4B33WCFHE)) :=
  propLogicRRXW56JFACCL _ _ _ _ _ _ _ _ _ _ Shared00.factGUYY32KZSILW Shared00.factT7JRU7IEPCOS Shared00.factSOL37IGTIBFZ Shared00.fact2EQETW5VIBJO Shared00.factUN2MJVDYFL6M («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3435SZEYUXLE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6ZU4B33WCFHE)) :=
  propLogicHSOW4744KAQM _ _ factLVMW6ZUZGMSA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6ZU4B33WCFHE)))
private theorem factKMG2G36QARJO : ¬(TopologyByExample.RigidSpace (sp6ZU4B33WCFHE)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factTQM6XSQ22FTV («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factBNRV4FAUVGNG : ¬(∃ o : LinearOrder (sp6ZU4B33WCFHE), @OrderTopology (sp6ZU4B33WCFHE) _ o.toPreorder) :=
  have _h60 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factEDKHJA43SFQQ Shared00.factZV3LPOKLV3CB Shared00.fact4WUNBJAIIFDP Shared00.factQYY5MQUMXHDH («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factJ2QKXKBXK7BZ : ¬(TopologyByExample.EmbeddableInRealLine (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4QP3ZRXUPCXD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factV64EEMBYLCLU : ¬(TopologyByExample.DimAtMostOneSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factD5XVU5EQR2K5 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4CNF7ESLLRBD : ¬(TopologyByExample.FiniteDimensionalSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5M5BZRMTUZIM : ¬(TopologyByExample.CountableDimensionalSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factSFVS6SGLGXI7 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6ZU4B33WCFHE)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem factMHCLCDW7U4OS : TopologicalSpace.IsCompletelyMetrizableSpace (sp6ZU4B33WCFHE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3J3KNAJMNSYU Shared00.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7NA3RGFVFG2Y : TopologicalSpace.SeparableSpace (sp6ZU4B33WCFHE) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGUYY32KZSILW Shared00.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionC6R66Q46G4QH : Nonempty TopologyByExample.IntervalTwoPoints.Space := by
  have h79 : Nonempty unitInterval := conditionVFLEODVY2N7W
  let : Nonempty unitInterval := h79
  have h78 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  exact h78
private theorem factSMD6WJC573K6 : ¬(PreconnectedSpace (spPFA2Y6QO3K4S)) :=
  have _h77 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h80 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact6IAUH2354YPN : ¬(TopologyByExample.PathPreconnectedSpace (spPFA2Y6QO3K4S)) :=
  have _h83 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h84 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factKC7RCIAAHQDG : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factMXZWGAOPM7Z6 Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact6ZNSIOXE3XIE : LocallyConnectedSpace (spPFA2Y6QO3K4S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYSDKNFYBCRD7 factKC7RCIAAHQDG («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact3IOXQEP7EKHA : ¬(TopologyByExample.BiconnectedSpace (spPFA2Y6QO3K4S)) :=
  propLogicHSOW4744KAQM _ _ factSMD6WJC573K6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spPFA2Y6QO3K4S)))
private theorem fact5TI3PGZE42HM : ¬(TopologyByExample.HasCountableDispersionSet (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6MOU4W3U26MM («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factVUR4KVAMLMAY : ¬(TopologyByExample.HasDispersionPoint (spPFA2Y6QO3K4S)) :=
  propLogicBTI3WTX5LYSO _ _ fact5TI3PGZE42HM (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spPFA2Y6QO3K4S)))
private theorem factQTLOJS32QTQB : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact7IVDMND56V3Z («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem factXNYSYHHCFRBF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ factQTLOJS32QTQB («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factCE2DJK43Y5G7 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factV37E7SMVNWYK («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem factEWIVIUX6U6VE : ¬(TotallyDisconnectedSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ factCE2DJK43Y5G7 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact7UHLUFCWDEVV : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem factLQRXVKIOUCQY : ¬(TotallySeparatedSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7UHLUFCWDEVV («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact3YIEK4B5BVS3 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem factMHWTXIZNX7YU : ¬(ZeroDimensionalSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3YIEK4B5BVS3 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factPUU37MOWQJSG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factLZJEORGIEESC («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem factALK5LZKSCYUB : ¬(TopologyByExample.ScatteredSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ factPUU37MOWQJSG («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factT7P57JJHLDM4 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact2ITWKRYHGREN («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact3TXAOLQ2HQ5A : ¬(DiscreteTopology (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ factT7P57JJHLDM4 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factGY3WPIIZTCF3 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact525DNL55A5AQ («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem factXK7WBXI352MF : ¬(TopologyByExample.PunctiformSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ factGY3WPIIZTCF3 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact2XZC6BLWPKKU : ¬(ContractibleSpace (spPFA2Y6QO3K4S)) :=
  propLogicHSOW4744KAQM _ _ fact6IAUH2354YPN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spPFA2Y6QO3K4S)))
private theorem fact34C7NIV64W5R : ¬(TopologyByExample.FixedPointProperty (spPFA2Y6QO3K4S)) :=
  propLogicBTI3WTX5LYSO _ _ factSMD6WJC573K6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spPFA2Y6QO3K4S)))
private theorem factZXDLAYMOGAAB : ¬(CompactSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQYY5MQUMXHDH («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factELYSIBA53JPD : ¬(LocallyCompactSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factE2P7EWTN2AXP («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factTLER4J7X5CZT : ¬(SigmaCompactSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJRHNZX4R3UDF («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factD7OC2FB3Q2M7 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factXCPFGBE5W3SP : ¬(TopologyByExample.NowhereLocallyCompactSpace (spPFA2Y6QO3K4S)) :=
  propLogicEORSNBC7IGRK _ _ _ factD7OC2FB3Q2M7 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factIZVC6H3K6MDB : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact6EQCQENVMM6U : TopologyByExample.HasIsolatedPoint (spPFA2Y6QO3K4S) :=
  propLogic6HVVHUFGWDES _ _ _ factIZVC6H3K6MDB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact2NYEJAZHZWNX : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact2EQETW5VIBJO Shared00.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factSB5KPMMHJBTU : ¬(TopologyByExample.HomogeneousSpace (spPFA2Y6QO3K4S)) :=
  have _h145 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h146 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogic34STBRGUWUMU _ _ _ _ _ Shared00.factE2P7EWTN2AXP fact2NYEJAZHZWNX («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact22SUDVYSOQ5Z : ¬(TopologyByExample.BihomogeneousSpace (spPFA2Y6QO3K4S)) :=
  propLogicHSOW4744KAQM _ _ factSB5KPMMHJBTU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPFA2Y6QO3K4S)))
private theorem fact37YMHX2WAWDG : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factT7JRU7IEPCOS Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact3NARSHNHZYCU : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem factJKRCVN5X26XD : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPFA2Y6QO3K4S)) :=
  propLogicRRXW56JFACCL _ _ _ _ _ _ _ _ _ _ Shared00.factGUYY32KZSILW fact37YMHX2WAWDG Shared00.factSOL37IGTIBFZ fact2NYEJAZHZWNX fact3NARSHNHZYCU («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factRYXYALPCXY7A : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPFA2Y6QO3K4S)) :=
  propLogicHSOW4744KAQM _ _ fact22SUDVYSOQ5Z (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spPFA2Y6QO3K4S)))
private theorem fact7XZMN7RIHKMS : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicJMRY2EAP4NAE _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem factXNQDEG4N2B5R : ¬(TopologyByExample.RigidSpace (spPFA2Y6QO3K4S)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact7XZMN7RIHKMS («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factMFUFKZ3NPAIT : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact4WUNBJAIIFDP Shared00.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factNNDHONFAYKFY : ¬(∃ o : LinearOrder (spPFA2Y6QO3K4S), @OrderTopology (spPFA2Y6QO3K4S) _ o.toPreorder) :=
  have _h163 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factEDKHJA43SFQQ Shared00.factZV3LPOKLV3CB factMFUFKZ3NPAIT Shared00.factQYY5MQUMXHDH («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factUEYGSLKRHQDH : ¬(TopologyByExample.EmbeddableInRealLine (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4QP3ZRXUPCXD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factFNAXP7QFX24H : ¬(TopologyByExample.DimAtMostOneSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factD5XVU5EQR2K5 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factIKB4DIE236NG : ¬(TopologyByExample.FiniteDimensionalSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factSMN7GLXCE64V : ¬(TopologyByExample.CountableDimensionalSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factBJXPRXBBC267 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spPFA2Y6QO3K4S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factXGNI5HC5ND6P : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factDRIPGJVWVZKG Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem factF7K242JBAIT3 : TopologicalSpace.IsCompletelyMetrizableSpace (spPFA2Y6QO3K4S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3J3KNAJMNSYU factXGNI5HC5ND6P («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact5YTTXHXOMOX6 : TopologicalSpace.SeparableSpace (spPFA2Y6QO3K4S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGUYY32KZSILW fact37YMHX2WAWDG («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h182 : Nonempty (ℕ → Bool) := inferInstance
  exact h182
private theorem factSXZYFSFNWZYU : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h183 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h184 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact2GPG45KVWK77 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h187 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h188 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact6FGYIT3FSY2O : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ factSXZYFSFNWZYU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem factMLALOFIWDWAY : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.fact6VIANCCGUSEK (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem factIWQRAQ4VZ4WU : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ fact2GPG45KVWK77 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem factOP4PMPRM456O : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factSXZYFSFNWZYU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact3S3HPQUGYRVD : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem factH56KXK75YGLC : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.fact3U4CR55TYHCD Shared00.factZX7D25WDHOXT («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKJX23AQZBPMW : Nontrivial (ℕ → ℝ) := by
  have h204 : Nontrivial (ℕ → ℝ) := inferInstance
  exact h204
private theorem factTGPYQ3QE6DGK : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h203 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h205 : Nontrivial (ℕ → ℝ) := conditionKJX23AQZBPMW
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factEDKHJA43SFQQ («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem factTGD5SLKJNQ73 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ factTGPYQ3QE6DGK (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem factD5J7QUATQXHY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ factTGD5SLKJNQ73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem factKNXZDJ6ATKAN : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDIKHB47KS4L5 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h214 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h213 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) Shared00.fact5GQFL5B5NXE2 Shared00.factDC5WOJUCT7EB h214
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h217 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYT6SIA4DIKZK : Nonempty (ℝ × ℝ) := by
  have h218 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h218
  have h219 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h219
  have h216 : Nonempty (ℝ × ℝ) := inferInstance
  exact h216
private theorem factCFZ3WGK7JZA5 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h220 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h221 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factX3KYBX3KPUM3 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h224 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h225 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factX2PS42RAK5Z5 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factIAOXE2KYRFPE Shared00.factYSDKNFYBCRD7 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact6W46SNPTWITI : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ factCFZ3WGK7JZA5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem factCHOQZXM6VN7L : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factA3K5OSW2RWBN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factHFIDMKJZ5Y7A : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factCHOQZXM6VN7L (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem factGPKG3TDPGRLM : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS5H3A2KC76TZ («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factACYN4MCT2OM5 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4AYG33INMIC2 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factKQODXGH575RI : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIVS2CLLDFUUU («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factHVMRMDRHJ5UU : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factSHWEMCLO5VC5 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKLJK774SJHLQ («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factKTRJNWXKTD2Y : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSBT5IVPZAXPT («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factW6WW7JLAYYLA : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNUO6Y3XDNYS6 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factBHNCQCT7773D : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ factX3KYBX3KPUM3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact5BTUHMTFH55T : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factCFZ3WGK7JZA5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact4ODX3BPMEFP7 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factRXC6HNFFIV3L : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factE2P7EWTN2AXP («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factRCBH7BZOOJ4H : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJRHNZX4R3UDF («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factG5UWIE7VPUAV : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFVBTIVYZD7ZM («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact2YVHOXXQRQQW : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factOMSDP3LJ5EOJ Shared00.factZX7D25WDHOXT («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factOCV3RYVJMAJI : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h264 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h265 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic2LQKFKYZ43WA _ _ _ _ _ Shared00.factKNL3O56T6ZYZ Shared00.factE2P7EWTN2AXP («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact34W4UCOMLDYI : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ factOCV3RYVJMAJI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem factQK2ZLLUVRWHW : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factJ25ZO2W7KIEC Shared00.factN37GVEURTHEC (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factGRVJJMV26EPZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicHSOW4744KAQM _ _ fact34W4UCOMLDYI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem factVDBJBKRMLSAJ : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factHHROS524WRDR («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factZMAU2NR2LVHJ : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKJFJWXQXGZPF Shared00.factCMVT2SXJMZCH («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factTIH447PROJKV : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factINPUGR5WLIDN («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPCROZOHOZQRQ : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h280 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
  have h275 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) factZMAU2NR2LVHJ factTIH447PROJKV h280
  exact h275
private theorem fact5PX5VPE3CKLQ : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXUMWXIA6HX3A («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factR3GCR3T3JXUV : ¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factGUFWIZUT6QDC : ¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factMXEST3JVYXIK : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factQAB264X4QQPN : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factY7G3ZQZYBC35 Shared00.fact3J3KNAJMNSYU («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem factG6SCXW2T5PCV : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJTETSN2MZ76T Shared00.factGUYY32KZSILW («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h295 : Nonempty (ℕ → ℕ) := inferInstance
  exact h295
private theorem factI5GNBP4G5G7R : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h294 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h296 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factXUPB4AFOAY6Z : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h299 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  have _h300 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factFUXJLFIKGCGG : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factNNADLW7VIFYW : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factI5GNBP4G5G7R (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact26CPVU6JKS2F : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6MOU4W3U26MM («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact5FDAQLZ7BJ5X : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ fact26CPVU6JKS2F (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem factP4WSJIV2UIEK : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact657U7IQ2QLBM («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factCXXEW7527ZF2 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factRDKRZTJ2HY2Q («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factOBGTL4FKHPB2 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDEIWCVNVSXVX («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact2V4AINVTMNM4 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEE4CLGCIJQKI («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factWA5WHHAAGN2Y : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factFHV6Y2ZQM4SF : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factOYTFJZRMEHEO : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUQT4WQHMHBF4 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factNA7QY3QOIKYI : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factXUPB4AFOAY6Z (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem factM24L3BEM6FU5 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factI5GNBP4G5G7R (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem factL4GMRYKS4PVP : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factH6CM5L3CRLGU : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factFRK6JZWKS6PV : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact2VJMUJAZU7NH : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSOL37IGTIBFZ Shared00.factGDJQ7ZHE2WSR («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factQPDMOHL7DMT4 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factZX7D25WDHOXT Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factWWSNVDZMFKS6 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h339 : Nontrivial (ℕ → ℝ) := conditionKJX23AQZBPMW
  have _h340 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared00.factEDKHJA43SFQQ Shared00.factV7XBV4C2KWCK («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factV2C3LCCWOQ2X : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factWWSNVDZMFKS6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem factREXHSTHU23MS : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factN37GVEURTHEC Shared00.factRHPS45AXKOVD (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factBABAVT745JPR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factV2C3LCCWOQ2X (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact5LSZ7N5Z3JNJ : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact3PRX2BWI6ZCZ : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCMVT2SXJMZCH Shared00.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact57ZIVGOW4GGW : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4QP3ZRXUPCXD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKLUFQGYZ4ZNV : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h355 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h350 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact3PRX2BWI6ZCZ fact57ZIVGOW4GGW h355
  exact h350
private theorem factYOKNKDKCVN75 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factD5XVU5EQR2K5 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factJ7XETHY7ZDEQ : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factG44J72HKSB3N : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factCYEHRHENC627 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem factZDSGGNHLRZFN : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3J3KNAJMNSYU Shared00.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact26AQDMTHKDEX : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGUYY32KZSILW Shared00.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTU6VUFOSIE7D : Nonempty TopologyByExample.CompactCubes := by
  have h370 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h370
private theorem factURPGKWQXTTZ5 : ¬(PreconnectedSpace (spRBSLYVXKSYVR)) :=
  have _h369 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h371 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem factPNTONWAZ5IZF : ¬(TopologyByExample.PathPreconnectedSpace (spRBSLYVXKSYVR)) :=
  have _h374 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h375 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem factBG7PNSGUBNBU : ¬(TopologyByExample.BiconnectedSpace (spRBSLYVXKSYVR)) :=
  propLogicHSOW4744KAQM _ _ factURPGKWQXTTZ5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spRBSLYVXKSYVR)))
private theorem factICX5GMMN77RB : ¬(TopologyByExample.HasDispersionPoint (spRBSLYVXKSYVR)) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factZJKTM2TPBNLG (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spRBSLYVXKSYVR)))
private theorem fact7D7I6I6DNJ6N : ¬(ContractibleSpace (spRBSLYVXKSYVR)) :=
  propLogicHSOW4744KAQM _ _ factPNTONWAZ5IZF (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spRBSLYVXKSYVR)))
private theorem factZ3KO5NBD3M3K : ¬(TopologyByExample.FixedPointProperty (spRBSLYVXKSYVR)) :=
  propLogicBTI3WTX5LYSO _ _ factURPGKWQXTTZ5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spRBSLYVXKSYVR)))
private theorem factMKUEYGIVZH4A : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRBSLYVXKSYVR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact734EQTAX3J3O («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem factQTQXCPT2GYQD : ¬(TopologyByExample.HomogeneousSpace (spRBSLYVXKSYVR)) :=
  have _h388 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h389 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factV7XBV4C2KWCK Shared00.factUVBDUXRH3ZXR («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem factE746LQGUDZMH : ¬(TopologyByExample.BihomogeneousSpace (spRBSLYVXKSYVR)) :=
  propLogicHSOW4744KAQM _ _ factQTQXCPT2GYQD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRBSLYVXKSYVR)))
private theorem fact574URXO4VE62 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRBSLYVXKSYVR)) :=
  propLogicHSOW4744KAQM _ _ factE746LQGUDZMH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spRBSLYVXKSYVR)))
private theorem factRJSJQ4HTIO4S : ¬(TopologyByExample.RigidSpace (spRBSLYVXKSYVR)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQRE33GBNCGWP : ¬(∃ o : LinearOrder (spRBSLYVXKSYVR), @OrderTopology (spRBSLYVXKSYVR) _ o.toPreorder) := by
  have h398 : (SecondCountableTopology (spRBSLYVXKSYVR)) → (∃ o : LinearOrder (spRBSLYVXKSYVR), @OrderTopology (spRBSLYVXKSYVR) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spRBSLYVXKSYVR)) := by
    clear * -
    let X : Type _ := spRBSLYVXKSYVR
    intro h1 h2
    let : SecondCountableTopology (spRBSLYVXKSYVR) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spRBSLYVXKSYVR))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spRBSLYVXKSYVR))
  have h397 : ¬(∃ o : LinearOrder (spRBSLYVXKSYVR), @OrderTopology (spRBSLYVXKSYVR) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spRBSLYVXKSYVR)) (∃ o : LinearOrder (spRBSLYVXKSYVR), @OrderTopology (spRBSLYVXKSYVR) _ o.toPreorder) (SecondCountableTopology (spRBSLYVXKSYVR)) Shared00.factW3QUMYYYDNL7 Shared00.fact6IDK4KZY3736 h398
  exact h397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBTS2PALSXWYF : Nonempty TopologyByExample.InfiniteBroom := by
  have h401 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h401
private theorem factHUMQLRNJTXGK : ¬(PreconnectedSpace (spAOLWMPJBPUFM)) :=
  have _h400 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h402 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factD7HVZHU4CWSU : ¬(TopologyByExample.PathPreconnectedSpace (spAOLWMPJBPUFM)) :=
  have _h405 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h406 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factZCCNOHOJUTCG : ¬(LocallyConnectedSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factWFTOG5D357EH («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factCBIFJYKE2OYA : ¬(TopologyByExample.BiconnectedSpace (spAOLWMPJBPUFM)) :=
  propLogicHSOW4744KAQM _ _ factHUMQLRNJTXGK (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spAOLWMPJBPUFM)))
private theorem factQE4R4AZJSSUZ : ¬(TopologyByExample.HasCountableDispersionSet (spAOLWMPJBPUFM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factA3K5OSW2RWBN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factYJ4GAQAH6GPL : ¬(TopologyByExample.HasDispersionPoint (spAOLWMPJBPUFM)) :=
  propLogicBTI3WTX5LYSO _ _ factQE4R4AZJSSUZ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spAOLWMPJBPUFM)))
private theorem factQKIWR3RRHXG4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4XY733D32DX7 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factDUIBJWOURYAC : ¬(TotallyDisconnectedSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSCNYMSIE4XSE («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factZKHSND2G7TVM : ¬(TotallySeparatedSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJRZPCDVYLCUD («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact3NC3BGGT6S5C : ¬(ZeroDimensionalSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factTE4NH2KK2RRP («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factAG5FFSRGJDG2 : ¬(TopologyByExample.ScatteredSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSJBSB3CXBIAE («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact4IA33KY2AFM6 : ¬(DiscreteTopology (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factF5MBDYK5N6Z5 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factJ2W6UNCKJGIH : ¬(TopologyByExample.PunctiformSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSIIB7Z2GP5K7 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact2W5ID2R5RWXE : ¬(ContractibleSpace (spAOLWMPJBPUFM)) :=
  propLogicHSOW4744KAQM _ _ factD7HVZHU4CWSU (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spAOLWMPJBPUFM)))
private theorem factCRQTNCK4YAZK : ¬(TopologyByExample.FixedPointProperty (spAOLWMPJBPUFM)) :=
  propLogicBTI3WTX5LYSO _ _ factHUMQLRNJTXGK (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spAOLWMPJBPUFM)))
private theorem factGYICNWK7EC5J : ¬(CompactSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSONJCEYCTYS7 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factE3CEF6TJ37ER : ¬(LocallyCompactSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDK4HSJALCKVC («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factVDQVR7TKTWUQ : SigmaCompactSpace (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSKR3U6H5BBK7 Shared00.factFETKBAD3354F («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factP6FHYKOZ3B3N : ¬(TopologyByExample.NowhereLocallyCompactSpace (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDOMPDCAX5SAO («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factFHN5LX2ITA2D : ¬(TopologyByExample.HasIsolatedPoint (spAOLWMPJBPUFM)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factOMSDP3LJ5EOJ Shared00.factTUWJNP6NBKS3 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factE5W2KNY5LQYB : ¬(TopologyByExample.HomogeneousSpace (spAOLWMPJBPUFM)) :=
  have _h445 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h446 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogic3ER27UTIWHRY _ _ _ Shared00.factIAOXE2KYRFPE Shared00.factWFTOG5D357EH («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factREXKGOFRX62Z : ¬(TopologyByExample.BihomogeneousSpace (spAOLWMPJBPUFM)) :=
  propLogicHSOW4744KAQM _ _ factE5W2KNY5LQYB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spAOLWMPJBPUFM)))
private theorem factM2B5Z2PLUIMR : SecondCountableTopology (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKJFJWXQXGZPF Shared00.factBMXGYPAQDUZS («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factJGEEAFF23WMM : T2Space (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared00.factL2R2SRW6CPR6 Shared00.factL2R2SRW6CPR6 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factVPY6WZTELPUQ : T2Space (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ factJGEEAFF23WMM Shared00.factAUVPJGEVPRBA («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factHYLPEX5KRTGG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spAOLWMPJBPUFM)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factVDQVR7TKTWUQ factM2B5Z2PLUIMR factVPY6WZTELPUQ factE3CEF6TJ37ER (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spAOLWMPJBPUFM)))
private theorem factFMLT2NYGNHFV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spAOLWMPJBPUFM)) :=
  propLogicHSOW4744KAQM _ _ factREXKGOFRX62Z (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spAOLWMPJBPUFM)))
private theorem factZNEGXTAIVX4R : ¬(TopologyByExample.RigidSpace (spAOLWMPJBPUFM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factFGUKISERWQOX («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factBWRA66SDUPFU : ¬(TopologyByExample.EmbeddableInRealLine (spAOLWMPJBPUFM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIBCYRCEP7Y4L («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factG7TQ3CJ2KXT3 : ¬(∃ o : LinearOrder (spAOLWMPJBPUFM), @OrderTopology (spAOLWMPJBPUFM) _ o.toPreorder) := by
  have h465 : (SecondCountableTopology (spAOLWMPJBPUFM)) → (∃ o : LinearOrder (spAOLWMPJBPUFM), @OrderTopology (spAOLWMPJBPUFM) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spAOLWMPJBPUFM)) := by
    clear * -
    let X : Type _ := spAOLWMPJBPUFM
    intro h1 h2
    let : SecondCountableTopology (spAOLWMPJBPUFM) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spAOLWMPJBPUFM))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spAOLWMPJBPUFM))
  have h462 : ¬(∃ o : LinearOrder (spAOLWMPJBPUFM), @OrderTopology (spAOLWMPJBPUFM) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spAOLWMPJBPUFM)) (∃ o : LinearOrder (spAOLWMPJBPUFM), @OrderTopology (spAOLWMPJBPUFM) _ o.toPreorder) (SecondCountableTopology (spAOLWMPJBPUFM)) factM2B5Z2PLUIMR factBWRA66SDUPFU h465
  exact h462
private theorem factOWYYHTHDTH3T : ¬(TopologyByExample.DimAtMostOneSpace (spAOLWMPJBPUFM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXUMWXIA6HX3A («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factVW6EWPBP5HRA : TopologyByExample.FiniteDimensionalSpace (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2GSBKQP3J5KR Shared00.factIRW7MICXJ34S («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factNVA4QMALXP6B : TopologyByExample.CountableDimensionalSpace (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAGW3VRVFLDV5 Shared00.factVIBGQRQE7FC7 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factDQBSDMRTH6YF : TopologyByExample.WeaklyInfiniteDimensionalSpace (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factMEM5VEPIEKIF Shared00.factDIHK45WLBMH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factCUPCCMZPIUVT : TopologicalSpace.IsCompletelyMetrizableSpace (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factY7G3ZQZYBC35 Shared00.fact77HVQH2P7HGV («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact2376WQN34J7X : TopologicalSpace.SeparableSpace (spAOLWMPJBPUFM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJTETSN2MZ76T Shared00.factHF3QPKAZA6Z5 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factCTOAVEXXESEQ : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h479 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h480 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem factRRDQNFPGUYXH : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h483 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h484 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem factEGBSHSHWCDCN : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factCTOAVEXXESEQ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem factX2SZIUXKZQLX : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factGZ2TTQA2KYEZ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact57GFI6JXM2QU : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factRRDQNFPGUYXH (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact7DPVGKFH575C : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factCTOAVEXXESEQ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem factMMLUMA5QJ3KF : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFVBTIVYZD7ZM («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem factYNGTK4JXW52R : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factOMSDP3LJ5EOJ Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem factLP4LT3NB4FOQ : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h499 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h500 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogic3ER27UTIWHRY _ _ _ Shared00.factIAOXE2KYRFPE Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem factC6L5FMWJPCLX : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factLP4LT3NB4FOQ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem factCLPG6MZIDBNO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factC6L5FMWJPCLX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem factXW56DJVSINBQ : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKUNRQO6QGEPQ : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h509 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
  have h508 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) Shared00.factRAUPY4VU3EMF Shared00.factQOVX2UQPG4E7 h509
  exact h508
private theorem factQ37WE4PW5HBY : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factAUVPJGEVPRBA Shared00.fact4XY733D32DX7 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem factGTMLJVOFTJBV : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ factQ37WE4PW5HBY (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem factOBWWGMJRL6MS : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ Shared00.factF72HWDNH7W2H (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem factOC2PPBPZEAI3 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem factG4UHKKAE3366 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ factOC2PPBPZEAI3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem factS5ETBFA4BVYD : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.InfiniteBroom) :=
  propLogicCEAWPNL42FWE _ _ _ Shared00.factF4YMEKSYAMWQ factOC2PPBPZEAI3 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem factC3UIV6RHLGWH : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared00.factBMXGYPAQDUZS factS5ETBFA4BVYD (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.InfiniteBroom)))
private theorem factWTFETYRCBHTB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ factG4UHKKAE3366 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factA2D2SVWFYRSO : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h525 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h524 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) Shared00.factF4YMEKSYAMWQ Shared00.factWFTOG5D357EH h525
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h528 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBKIKDJYHEFYY : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h529 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h529
  have h527 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h527
private theorem fact42L3X3TKF3CA : ¬(PreconnectedSpace (spCRW7SD7C54O3)) :=
  have _h530 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h531 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factA4Q6JOPSKNTD : ¬(TopologyByExample.PathPreconnectedSpace (spCRW7SD7C54O3)) :=
  have _h534 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h535 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factLZO3UWKPCUFX : ¬(LocallyConnectedSpace (spCRW7SD7C54O3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGFGXRC4MRNXK («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factVRGQA5BNPZV7 : ¬(TopologyByExample.BiconnectedSpace (spCRW7SD7C54O3)) :=
  propLogicHSOW4744KAQM _ _ fact42L3X3TKF3CA (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spCRW7SD7C54O3)))
private theorem factVZY6OJDSF77F : T1Space (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMC3JQAH7YP73 Shared00.factX7E4JT5B7UY7 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factR5VAYZ3S5IO3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factRLT2BUMY2L57 : ¬(TopologyByExample.HasDispersionPoint (spCRW7SD7C54O3)) :=
  propLogicNXLAYIACK4BU _ _ _ factVZY6OJDSF77F factR5VAYZ3S5IO3 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spCRW7SD7C54O3)))
private theorem factO3EEZQMTELK2 : ¬(TotallyDisconnectedSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factTTCS3Z3PQ5P2 : ¬(TotallySeparatedSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factOW3KERCVNULU : ¬(ZeroDimensionalSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factZCF5GPWQMGPA : ¬(TopologyByExample.ScatteredSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factP6XLG6AY2RMC : ¬(DiscreteTopology (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact3CCW52MWFVXR : ¬(TopologyByExample.PunctiformSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factRE6EPUFIVPVD : TopologyByExample.HasCountableDispersionSet (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNMJ6GXLYSSPB Shared00.factELSCXGGM4ND5 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factFPH5M665CWLA : ¬(ContractibleSpace (spCRW7SD7C54O3)) :=
  propLogicHSOW4744KAQM _ _ factA4Q6JOPSKNTD (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spCRW7SD7C54O3)))
private theorem fact3IZZROKR5752 : ¬(TopologyByExample.FixedPointProperty (spCRW7SD7C54O3)) :=
  propLogicBTI3WTX5LYSO _ _ fact42L3X3TKF3CA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spCRW7SD7C54O3)))
private theorem factPZPWUSNADHXN : ¬(CompactSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factTE2663VBI2LS : LocallyCompactSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKQU4LYRRJAWE Shared00.factR2WCL74NM3XT («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factQTUQY657XS5Z : SigmaCompactSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factABVI3O6SIS34 Shared00.factEFEUQ6U46UPG («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factXNPMZ4IIUF3U : ¬(TopologyByExample.NowhereLocallyCompactSpace (spCRW7SD7C54O3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factLKTQI3OLMHRU : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factG3RFBMITES34 Shared00.fact3U4CR55TYHCD («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem factL4K3JHLOHFGY : ¬(TopologyByExample.HasIsolatedPoint (spCRW7SD7C54O3)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factLKTQI3OLMHRU Shared00.factFH3OWNN27C3T («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factOXPPVCCRMHXM : ¬(TopologyByExample.HomogeneousSpace (spCRW7SD7C54O3)) :=
  have _h578 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h579 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factGFGXRC4MRNXK Shared00.fact7DCE5OJAYXNO («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factTCKJKNHY57JJ : ¬(TopologyByExample.BihomogeneousSpace (spCRW7SD7C54O3)) :=
  propLogicHSOW4744KAQM _ _ factOXPPVCCRMHXM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCRW7SD7C54O3)))
private theorem factBESJTGL6KJFZ : TopologyByExample.CountableDenseHomogeneousSpace (spCRW7SD7C54O3) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factJOS2YPWQDQNK Shared00.factQAHQQ64WXGSH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factFXVMBYOCS67S : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCRW7SD7C54O3)) :=
  propLogicHSOW4744KAQM _ _ factTCKJKNHY57JJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spCRW7SD7C54O3)))
private theorem factDM22IRT25UHP : ¬(TopologyByExample.RigidSpace (spCRW7SD7C54O3)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factCMCRRSTHVEYW : SecondCountableTopology (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factD2SVPZYXOWFE Shared00.factLYEEXVTCGFNW («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factKTCS4SRHFEWD : ¬(TopologyByExample.EmbeddableInRealLine (spCRW7SD7C54O3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDYG7ZVWLMZEB («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6BSB7QWHGFGE : ¬(∃ o : LinearOrder (spCRW7SD7C54O3), @OrderTopology (spCRW7SD7C54O3) _ o.toPreorder) := by
  have h594 : (SecondCountableTopology (spCRW7SD7C54O3)) → (∃ o : LinearOrder (spCRW7SD7C54O3), @OrderTopology (spCRW7SD7C54O3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spCRW7SD7C54O3)) := by
    clear * -
    let X : Type _ := spCRW7SD7C54O3
    intro h1 h2
    let : SecondCountableTopology (spCRW7SD7C54O3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spCRW7SD7C54O3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spCRW7SD7C54O3))
  have h589 : ¬(∃ o : LinearOrder (spCRW7SD7C54O3), @OrderTopology (spCRW7SD7C54O3) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spCRW7SD7C54O3)) (∃ o : LinearOrder (spCRW7SD7C54O3), @OrderTopology (spCRW7SD7C54O3) _ o.toPreorder) (SecondCountableTopology (spCRW7SD7C54O3)) factCMCRRSTHVEYW factKTCS4SRHFEWD h594
  exact h589
private theorem factQMGGELWQUAIP : TopologyByExample.DimAtMostOneSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4KCRV7KAWBAH Shared00.factOL5GHQGFV5EW («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factORYBFNU2WLII : TopologyByExample.FiniteDimensionalSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3FDGMGSB2TZI Shared00.factSER6WPROXDCR («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factNZVBYYRP7AFY : TopologyByExample.CountableDimensionalSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGTQSZAQKKRBM Shared00.factEHKAO3LN3XCQ («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factTADLTUXATBJS : TopologyByExample.WeaklyInfiniteDimensionalSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQMSLZ4RO6LPQ Shared00.factJ25XQY3ORFHA («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factWI6GAZBUUVNF : TopologicalSpace.IsCompletelyMetrizableSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOYI6V5VQQND7 Shared00.factEBUKQLY4W6LC («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factSRGTHYW7BOZ4 : TopologicalSpace.SeparableSpace (spCRW7SD7C54O3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKZ7SWXWPODSH Shared00.factYCIQSXHZHR55 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem factOE254X4QNITP : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h608 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h609 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem factTAZYEYB5LFBA : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h612 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h613 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem factYAOSRWYQUUXT : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factOE254X4QNITP (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact2JO722YR4TCB : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factMC3JQAH7YP73 Shared00.factISVC4XO4VBWO (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact7ML3GP3QPTMI : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factTAZYEYB5LFBA (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem factWDHBUGOVTLNH : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factOE254X4QNITP (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem factYFN2HRMDUWZE : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHEEW7LU6CTCF : Nontrivial Circle := by
  have h626 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h626
private theorem factX537SNJFYYUL : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h627 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h628 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factY4JKAKQJQ4AV («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact5RSA7V45KLIE : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factX537SNJFYYUL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem factV6VUPUDZ3X5A : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ fact5RSA7V45KLIE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem factYJ7OXJYMA3AQ : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem factM35NSLEKYFDJ : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factWAWTMTDH57HF Shared00.factE5O74DQ6ZXEW (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Circle)))
private theorem fact2DLSVGBFGUA4 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogicBTI3WTX5LYSO _ _ factM35NSLEKYFDJ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
private theorem factW66JCCXZ4NXA : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factDNN4XBDOGLKJ Shared00.fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem factD4TXN4YTBWLV : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factW66JCCXZ4NXA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem factP6UGMGSTBWJO : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogicHSOW4744KAQM _ _ Shared00.factEMRU5SGVZJPA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem factV3HTXN5P3LTO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogicHSOW4744KAQM _ _ factP6UGMGSTBWJO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem factSJEYPGKNOHFR : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared00.factL2R2SRW6CPR6 Shared00.fact6YMX73T23BJ4 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem factRIEBPXCT4ANL : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factSJEYPGKNOHFR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact76ZQ45LKNPGV : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
private theorem fact7GF7UQG3ZHNX : ¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h653 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h654 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem factLDUNKILK4NF7 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h657 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h658 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem factNILAY23L5BX7 : LocallyConnectedSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7DCE5OJAYXNO Shared00.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem factKUEXLLJPAJT2 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ fact7GF7UQG3ZHNX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factN7QGIJ7YIA6B : T1Space ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factX7E4JT5B7UY7 Shared00.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (ℝ)) (Y := (unitInterval)))
private theorem factYIUKWYVOAGG4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem factB2QHS3EDP347 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogicNXLAYIACK4BU _ _ _ factN7QGIJ7YIA6B factYIUKWYVOAGG4 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factX2NN4F3FV54R : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem factWNZQVFFJPVIN : ¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact2MJSFZYIFZ2Z : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem factF4PRI45VPY3S : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (unitInterval)))
private theorem factQGVG3OBVLK2Y : ¬(DiscreteTopology ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact36ANOJKKF75Z : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (unitInterval)))
private theorem factYPQ3RNHRI575 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factELSCXGGM4ND5 Shared00.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (unitInterval)))
private theorem factCOVWYPVS6YOE : ¬(ContractibleSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ factLDUNKILK4NF7 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factA4K4GZOTK47R : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval))) :=
  propLogicBTI3WTX5LYSO _ _ fact7GF7UQG3ZHNX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factAC4CUZ4FDFEC : ¬(CompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem factNR7GT7TIUJLI : LocallyCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factR2WCL74NM3XT Shared00.fact2EQETW5VIBJO («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem factSAGSD6H5C7LF : SigmaCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact7Y4ZZ6YU7JCN : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem factZYWTR3HXL3JV : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factFH3OWNN27C3T Shared00.factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem factMU3OJV5OHMG7 : ¬(TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (unitInterval)))
private theorem factS6H6QRJAKI27 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ factMU3OJV5OHMG7 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factCISZGZAMZ6IW : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ factS6H6QRJAKI27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact3X2JLNB7D2WB : SecondCountableTopology ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factLYEEXVTCGFNW Shared00.factMKMWRJW6O4OG («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (unitInterval)))
private theorem factSJEE3DHODJ5K : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicNDFIW4KYMVYV _ _ _ fact3X2JLNB7D2WB factMU3OJV5OHMG7 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factB45KF3XJI7IV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ factCISZGZAMZ6IW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem factJ2KPHGYDIKRS : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem factES4MFY35CTJW : ¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder) :=
  have _h713 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factGL3NJRTX2I7V Shared00.fact2DAQQPSB2EQA Shared00.fact4WUNBJAIIFDP Shared00.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (unitInterval)))
private theorem factV2EELQVCQP7E : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3HSLZOPX4KLE Shared00.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact3BJKMZNZQFYL : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOL5GHQGFV5EW Shared00.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (unitInterval)))
private theorem factN2P3JR6Q2T3G : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSER6WPROXDCR Shared00.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact3MQHWSJRXJTZ : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEHKAO3LN3XCQ Shared00.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact4PYNEL6B63HC : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJ25XQY3ORFHA Shared00.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem factWKT525DSKIC6 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEBUKQLY4W6LC Shared00.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (unitInterval)))
private theorem factBSIQDNQHE2JU : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYCIQSXHZHR55 Shared00.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (ℝ)) (Y := (unitInterval)))
private theorem factFL54TA4FTUN6 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h730 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h731 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factH7TPB6KVTITK : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h734 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h735 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact6ULEZEQU5SPS : ¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factTC5FUHHEUWPK : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factFL54TA4FTUN6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem factMITTCN5OAS5J : T1Space ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factX7E4JT5B7UY7 Shared00.fact5GLI347YJ3VN («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factZG2HEPFHRUZ4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factQD4N72VY7ELW : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicNXLAYIACK4BU _ _ _ factMITTCN5OAS5J factZG2HEPFHRUZ4 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem factQRPXLLZ2NZPH : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factGCRAPDUSI5H7 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factDM6ZIWCPJHCH : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factVK2SGFRJSF5W : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factIW2JT3VK3QOG : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact5LH5F2OUZFPE : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factVH4B4EDE6S6Y : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factELSCXGGM4ND5 Shared00.factOILS73XWGSG5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factHJHIFMOH6XPX : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factH7TPB6KVTITK (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem factHIOWDALSY2BY : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factFL54TA4FTUN6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem factK7MAHHAU2LN7 : ¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factGAYAHDSOJ24Q : LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factR2WCL74NM3XT Shared00.factTTOL2UZI6OBG («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factD5EHMB4DQ6BO : SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factH2QKYGLQH4PR («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factREET37KQJBS5 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factXFU35DABTGGY : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factFH3OWNN27C3T Shared00.fact3U4CR55TYHCD («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factGDNTMP5CAC6S : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h776 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h777 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factIGBRUOO3WMXN : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factGDNTMP5CAC6S (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem factHKICYE7VQERO : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQAHQQ64WXGSH Shared00.factVDT2UMRDJT5N (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factERLQJCWO4OHC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factIGBRUOO3WMXN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem factC3LUQYV4VLYL : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factLUJ7IHIDHZ4N : ¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h788 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factGL3NJRTX2I7V Shared00.fact2DAQQPSB2EQA Shared00.factD66FVHDWD7OV Shared00.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factOR5MF4OMSR7L : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3HSLZOPX4KLE Shared00.factO6WFHAJMKSQZ («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factQ4OVHSU4P3UW : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOL5GHQGFV5EW Shared00.fact5VIXBCMLH6JQ («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factCE4MWLLTPMZB : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSER6WPROXDCR Shared00.fact5SAU2OFNOG4O («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factFRNICHW3OF3B : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEHKAO3LN3XCQ Shared00.factZDS34OKY6BV2 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factEW6S347LYPM3 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJ25XQY3ORFHA Shared00.factHCNIYY7Z4PX2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem factWM5PJFDCFOQA : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEBUKQLY4W6LC Shared00.factF3TXXHE7LFMZ («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact5F43TCTFPFUP : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYCIQSXHZHR55 Shared00.factK6ZP6FDQYJS2 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ → Bool)))
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨factVQYGYZLW66NW, factJ5ZC3VRNI54N, factKZ6MOIEPZY5M, factEZACYPNCOEZD, fact3IUG4Z2BUU7P, factESXH6TA4R6QQ, factUOCHJ2YNAR4H, factXCEZ3ZD7KBZB, factXDO5UYBBG4JS, factSCBJGNZDJUN5, factGOG3IKAFRKMR, fact3T3FGKEEVWEZ, factHVQ3PVZ2SLE7, factZVOZJ7UDCMNB, fact36VEH6QZGQQW, factC6FIH7JRPN3B, factO726JS2STRXZ, factB2M3GM7FNGVB, factT7FL45VCYGLC, fact3LOTX2PNWFWC, factKP2LNYRGO65X, factLVMW6ZUZGMSA, factBUNAWIBZJ6MD, fact3435SZEYUXLE, factKMG2G36QARJO, factBNRV4FAUVGNG, factJ2QKXKBXK7BZ, factV64EEMBYLCLU, fact4CNF7ESLLRBD, fact5M5BZRMTUZIM, factSFVS6SGLGXI7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false factVQYGYZLW66NW) (dec_false factJ5ZC3VRNI54N) (dec_true factKZ6MOIEPZY5M) (dec_false factEZACYPNCOEZD) (dec_false fact3IUG4Z2BUU7P) (dec_false factESXH6TA4R6QQ) (dec_false factUOCHJ2YNAR4H) (dec_false factXCEZ3ZD7KBZB) (dec_false factXDO5UYBBG4JS) (dec_false factSCBJGNZDJUN5) (dec_false factGOG3IKAFRKMR) (dec_false fact3T3FGKEEVWEZ) (dec_false factHVQ3PVZ2SLE7) (dec_false factZVOZJ7UDCMNB) (dec_false fact36VEH6QZGQQW) (dec_false factC6FIH7JRPN3B) (dec_false factO726JS2STRXZ) (dec_false factB2M3GM7FNGVB) (dec_false factT7FL45VCYGLC) (dec_false fact3LOTX2PNWFWC) (dec_false factKP2LNYRGO65X) (dec_false factLVMW6ZUZGMSA) (dec_false factBUNAWIBZJ6MD) (dec_false fact3435SZEYUXLE) (dec_false factKMG2G36QARJO) (dec_false factBNRV4FAUVGNG) (dec_false factJ2QKXKBXK7BZ) (dec_false factV64EEMBYLCLU) (dec_false fact4CNF7ESLLRBD) (dec_false fact5M5BZRMTUZIM) (dec_false factSFVS6SGLGXI7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨factMHCLCDW7U4OS, fact7NA3RGFVFG2Y⟩, realises3⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨factSMD6WJC573K6, fact6IAUH2354YPN, fact6ZNSIOXE3XIE, fact3IOXQEP7EKHA, factVUR4KVAMLMAY, factXNYSYHHCFRBF, factEWIVIUX6U6VE, factLQRXVKIOUCQY, factMHWTXIZNX7YU, factALK5LZKSCYUB, fact3TXAOLQ2HQ5A, factXK7WBXI352MF, fact5TI3PGZE42HM, fact2XZC6BLWPKKU, fact34C7NIV64W5R, factZXDLAYMOGAAB, factELYSIBA53JPD, factTLER4J7X5CZT, factXCPFGBE5W3SP, fact6EQCQENVMM6U, factSB5KPMMHJBTU, fact22SUDVYSOQ5Z, factJKRCVN5X26XD, factRYXYALPCXY7A, factXNQDEG4N2B5R, factNNDHONFAYKFY, factUEYGSLKRHQDH, factFNAXP7QFX24H, factIKB4DIE236NG, factSMN7GLXCE64V, factBJXPRXBBC267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false factSMD6WJC573K6) (dec_false fact6IAUH2354YPN) (dec_true fact6ZNSIOXE3XIE) (dec_false fact3IOXQEP7EKHA) (dec_false factVUR4KVAMLMAY) (dec_false factXNYSYHHCFRBF) (dec_false factEWIVIUX6U6VE) (dec_false factLQRXVKIOUCQY) (dec_false factMHWTXIZNX7YU) (dec_false factALK5LZKSCYUB) (dec_false fact3TXAOLQ2HQ5A) (dec_false factXK7WBXI352MF) (dec_false fact5TI3PGZE42HM) (dec_false fact2XZC6BLWPKKU) (dec_false fact34C7NIV64W5R) (dec_false factZXDLAYMOGAAB) (dec_false factELYSIBA53JPD) (dec_false factTLER4J7X5CZT) (dec_false factXCPFGBE5W3SP) (dec_true fact6EQCQENVMM6U) (dec_false factSB5KPMMHJBTU) (dec_false fact22SUDVYSOQ5Z) (dec_false factJKRCVN5X26XD) (dec_false factRYXYALPCXY7A) (dec_false factXNQDEG4N2B5R) (dec_false factNNDHONFAYKFY) (dec_false factUEYGSLKRHQDH) (dec_false factFNAXP7QFX24H) (dec_false factIKB4DIE236NG) (dec_false factSMN7GLXCE64V) (dec_false factBJXPRXBBC267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨factF7K242JBAIT3, fact5YTTXHXOMOX6⟩, realises24⟩
-- 0000000000000000000000100000000: sum(cantor-set, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨factSXZYFSFNWZYU, fact2GPG45KVWK77, Shared00.factOSZW6TFN5KQZ, fact6FGYIT3FSY2O, factMLALOFIWDWAY, Shared00.factBCC3UPOLE7PW, Shared00.factIWBE2D7T2XM3, Shared00.factGMQG2OUUKXY5, Shared00.factU677LY3S3MPB, Shared00.factXCBXXDJGSWB4, Shared00.factJI5UN3DFUC5F, Shared00.factABDBJUIRQVO2, Shared00.fact6VIANCCGUSEK, factIWQRAQ4VZ4WU, factOP4PMPRM456O, Shared00.factNGHYOOBAE6GX, Shared00.factFP2CON7YBXSU, Shared00.fact2CFJD2WDSXDD, fact3S3HPQUGYRVD, factH56KXK75YGLC, factTGPYQ3QE6DGK, factTGD5SLKJNQ73, Shared00.factUSYM5KFUCCOZ, factD5J7QUATQXHY, factKNXZDJ6ATKAN, factDIKHB47KS4L5, Shared00.factDC5WOJUCT7EB, Shared00.factLFV6IMNELPE5, Shared00.factAS2GPJI5INPC, Shared00.factZ4HK45D3KLD4, Shared00.factW4JNLPZ7UUO2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false factSXZYFSFNWZYU) (dec_false fact2GPG45KVWK77) (dec_false Shared00.factOSZW6TFN5KQZ) (dec_false fact6FGYIT3FSY2O) (dec_false factMLALOFIWDWAY) (dec_false Shared00.factBCC3UPOLE7PW) (dec_false Shared00.factIWBE2D7T2XM3) (dec_false Shared00.factGMQG2OUUKXY5) (dec_false Shared00.factU677LY3S3MPB) (dec_false Shared00.factXCBXXDJGSWB4) (dec_false Shared00.factJI5UN3DFUC5F) (dec_false Shared00.factABDBJUIRQVO2) (dec_false Shared00.fact6VIANCCGUSEK) (dec_false factIWQRAQ4VZ4WU) (dec_false factOP4PMPRM456O) (dec_false Shared00.factNGHYOOBAE6GX) (dec_false Shared00.factFP2CON7YBXSU) (dec_false Shared00.fact2CFJD2WDSXDD) (dec_false fact3S3HPQUGYRVD) (dec_false factH56KXK75YGLC) (dec_false factTGPYQ3QE6DGK) (dec_false factTGD5SLKJNQ73) (dec_true Shared00.factUSYM5KFUCCOZ) (dec_false factD5J7QUATQXHY) (dec_false factKNXZDJ6ATKAN) (dec_false factDIKHB47KS4L5) (dec_false Shared00.factDC5WOJUCT7EB) (dec_false Shared00.factLFV6IMNELPE5) (dec_false Shared00.factAS2GPJI5INPC) (dec_false Shared00.factZ4HK45D3KLD4) (dec_false Shared00.factW4JNLPZ7UUO2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨Shared00.factR7UMMJLK6WVJ, Shared00.fact5IX6QSUR74IT⟩, realises35⟩
-- 0010000000000000000000100000000: sum(plane, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) := ⟨factCFZ3WGK7JZA5, factX3KYBX3KPUM3, factX2PS42RAK5Z5, fact6W46SNPTWITI, factHFIDMKJZ5Y7A, factGPKG3TDPGRLM, factACYN4MCT2OM5, factKQODXGH575RI, factHVMRMDRHJ5UU, factSHWEMCLO5VC5, factKTRJNWXKTD2Y, factW6WW7JLAYYLA, factCHOQZXM6VN7L, factBHNCQCT7773D, fact5BTUHMTFH55T, fact4ODX3BPMEFP7, factRXC6HNFFIV3L, factRCBH7BZOOJ4H, factG5UWIE7VPUAV, fact2YVHOXXQRQQW, factOCV3RYVJMAJI, fact34W4UCOMLDYI, factQK2ZLLUVRWHW, factGRVJJMV26EPZ, factVDBJBKRMLSAJ, factPCROZOHOZQRQ, factTIH447PROJKV, fact5PX5VPE3CKLQ, factR3GCR3T3JXUV, factGUFWIZUT6QDC, factMXEST3JVYXIK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  Core.mk_realises 4194308 (dec_false factCFZ3WGK7JZA5) (dec_false factX3KYBX3KPUM3) (dec_true factX2PS42RAK5Z5) (dec_false fact6W46SNPTWITI) (dec_false factHFIDMKJZ5Y7A) (dec_false factGPKG3TDPGRLM) (dec_false factACYN4MCT2OM5) (dec_false factKQODXGH575RI) (dec_false factHVMRMDRHJ5UU) (dec_false factSHWEMCLO5VC5) (dec_false factKTRJNWXKTD2Y) (dec_false factW6WW7JLAYYLA) (dec_false factCHOQZXM6VN7L) (dec_false factBHNCQCT7773D) (dec_false fact5BTUHMTFH55T) (dec_false fact4ODX3BPMEFP7) (dec_false factRXC6HNFFIV3L) (dec_false factRCBH7BZOOJ4H) (dec_false factG5UWIE7VPUAV) (dec_false fact2YVHOXXQRQQW) (dec_false factOCV3RYVJMAJI) (dec_false fact34W4UCOMLDYI) (dec_true factQK2ZLLUVRWHW) (dec_false factGRVJJMV26EPZ) (dec_false factVDBJBKRMLSAJ) (dec_false factPCROZOHOZQRQ) (dec_false factTIH447PROJKV) (dec_false fact5PX5VPE3CKLQ) (dec_false factR3GCR3T3JXUV) (dec_false factGUFWIZUT6QDC) (dec_false factMXEST3JVYXIK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℝ)), inferInstance, ⟨factQAB264X4QQPN, factG6SCXW2T5PCV⟩, realises36⟩
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨factI5GNBP4G5G7R, factXUPB4AFOAY6Z, factFUXJLFIKGCGG, factNNADLW7VIFYW, fact5FDAQLZ7BJ5X, factP4WSJIV2UIEK, factCXXEW7527ZF2, factOBGTL4FKHPB2, fact2V4AINVTMNM4, factWA5WHHAAGN2Y, factFHV6Y2ZQM4SF, factOYTFJZRMEHEO, fact26CPVU6JKS2F, factNA7QY3QOIKYI, factM24L3BEM6FU5, factL4GMRYKS4PVP, factH6CM5L3CRLGU, factFRK6JZWKS6PV, fact2VJMUJAZU7NH, factQPDMOHL7DMT4, factWWSNVDZMFKS6, factV2C3LCCWOQ2X, factREXHSTHU23MS, factBABAVT745JPR, fact5LSZ7N5Z3JNJ, factKLUFQGYZ4ZNV, fact57ZIVGOW4GGW, factYOKNKDKCVN75, factJ7XETHY7ZDEQ, factG44J72HKSB3N, factCYEHRHENC627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false factI5GNBP4G5G7R) (dec_false factXUPB4AFOAY6Z) (dec_false factFUXJLFIKGCGG) (dec_false factNNADLW7VIFYW) (dec_false fact5FDAQLZ7BJ5X) (dec_false factP4WSJIV2UIEK) (dec_false factCXXEW7527ZF2) (dec_false factOBGTL4FKHPB2) (dec_false fact2V4AINVTMNM4) (dec_false factWA5WHHAAGN2Y) (dec_false factFHV6Y2ZQM4SF) (dec_false factOYTFJZRMEHEO) (dec_false fact26CPVU6JKS2F) (dec_false factNA7QY3QOIKYI) (dec_false factM24L3BEM6FU5) (dec_false factL4GMRYKS4PVP) (dec_false factH6CM5L3CRLGU) (dec_false factFRK6JZWKS6PV) (dec_true fact2VJMUJAZU7NH) (dec_false factQPDMOHL7DMT4) (dec_false factWWSNVDZMFKS6) (dec_false factV2C3LCCWOQ2X) (dec_true factREXHSTHU23MS) (dec_false factBABAVT745JPR) (dec_false fact5LSZ7N5Z3JNJ) (dec_false factKLUFQGYZ4ZNV) (dec_false fact57ZIVGOW4GGW) (dec_false factYOKNKDKCVN75) (dec_false factJ7XETHY7ZDEQ) (dec_false factG44J72HKSB3N) (dec_false factCYEHRHENC627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨factZDSGGNHLRZFN, fact26AQDMTHKDEX⟩, realises39⟩
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨factURPGKWQXTTZ5, factPNTONWAZ5IZF, Shared00.factRD2LWKZPXNMN, factBG7PNSGUBNBU, factICX5GMMN77RB, Shared00.fact6TMFZRS4MP5M, Shared00.factUJISQDBDASEY, Shared00.factFEZJD6TC3BH3, Shared00.factC3UVFWPJX622, Shared00.factXNI4BDASHQYA, Shared00.factMNO4JVMNHDU3, Shared00.factRTAIH6RGSK36, Shared00.factZJKTM2TPBNLG, fact7D7I6I6DNJ6N, factZ3KO5NBD3M3K, Shared00.factRUW3MRCTQLKU, Shared00.factEPABC6SDYNYJ, Shared00.factMHOGF6QBT5UG, factMKUEYGIVZH4A, Shared00.factBNRPG7PORH4Q, factQTQXCPT2GYQD, factE746LQGUDZMH, Shared00.factRCXZ3RCJDTWE, fact574URXO4VE62, factRJSJQ4HTIO4S, factQRE33GBNCGWP, Shared00.fact6IDK4KZY3736, Shared00.factQN26J42OO25E, Shared00.factFFF7VDRSPJ7H, Shared00.factTZ2JDVYCX477, Shared00.factG5ULLGVUWPSR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false factURPGKWQXTTZ5) (dec_false factPNTONWAZ5IZF) (dec_false Shared00.factRD2LWKZPXNMN) (dec_false factBG7PNSGUBNBU) (dec_false factICX5GMMN77RB) (dec_false Shared00.fact6TMFZRS4MP5M) (dec_false Shared00.factUJISQDBDASEY) (dec_false Shared00.factFEZJD6TC3BH3) (dec_false Shared00.factC3UVFWPJX622) (dec_false Shared00.factXNI4BDASHQYA) (dec_false Shared00.factMNO4JVMNHDU3) (dec_false Shared00.factRTAIH6RGSK36) (dec_false Shared00.factZJKTM2TPBNLG) (dec_false fact7D7I6I6DNJ6N) (dec_false factZ3KO5NBD3M3K) (dec_false Shared00.factRUW3MRCTQLKU) (dec_false Shared00.factEPABC6SDYNYJ) (dec_false Shared00.factMHOGF6QBT5UG) (dec_false factMKUEYGIVZH4A) (dec_false Shared00.factBNRPG7PORH4Q) (dec_false factQTQXCPT2GYQD) (dec_false factE746LQGUDZMH) (dec_false Shared00.factRCXZ3RCJDTWE) (dec_false fact574URXO4VE62) (dec_false factRJSJQ4HTIO4S) (dec_false factQRE33GBNCGWP) (dec_false Shared00.fact6IDK4KZY3736) (dec_false Shared00.factQN26J42OO25E) (dec_false Shared00.factFFF7VDRSPJ7H) (dec_true Shared00.factTZ2JDVYCX477) (dec_true Shared00.factG5ULLGVUWPSR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨Shared00.factG3U4FCAKHE2L, Shared00.factOBYQZQWQLL7Y⟩, realises57⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨factHUMQLRNJTXGK, factD7HVZHU4CWSU, factZCCNOHOJUTCG, factCBIFJYKE2OYA, factYJ4GAQAH6GPL, factQKIWR3RRHXG4, factDUIBJWOURYAC, factZKHSND2G7TVM, fact3NC3BGGT6S5C, factAG5FFSRGJDG2, fact4IA33KY2AFM6, factJ2W6UNCKJGIH, factQE4R4AZJSSUZ, fact2W5ID2R5RWXE, factCRQTNCK4YAZK, factGYICNWK7EC5J, factE3CEF6TJ37ER, factVDQVR7TKTWUQ, factP6FHYKOZ3B3N, factFHN5LX2ITA2D, factE5W2KNY5LQYB, factREXKGOFRX62Z, factHYLPEX5KRTGG, factFMLT2NYGNHFV, factZNEGXTAIVX4R, factG7TQ3CJ2KXT3, factBWRA66SDUPFU, factOWYYHTHDTH3T, factVW6EWPBP5HRA, factNVA4QMALXP6B, factDQBSDMRTH6YF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false factHUMQLRNJTXGK) (dec_false factD7HVZHU4CWSU) (dec_false factZCCNOHOJUTCG) (dec_false factCBIFJYKE2OYA) (dec_false factYJ4GAQAH6GPL) (dec_false factQKIWR3RRHXG4) (dec_false factDUIBJWOURYAC) (dec_false factZKHSND2G7TVM) (dec_false fact3NC3BGGT6S5C) (dec_false factAG5FFSRGJDG2) (dec_false fact4IA33KY2AFM6) (dec_false factJ2W6UNCKJGIH) (dec_false factQE4R4AZJSSUZ) (dec_false fact2W5ID2R5RWXE) (dec_false factCRQTNCK4YAZK) (dec_false factGYICNWK7EC5J) (dec_false factE3CEF6TJ37ER) (dec_true factVDQVR7TKTWUQ) (dec_false factP6FHYKOZ3B3N) (dec_false factFHN5LX2ITA2D) (dec_false factE5W2KNY5LQYB) (dec_false factREXKGOFRX62Z) (dec_false factHYLPEX5KRTGG) (dec_false factFMLT2NYGNHFV) (dec_false factZNEGXTAIVX4R) (dec_false factG7TQ3CJ2KXT3) (dec_false factBWRA66SDUPFU) (dec_false factOWYYHTHDTH3T) (dec_true factVW6EWPBP5HRA) (dec_true factNVA4QMALXP6B) (dec_true factDQBSDMRTH6YF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨factCUPCCMZPIUVT, fact2376WQN34J7X⟩, realises71⟩
-- 0000000000000000000000100000111: sum(plane, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := ⟨factCTOAVEXXESEQ, factRRDQNFPGUYXH, Shared00.factMGJTY4F2PX2X, factEGBSHSHWCDCN, factX2SZIUXKZQLX, Shared00.factQQ276JJBS532, Shared00.factUNLCIYSJ6Y4Z, Shared00.factIUHVEDLEUPW3, Shared00.fact355GSKBK4PH4, Shared00.factH2PWUBXVKHZV, Shared00.fact7LKEJ6ZS5KO7, Shared00.factEUESS2AASQJX, Shared00.factGZ2TTQA2KYEZ, fact57GFI6JXM2QU, fact7DPVGKFH575C, Shared00.factI66T5RWPJWRR, Shared00.factKPW5AP4NSU47, Shared00.factSWUW4DQ2GJXE, factMMLUMA5QJ3KF, factYNGTK4JXW52R, factLP4LT3NB4FOQ, factC6L5FMWJPCLX, Shared00.factTG23NFSBMEKS, factCLPG6MZIDBNO, factXW56DJVSINBQ, factKUNRQO6QGEPQ, Shared00.factQOVX2UQPG4E7, Shared00.factQPWQKW6BUF3E, Shared00.factLRHDCPJS6NAU, Shared00.factIFKJQF3PMBD3, Shared00.factQOZM6K2NOLJ3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  Core.mk_realises 1883242496 (dec_false factCTOAVEXXESEQ) (dec_false factRRDQNFPGUYXH) (dec_false Shared00.factMGJTY4F2PX2X) (dec_false factEGBSHSHWCDCN) (dec_false factX2SZIUXKZQLX) (dec_false Shared00.factQQ276JJBS532) (dec_false Shared00.factUNLCIYSJ6Y4Z) (dec_false Shared00.factIUHVEDLEUPW3) (dec_false Shared00.fact355GSKBK4PH4) (dec_false Shared00.factH2PWUBXVKHZV) (dec_false Shared00.fact7LKEJ6ZS5KO7) (dec_false Shared00.factEUESS2AASQJX) (dec_false Shared00.factGZ2TTQA2KYEZ) (dec_false fact57GFI6JXM2QU) (dec_false fact7DPVGKFH575C) (dec_false Shared00.factI66T5RWPJWRR) (dec_false Shared00.factKPW5AP4NSU47) (dec_false Shared00.factSWUW4DQ2GJXE) (dec_false factMMLUMA5QJ3KF) (dec_false factYNGTK4JXW52R) (dec_false factLP4LT3NB4FOQ) (dec_false factC6L5FMWJPCLX) (dec_true Shared00.factTG23NFSBMEKS) (dec_false factCLPG6MZIDBNO) (dec_false factXW56DJVSINBQ) (dec_false factKUNRQO6QGEPQ) (dec_false Shared00.factQOVX2UQPG4E7) (dec_false Shared00.factQPWQKW6BUF3E) (dec_true Shared00.factLRHDCPJS6NAU) (dec_true Shared00.factIFKJQF3PMBD3) (dec_true Shared00.factQOZM6K2NOLJ3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨Shared00.factEODVB5EGJHER, Shared00.factQSLQPGL32M4O⟩, realises86⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨Shared00.factF4YMEKSYAMWQ, Shared00.factF72HWDNH7W2H, Shared00.factWFTOG5D357EH, factQ37WE4PW5HBY, factGTMLJVOFTJBV, Shared00.fact4XY733D32DX7, Shared00.factSCNYMSIE4XSE, Shared00.factJRZPCDVYLCUD, Shared00.factTE4NH2KK2RRP, Shared00.factSJBSB3CXBIAE, Shared00.factF5MBDYK5N6Z5, Shared00.factSIIB7Z2GP5K7, Shared00.factHSTKY2DQUJTZ, factOBWWGMJRL6MS, Shared00.fact54SHYOWJJOZE, Shared00.factSONJCEYCTYS7, Shared00.factDK4HSJALCKVC, Shared00.factFETKBAD3354F, Shared00.factDOMPDCAX5SAO, Shared00.factTUWJNP6NBKS3, factOC2PPBPZEAI3, factG4UHKKAE3366, factC3UIV6RHLGWH, factWTFETYRCBHTB, Shared00.factFGUKISERWQOX, factA2D2SVWFYRSO, Shared00.factIBCYRCEP7Y4L, Shared00.factSVMP3CPFYO6I, Shared00.factIRW7MICXJ34S, Shared00.factVIBGQRQE7FC7, Shared00.factDIHK45WLBMH5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true Shared00.factF4YMEKSYAMWQ) (dec_false Shared00.factF72HWDNH7W2H) (dec_false Shared00.factWFTOG5D357EH) (dec_false factQ37WE4PW5HBY) (dec_false factGTMLJVOFTJBV) (dec_false Shared00.fact4XY733D32DX7) (dec_false Shared00.factSCNYMSIE4XSE) (dec_false Shared00.factJRZPCDVYLCUD) (dec_false Shared00.factTE4NH2KK2RRP) (dec_false Shared00.factSJBSB3CXBIAE) (dec_false Shared00.factF5MBDYK5N6Z5) (dec_false Shared00.factSIIB7Z2GP5K7) (dec_true Shared00.factHSTKY2DQUJTZ) (dec_false factOBWWGMJRL6MS) (dec_false Shared00.fact54SHYOWJJOZE) (dec_false Shared00.factSONJCEYCTYS7) (dec_false Shared00.factDK4HSJALCKVC) (dec_true Shared00.factFETKBAD3354F) (dec_false Shared00.factDOMPDCAX5SAO) (dec_false Shared00.factTUWJNP6NBKS3) (dec_false factOC2PPBPZEAI3) (dec_false factG4UHKKAE3366) (dec_false factC3UIV6RHLGWH) (dec_false factWTFETYRCBHTB) (dec_false Shared00.factFGUKISERWQOX) (dec_false factA2D2SVWFYRSO) (dec_false Shared00.factIBCYRCEP7Y4L) (dec_true Shared00.factSVMP3CPFYO6I) (dec_true Shared00.factIRW7MICXJ34S) (dec_true Shared00.factVIBGQRQE7FC7) (dec_true Shared00.factDIHK45WLBMH5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨Shared00.fact77HVQH2P7HGV, Shared00.factHF3QPKAZA6Z5⟩, realises109⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact42L3X3TKF3CA, factA4Q6JOPSKNTD, factLZO3UWKPCUFX, factVRGQA5BNPZV7, factRLT2BUMY2L57, factR5VAYZ3S5IO3, factO3EEZQMTELK2, factTTCS3Z3PQ5P2, factOW3KERCVNULU, factZCF5GPWQMGPA, factP6XLG6AY2RMC, fact3CCW52MWFVXR, factRE6EPUFIVPVD, factFPH5M665CWLA, fact3IZZROKR5752, factPZPWUSNADHXN, factTE2663VBI2LS, factQTUQY657XS5Z, factXNPMZ4IIUF3U, factL4K3JHLOHFGY, factOXPPVCCRMHXM, factTCKJKNHY57JJ, factBESJTGL6KJFZ, factFXVMBYOCS67S, factDM22IRT25UHP, fact6BSB7QWHGFGE, factKTCS4SRHFEWD, factQMGGELWQUAIP, factORYBFNU2WLII, factNZVBYYRP7AFY, factTADLTUXATBJS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact42L3X3TKF3CA) (dec_false factA4Q6JOPSKNTD) (dec_false factLZO3UWKPCUFX) (dec_false factVRGQA5BNPZV7) (dec_false factRLT2BUMY2L57) (dec_false factR5VAYZ3S5IO3) (dec_false factO3EEZQMTELK2) (dec_false factTTCS3Z3PQ5P2) (dec_false factOW3KERCVNULU) (dec_false factZCF5GPWQMGPA) (dec_false factP6XLG6AY2RMC) (dec_false fact3CCW52MWFVXR) (dec_true factRE6EPUFIVPVD) (dec_false factFPH5M665CWLA) (dec_false fact3IZZROKR5752) (dec_false factPZPWUSNADHXN) (dec_true factTE2663VBI2LS) (dec_true factQTUQY657XS5Z) (dec_false factXNPMZ4IIUF3U) (dec_false factL4K3JHLOHFGY) (dec_false factOXPPVCCRMHXM) (dec_false factTCKJKNHY57JJ) (dec_true factBESJTGL6KJFZ) (dec_false factFXVMBYOCS67S) (dec_false factDM22IRT25UHP) (dec_false fact6BSB7QWHGFGE) (dec_false factKTCS4SRHFEWD) (dec_true factQMGGELWQUAIP) (dec_true factORYBFNU2WLII) (dec_true factNZVBYYRP7AFY) (dec_true factTADLTUXATBJS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨factWI6GAZBUUVNF, factSRGTHYW7BOZ4⟩, realises143⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨factOE254X4QNITP, factTAZYEYB5LFBA, Shared00.factGFGXRC4MRNXK, factYAOSRWYQUUXT, fact2JO722YR4TCB, Shared00.factISVC4XO4VBWO, Shared00.factS4OBOQEM2OVT, Shared00.factTCLXWEIQA5DP, Shared00.fact7VW5BB4CLONU, Shared00.factMCZ3DICGKBLH, Shared00.fact3WQFXRKTFK6X, Shared00.factBMZKZEBDYW3I, Shared00.factNMJ6GXLYSSPB, fact7ML3GP3QPTMI, factWDHBUGOVTLNH, Shared00.factLZ5UCB5GGX7U, Shared00.factKQU4LYRRJAWE, Shared00.factABVI3O6SIS34, factYFN2HRMDUWZE, factLKTQI3OLMHRU, factX537SNJFYYUL, fact5RSA7V45KLIE, Shared00.factJOS2YPWQDQNK, factV6VUPUDZ3X5A, factYJ7OXJYMA3AQ, Shared00.factVJZAVCMEOAEP, Shared00.factDYG7ZVWLMZEB, Shared00.fact4KCRV7KAWBAH, Shared00.fact3FDGMGSB2TZI, Shared00.factGTQSZAQKKRBM, Shared00.factQMSLZ4RO6LPQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false factOE254X4QNITP) (dec_false factTAZYEYB5LFBA) (dec_false Shared00.factGFGXRC4MRNXK) (dec_false factYAOSRWYQUUXT) (dec_false fact2JO722YR4TCB) (dec_false Shared00.factISVC4XO4VBWO) (dec_false Shared00.factS4OBOQEM2OVT) (dec_false Shared00.factTCLXWEIQA5DP) (dec_false Shared00.fact7VW5BB4CLONU) (dec_false Shared00.factMCZ3DICGKBLH) (dec_false Shared00.fact3WQFXRKTFK6X) (dec_false Shared00.factBMZKZEBDYW3I) (dec_true Shared00.factNMJ6GXLYSSPB) (dec_false fact7ML3GP3QPTMI) (dec_false factWDHBUGOVTLNH) (dec_true Shared00.factLZ5UCB5GGX7U) (dec_true Shared00.factKQU4LYRRJAWE) (dec_true Shared00.factABVI3O6SIS34) (dec_false factYFN2HRMDUWZE) (dec_false factLKTQI3OLMHRU) (dec_false factX537SNJFYYUL) (dec_false fact5RSA7V45KLIE) (dec_true Shared00.factJOS2YPWQDQNK) (dec_false factV6VUPUDZ3X5A) (dec_false factYJ7OXJYMA3AQ) (dec_false Shared00.factVJZAVCMEOAEP) (dec_false Shared00.factDYG7ZVWLMZEB) (dec_true Shared00.fact4KCRV7KAWBAH) (dec_true Shared00.fact3FDGMGSB2TZI) (dec_true Shared00.factGTQSZAQKKRBM) (dec_true Shared00.factQMSLZ4RO6LPQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared00.factOYI6V5VQQND7, Shared00.factKZ7SWXWPODSH⟩, realises144⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared00.fact7IOEVKABKI3D, Shared00.fact4KY3B2TUSJY7, Shared00.factBAXPULWZJPXK, factM35NSLEKYFDJ, fact2DLSVGBFGUA4, Shared00.factE5O74DQ6ZXEW, Shared00.factSBM5QDAJRNIY, Shared00.fact53BZCRRL74LC, Shared00.factQXCBVKXH47MD, Shared00.factS7TSYJ6LNJIU, Shared00.factUJDPTQDS4S74, Shared00.factYXUGHMYWRI77, Shared00.factYNCBYVREKFPJ, Shared00.fact5BF4YIWU5KYP, Shared00.factOKAXLSZNSLYC, Shared00.factZDGZINGKFVX6, Shared00.factK6TBV6VPJPSI, Shared00.factTEVRI4M5X6D6, Shared00.factK6VRVHNZ5WVX, Shared00.factG3RFBMITES34, Shared00.fact3YBNUIIUYUH2, Shared00.factO3ML7JGPAGWD, Shared00.factWA4Q7P5DOF7M, Shared00.factUGFSLWTW37TR, Shared00.fact5L5GDQRN34BW, Shared00.factHX7DJF3KQS3K, Shared00.fact34FNPVYI4EDS, Shared00.fact4GQDWPDDYQYM, Shared00.fact7LX3FDBDA6J2, Shared00.factFSQKY2ONKWHO, Shared00.factWDQNWTA3PCSZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared00.fact7IOEVKABKI3D) (dec_true Shared00.fact4KY3B2TUSJY7) (dec_true Shared00.factBAXPULWZJPXK) (dec_false factM35NSLEKYFDJ) (dec_false fact2DLSVGBFGUA4) (dec_false Shared00.factE5O74DQ6ZXEW) (dec_false Shared00.factSBM5QDAJRNIY) (dec_false Shared00.fact53BZCRRL74LC) (dec_false Shared00.factQXCBVKXH47MD) (dec_false Shared00.factS7TSYJ6LNJIU) (dec_false Shared00.factUJDPTQDS4S74) (dec_false Shared00.factYXUGHMYWRI77) (dec_true Shared00.factYNCBYVREKFPJ) (dec_false Shared00.fact5BF4YIWU5KYP) (dec_false Shared00.factOKAXLSZNSLYC) (dec_true Shared00.factZDGZINGKFVX6) (dec_true Shared00.factK6TBV6VPJPSI) (dec_true Shared00.factTEVRI4M5X6D6) (dec_false Shared00.factK6VRVHNZ5WVX) (dec_false Shared00.factG3RFBMITES34) (dec_true Shared00.fact3YBNUIIUYUH2) (dec_true Shared00.factO3ML7JGPAGWD) (dec_true Shared00.factWA4Q7P5DOF7M) (dec_true Shared00.factUGFSLWTW37TR) (dec_false Shared00.fact5L5GDQRN34BW) (dec_false Shared00.factHX7DJF3KQS3K) (dec_false Shared00.fact34FNPVYI4EDS) (dec_true Shared00.fact4GQDWPDDYQYM) (dec_true Shared00.fact7LX3FDBDA6J2) (dec_true Shared00.factFSQKY2ONKWHO) (dec_true Shared00.factWDQNWTA3PCSZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared00.factKXM4P5V2OUKI, Shared00.factTGINRJEPPBZW⟩, realises153⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared00.factS4LGU2DRFLIA, Shared00.factAFQNB75WNNXD, Shared00.factMXZWGAOPM7Z6, factW66JCCXZ4NXA, factD4TXN4YTBWLV, Shared00.fact7IVDMND56V3Z, Shared00.factV37E7SMVNWYK, Shared00.factE2CNKZ7YCZ4Q, Shared00.fact62JPNCBVRHQM, Shared00.factLZJEORGIEESC, Shared00.fact2ITWKRYHGREN, Shared00.fact525DNL55A5AQ, Shared00.fact3KRTAGDIALHW, Shared00.factKUOPZWI4E7GA, Shared00.factIVXFGWZB3ELY, Shared00.fact4WUNBJAIIFDP, Shared00.fact2EQETW5VIBJO, Shared00.factC36UFTQHDI3D, Shared00.factN7EF5XARPYFI, Shared00.factJWK5HB6SLX2M, Shared00.factEMRU5SGVZJPA, factP6UGMGSTBWJO, Shared00.factUN2MJVDYFL6M, factV3HTXN5P3LTO, Shared00.factGFZSDJJIK2FV, Shared00.fact3J46DJHMDNEY, Shared00.factCXLT2KSOIZ5H, Shared00.factDQ6VXZR7LGYD, Shared00.factA3VAMV4VKWC2, Shared00.factNRKZDHSKALHY, Shared00.factQERQMLTT6EXC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared00.factS4LGU2DRFLIA) (dec_true Shared00.factAFQNB75WNNXD) (dec_true Shared00.factMXZWGAOPM7Z6) (dec_false factW66JCCXZ4NXA) (dec_false factD4TXN4YTBWLV) (dec_false Shared00.fact7IVDMND56V3Z) (dec_false Shared00.factV37E7SMVNWYK) (dec_false Shared00.factE2CNKZ7YCZ4Q) (dec_false Shared00.fact62JPNCBVRHQM) (dec_false Shared00.factLZJEORGIEESC) (dec_false Shared00.fact2ITWKRYHGREN) (dec_false Shared00.fact525DNL55A5AQ) (dec_true Shared00.fact3KRTAGDIALHW) (dec_true Shared00.factKUOPZWI4E7GA) (dec_true Shared00.factIVXFGWZB3ELY) (dec_true Shared00.fact4WUNBJAIIFDP) (dec_true Shared00.fact2EQETW5VIBJO) (dec_true Shared00.factC36UFTQHDI3D) (dec_false Shared00.factN7EF5XARPYFI) (dec_false Shared00.factJWK5HB6SLX2M) (dec_false Shared00.factEMRU5SGVZJPA) (dec_false factP6UGMGSTBWJO) (dec_false Shared00.factUN2MJVDYFL6M) (dec_false factV3HTXN5P3LTO) (dec_false Shared00.factGFZSDJJIK2FV) (dec_true Shared00.fact3J46DJHMDNEY) (dec_true Shared00.factCXLT2KSOIZ5H) (dec_true Shared00.factDQ6VXZR7LGYD) (dec_true Shared00.factA3VAMV4VKWC2) (dec_true Shared00.factNRKZDHSKALHY) (dec_true Shared00.factQERQMLTT6EXC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared00.factDRIPGJVWVZKG, Shared00.factT7JRU7IEPCOS⟩, realises165⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared00.factGL3NJRTX2I7V, Shared00.factNJHBFIV6BQT5, Shared00.fact7DCE5OJAYXNO, factSJEYPGKNOHFR, factRIEBPXCT4ANL, Shared00.factDQMQPY6ZDENH, Shared00.factNL6WZINCSBOQ, Shared00.fact5NAPMU2TGSHO, Shared00.factPSEDOHEBRWAM, Shared00.fact42CRUXESDCYZ, Shared00.factYQUULD2MIZOO, Shared00.fact6YMX73T23BJ4, Shared00.factELSCXGGM4ND5, fact76ZQ45LKNPGV, Shared00.factPSYBIFCRYUXC, Shared00.factORBRTPO755C3, Shared00.factR2WCL74NM3XT, Shared00.factEFEUQ6U46UPG, Shared00.factMT4LNVY7BDJQ, Shared00.factFH3OWNN27C3T, Shared00.fact2DAQQPSB2EQA, Shared00.factMZ2LXXFHRAEG, Shared00.factQAHQQ64WXGSH, Shared00.factUYZNWAUJWACQ, Shared00.fact35ERTFUR3A7U, Shared00.factMJN5IHBHX6WV, Shared00.fact3HSLZOPX4KLE, Shared00.factOL5GHQGFV5EW, Shared00.factSER6WPROXDCR, Shared00.factEHKAO3LN3XCQ, Shared00.factJ25XQY3ORFHA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared00.factGL3NJRTX2I7V) (dec_true Shared00.factNJHBFIV6BQT5) (dec_true Shared00.fact7DCE5OJAYXNO) (dec_false factSJEYPGKNOHFR) (dec_false factRIEBPXCT4ANL) (dec_false Shared00.factDQMQPY6ZDENH) (dec_false Shared00.factNL6WZINCSBOQ) (dec_false Shared00.fact5NAPMU2TGSHO) (dec_false Shared00.factPSEDOHEBRWAM) (dec_false Shared00.fact42CRUXESDCYZ) (dec_false Shared00.factYQUULD2MIZOO) (dec_false Shared00.fact6YMX73T23BJ4) (dec_true Shared00.factELSCXGGM4ND5) (dec_true fact76ZQ45LKNPGV) (dec_false Shared00.factPSYBIFCRYUXC) (dec_false Shared00.factORBRTPO755C3) (dec_true Shared00.factR2WCL74NM3XT) (dec_true Shared00.factEFEUQ6U46UPG) (dec_false Shared00.factMT4LNVY7BDJQ) (dec_false Shared00.factFH3OWNN27C3T) (dec_true Shared00.fact2DAQQPSB2EQA) (dec_true Shared00.factMZ2LXXFHRAEG) (dec_true Shared00.factQAHQQ64WXGSH) (dec_true Shared00.factUYZNWAUJWACQ) (dec_false Shared00.fact35ERTFUR3A7U) (dec_true Shared00.factMJN5IHBHX6WV) (dec_true Shared00.fact3HSLZOPX4KLE) (dec_true Shared00.factOL5GHQGFV5EW) (dec_true Shared00.factSER6WPROXDCR) (dec_true Shared00.factEHKAO3LN3XCQ) (dec_true Shared00.factJ25XQY3ORFHA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared00.factEBUKQLY4W6LC, Shared00.factYCIQSXHZHR55⟩, realises184⟩
-- 0010000000001000110000000011111: sum(real-line, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) := ⟨fact7GF7UQG3ZHNX, factLDUNKILK4NF7, factNILAY23L5BX7, factKUEXLLJPAJT2, factB2QHS3EDP347, factYIUKWYVOAGG4, factX2NN4F3FV54R, factWNZQVFFJPVIN, fact2MJSFZYIFZ2Z, factF4PRI45VPY3S, factQGVG3OBVLK2Y, fact36ANOJKKF75Z, factYPQ3RNHRI575, factCOVWYPVS6YOE, factA4K4GZOTK47R, factAC4CUZ4FDFEC, factNR7GT7TIUJLI, factSAGSD6H5C7LF, fact7Y4ZZ6YU7JCN, factZYWTR3HXL3JV, factS6H6QRJAKI27, factCISZGZAMZ6IW, factSJEE3DHODJ5K, factB45KF3XJI7IV, factJ2KPHGYDIKRS, factES4MFY35CTJW, factV2EELQVCQP7E, fact3BJKMZNZQFYL, factN2P3JR6Q2T3G, fact3MQHWSJRXJTZ, fact4PYNEL6B63HC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((ℝ) ⊕ (unitInterval)) = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  Core.mk_realises 2080575492 (dec_false fact7GF7UQG3ZHNX) (dec_false factLDUNKILK4NF7) (dec_true factNILAY23L5BX7) (dec_false factKUEXLLJPAJT2) (dec_false factB2QHS3EDP347) (dec_false factYIUKWYVOAGG4) (dec_false factX2NN4F3FV54R) (dec_false factWNZQVFFJPVIN) (dec_false fact2MJSFZYIFZ2Z) (dec_false factF4PRI45VPY3S) (dec_false factQGVG3OBVLK2Y) (dec_false fact36ANOJKKF75Z) (dec_true factYPQ3RNHRI575) (dec_false factCOVWYPVS6YOE) (dec_false factA4K4GZOTK47R) (dec_false factAC4CUZ4FDFEC) (dec_true factNR7GT7TIUJLI) (dec_true factSAGSD6H5C7LF) (dec_false fact7Y4ZZ6YU7JCN) (dec_false factZYWTR3HXL3JV) (dec_false factS6H6QRJAKI27) (dec_false factCISZGZAMZ6IW) (dec_false factSJEE3DHODJ5K) (dec_false factB45KF3XJI7IV) (dec_false factJ2KPHGYDIKRS) (dec_false factES4MFY35CTJW) (dec_true factV2EELQVCQP7E) (dec_true fact3BJKMZNZQFYL) (dec_true factN2P3JR6Q2T3G) (dec_true fact3MQHWSJRXJTZ) (dec_true fact4PYNEL6B63HC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (unitInterval)), inferInstance, ⟨factWKT525DSKIC6, factBSIQDNQHE2JU⟩, realises211⟩
-- 0000000000001000110000100011111: sum(real-line, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) := ⟨factFL54TA4FTUN6, factH7TPB6KVTITK, fact6ULEZEQU5SPS, factTC5FUHHEUWPK, factQD4N72VY7ELW, factZG2HEPFHRUZ4, factQRPXLLZ2NZPH, factGCRAPDUSI5H7, factDM6ZIWCPJHCH, factVK2SGFRJSF5W, factIW2JT3VK3QOG, fact5LH5F2OUZFPE, factVH4B4EDE6S6Y, factHJHIFMOH6XPX, factHIOWDALSY2BY, factK7MAHHAU2LN7, factGAYAHDSOJ24Q, factD5EHMB4DQ6BO, factREET37KQJBS5, factXFU35DABTGGY, factGDNTMP5CAC6S, factIGBRUOO3WMXN, factHKICYE7VQERO, factERLQJCWO4OHC, factC3LUQYV4VLYL, factLUJ7IHIDHZ4N, factOR5MF4OMSR7L, factQ4OVHSU4P3UW, factCE4MWLLTPMZB, factFRNICHW3OF3B, factEW6S347LYPM3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  Core.mk_realises 2084769792 (dec_false factFL54TA4FTUN6) (dec_false factH7TPB6KVTITK) (dec_false fact6ULEZEQU5SPS) (dec_false factTC5FUHHEUWPK) (dec_false factQD4N72VY7ELW) (dec_false factZG2HEPFHRUZ4) (dec_false factQRPXLLZ2NZPH) (dec_false factGCRAPDUSI5H7) (dec_false factDM6ZIWCPJHCH) (dec_false factVK2SGFRJSF5W) (dec_false factIW2JT3VK3QOG) (dec_false fact5LH5F2OUZFPE) (dec_true factVH4B4EDE6S6Y) (dec_false factHJHIFMOH6XPX) (dec_false factHIOWDALSY2BY) (dec_false factK7MAHHAU2LN7) (dec_true factGAYAHDSOJ24Q) (dec_true factD5EHMB4DQ6BO) (dec_false factREET37KQJBS5) (dec_false factXFU35DABTGGY) (dec_false factGDNTMP5CAC6S) (dec_false factIGBRUOO3WMXN) (dec_true factHKICYE7VQERO) (dec_false factERLQJCWO4OHC) (dec_false factC3LUQYV4VLYL) (dec_false factLUJ7IHIDHZ4N) (dec_true factOR5MF4OMSR7L) (dec_true factQ4OVHSU4P3UW) (dec_true factCE4MWLLTPMZB) (dec_true factFRNICHW3OF3B) (dec_true factEW6S347LYPM3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨factWM5PJFDCFOQA, fact5F43TCTFPFUP⟩, realises212⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
