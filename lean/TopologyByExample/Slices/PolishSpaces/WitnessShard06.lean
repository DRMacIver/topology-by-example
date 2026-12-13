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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic3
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev spLG7FP57LJJ75 := (ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev spDXB3NIHWYP5T := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev spMIVJPFVG5VLZ := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev spAN7OP6RB6C4Q := (TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev spSRLWX32YKHB2 := (TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev spZDQ4CRBB6W4K := ((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spL7KFNGN5ZUHF := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)
private noncomputable abbrev spVAYGRWST5VNA := (ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spVNZPP2FPNA6F := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)
private noncomputable abbrev spLH6HQIWPVVLJ := (ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spTFPNQILAA6XA := (ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev spNUYWUXHWCV6D := (TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp33UQL6MI6PO3 := (ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev spNDO3TUWCADCI := (ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h2 : Nonempty (ℕ → Bool) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOGHLBUZQ2OKC : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h5 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h8 : Nonempty (ℕ → ℕ) := inferInstance
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQCNIAT7XBREJ : Nonempty TopologyByExample.RSWSpace := by
  have h10 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWP6E54LQFLPO : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h9 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  let : Nonempty (ℕ → ℕ) := h9
  have h11 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  let : Nonempty TopologyByExample.RSWSpace := h11
  have h7 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL33SWMCO7FA7 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := by
  have h6 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h6
  have h12 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h12
  have h4 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := inferInstance
  exact h4
private theorem factXTEGPJYDNUKV : ¬(PreconnectedSpace (spLG7FP57LJJ75)) :=
  have _h3 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h13 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := conditionL33SWMCO7FA7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factWK24WR63DACO : ¬(TopologyByExample.PathPreconnectedSpace (spLG7FP57LJJ75)) :=
  have _h16 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h17 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := conditionL33SWMCO7FA7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factYS46KDRATZ5D : ¬(LocallyConnectedSpace (spLG7FP57LJJ75)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factFOXWRY3IMZT5 : ¬(TopologyByExample.BiconnectedSpace (spLG7FP57LJJ75)) :=
  propLogicHSOW4744KAQM _ _ factXTEGPJYDNUKV (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spLG7FP57LJJ75)))
private theorem factQGEY6D3HDYC6 : ¬(TopologyByExample.HasCountableDispersionSet (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factEDDTSW3ZLKEU («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factR6TNARJW32XX : ¬(TopologyByExample.HasDispersionPoint (spLG7FP57LJJ75)) :=
  propLogicBTI3WTX5LYSO _ _ factQGEY6D3HDYC6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spLG7FP57LJJ75)))
private theorem factV4IP6XRLIUEB : TopologyByExample.TotallyPathDisconnectedSpace (spLG7FP57LJJ75) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJENTAEOU43NR Shared00.factFSY2CLDEER5N («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factWTW7E6WCNLTT : ¬(TotallyDisconnectedSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factOOSHSOGAQGEG («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact77IYQZNXDJJV : ¬(TotallySeparatedSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.fact3A4H3KY5W7ZM («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factUSLQ7FFIBJ5V : ¬(ZeroDimensionalSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factKCWPL3PBPG5M («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factIOZFPNDZNNIH : ¬(TopologyByExample.ScatteredSpace (spLG7FP57LJJ75)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact5VVYYBXM3BT4 : ¬(DiscreteTopology (spLG7FP57LJJ75)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact7PG4HNAKIMXN : TopologyByExample.PunctiformSpace (spLG7FP57LJJ75) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factY2RQGTUFGCS6 Shared00.factALSBLRHXJBDS («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact4NABCKBA4LYP : ¬(ContractibleSpace (spLG7FP57LJJ75)) :=
  propLogicHSOW4744KAQM _ _ factWK24WR63DACO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spLG7FP57LJJ75)))
private theorem factKDBMNH4UXW5V : ¬(TopologyByExample.FixedPointProperty (spLG7FP57LJJ75)) :=
  propLogicBTI3WTX5LYSO _ _ factXTEGPJYDNUKV (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spLG7FP57LJJ75)))
private theorem factCGIF6DCUQQ26 : ¬(CompactSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factAAXOKE3GGIHM («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factUZKXP4Z4CV63 : ¬(LocallyCompactSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factE7QHGLQ6EYLI («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factCIKBTIRVBRUX : ¬(SigmaCompactSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factGPTJ53GEFDM7 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factOVDWFKIE2E5B : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLG7FP57LJJ75)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact6Z6VO3NXUHVN : ¬(TopologyByExample.HasIsolatedPoint (spLG7FP57LJJ75)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared00.fact3U4CR55TYHCD Shared00.factOJQPSDCIGBVK («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factAVSTI7LUHPR2 : ¬(TopologyByExample.HomogeneousSpace (spLG7FP57LJJ75)) :=
  have _h56 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h57 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := conditionL33SWMCO7FA7
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factOOSHSOGAQGEG («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact6WPARIAUUQ22 : ¬(TopologyByExample.BihomogeneousSpace (spLG7FP57LJJ75)) :=
  propLogicHSOW4744KAQM _ _ factAVSTI7LUHPR2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLG7FP57LJJ75)))
private theorem factVYSDDCXCRESW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLG7FP57LJJ75)) :=
  propLogicOS6FTT4AAFGD _ _ _ _ _ _ _ _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.fact2D4FSQLXO667 Shared00.factTTOL2UZI6OBG Shared00.factZNGKZPI3BCHQ Shared00.factLRLFGTJ7NSVU («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factOSLP45A4KV5J : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLG7FP57LJJ75)) :=
  propLogicHSOW4744KAQM _ _ fact6WPARIAUUQ22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLG7FP57LJJ75)))
private theorem factXZ3LFDKISARE : ¬(TopologyByExample.RigidSpace (spLG7FP57LJJ75)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factSYJNWVFIYSMM : SecondCountableTopology (spLG7FP57LJJ75) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.factK4TWEV5PQQ5Q («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factIIYFUSJAXLN5 : ¬(TopologyByExample.EmbeddableInRealLine (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factIYVGGTTHT34O («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGBGQRTRGHU7Z : ¬(∃ o : LinearOrder (spLG7FP57LJJ75), @OrderTopology (spLG7FP57LJJ75) _ o.toPreorder) := by
  have h72 : (SecondCountableTopology (spLG7FP57LJJ75)) → (∃ o : LinearOrder (spLG7FP57LJJ75), @OrderTopology (spLG7FP57LJJ75) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spLG7FP57LJJ75)) := by
    clear * -
    let X : Type _ := spLG7FP57LJJ75
    intro h1 h2
    let : SecondCountableTopology (spLG7FP57LJJ75) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spLG7FP57LJJ75))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spLG7FP57LJJ75))
  have h67 : ¬(∃ o : LinearOrder (spLG7FP57LJJ75), @OrderTopology (spLG7FP57LJJ75) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spLG7FP57LJJ75)) (∃ o : LinearOrder (spLG7FP57LJJ75), @OrderTopology (spLG7FP57LJJ75) _ o.toPreorder) (SecondCountableTopology (spLG7FP57LJJ75)) factSYJNWVFIYSMM factIIYFUSJAXLN5 h72
  exact h67
private theorem factRJVK2FZHWWSZ : ¬(TopologyByExample.DimAtMostOneSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.fact2WVLIMP3LBLO («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factIBJJBE3DSAEQ : ¬(TopologyByExample.FiniteDimensionalSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factC2RMEA63NLCB («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factUH4KWSKQT7HV : ¬(TopologyByExample.CountableDimensionalSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factI4C2XO7I2YG3 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factQCNNOGJMYPH4 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spLG7FP57LJJ75)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.fact27OHZLBMM5D6 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factALK2CKGTWJBN : TopologicalSpace.IsCompletelyMetrizableSpace (spLG7FP57LJJ75) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factHAUJ7GCNMU5Q («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factTCEVJ4D7V6YY : TopologicalSpace.SeparableSpace (spLG7FP57LJJ75) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.fact2D4FSQLXO667 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h89 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h89
  have h88 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h89
    exact (inferInstance))
  exact h88
private theorem factDC5LFWUXYSWT : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h87 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h90 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL2R646VZEX5J : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h93 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h93
  have h92 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMQBCPGBLNGCM : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h95 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h95
private theorem factSW3SQZ2IF5XC : ¬(PreconnectedSpace (spZDQ4CRBB6W4K)) :=
  have _h94 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h96 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6X4LPGK4BAIJ _ _ _ factDC5LFWUXYSWT («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3F4C65CXRAHC : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h100 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h101 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factBYAEXFD2DHEY : ¬(TopologyByExample.PathPreconnectedSpace (spZDQ4CRBB6W4K)) :=
  have _h103 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h104 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6X4LPGK4BAIJ _ _ _ fact3F4C65CXRAHC («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSP7JGODBGBRR : ¬(LocallyConnectedSpace (spZDQ4CRBB6W4K)) :=
  have _h107 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h108 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact465TE6HFX35A («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factWIUVRP2DMBNB : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact45JZVPI6J5RX : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factWIUVRP2DMBNB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7OQQNKWDTGTX : ¬(TopologyByExample.BiconnectedSpace (spZDQ4CRBB6W4K)) :=
  propLogic6XSIBGJM5SVG _ _ _ fact45JZVPI6J5RX Shared00.fact53OEPNTPDE5X («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3ESNCPL4LK5R : ¬(TopologyByExample.HasDispersionPoint (spZDQ4CRBB6W4K)) :=
  propLogicBTI3WTX5LYSO _ _ fact7OQQNKWDTGTX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spZDQ4CRBB6W4K)))
private theorem factB5BFOYDIEZRJ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spZDQ4CRBB6W4K)) :=
  have _h119 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h120 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact45KPAI5GD77X : ¬(TotallyDisconnectedSpace (spZDQ4CRBB6W4K)) :=
  have _h123 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h124 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXWWDO5IFX3OL : ¬(TotallySeparatedSpace (spZDQ4CRBB6W4K)) :=
  have _h127 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h128 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKRV7MJM5IRZA : ¬(ZeroDimensionalSpace (spZDQ4CRBB6W4K)) :=
  have _h131 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h132 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7A7LQ5LGLGT4 : ¬(TopologyByExample.ScatteredSpace (spZDQ4CRBB6W4K)) :=
  have _h135 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h136 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEBNH2ASGIYBS («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNR77Y246KXWA : ¬(DiscreteTopology (spZDQ4CRBB6W4K)) :=
  have _h139 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFMFBO3QBI4TO _ _ factWIUVRP2DMBNB («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factB5DOMQSZQTNN : ¬(TopologyByExample.PunctiformSpace (spZDQ4CRBB6W4K)) :=
  have _h142 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h143 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factFAKYB4Y4A4FV : ¬(TopologyByExample.HasCountableDispersionSet (spZDQ4CRBB6W4K)) :=
  have _h146 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h147 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.product-has-countable-dispersion-set-reflection» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact5RJSM6ZSDQEV : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ fact3F4C65CXRAHC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factOCTW3PNYJIXP : ¬(ContractibleSpace (spZDQ4CRBB6W4K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5RJSM6ZSDQEV («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factY6ZO4KN6AIIP : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factDC5LFWUXYSWT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factWLXM6OLAFUHR : ¬(TopologyByExample.FixedPointProperty (spZDQ4CRBB6W4K)) :=
  propLogicNACS6WE5I6RT _ _ _ factY6ZO4KN6AIIP («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4YURFYXBIMFA : ¬(CompactSpace (spZDQ4CRBB6W4K)) :=
  have _h158 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h159 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSUKWDB4SKV4D («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLEHW3QUQSFRZ : LocallyCompactSpace (spZDQ4CRBB6W4K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factY4BPNAGF6XZL Shared00.factXOAQ2XWCOESK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNQFPH77TVVIS : SigmaCompactSpace (spZDQ4CRBB6W4K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factG66A6Z3PRNCO Shared00.factE4JK3BQNJG6J (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factA3MGTP7YVX2Y : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factFRWBFCB7SNVO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spZDQ4CRBB6W4K)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factA3MGTP7YVX2Y Shared00.factR4ESMJQPRTFR («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factOADNJ6UF7ZIF : ¬(TopologyByExample.HasIsolatedPoint (spZDQ4CRBB6W4K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6DFV2JL3KYHP («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRJCNXJDYXEM3 : ¬(TopologyByExample.HomogeneousSpace (spZDQ4CRBB6W4K)) :=
  have _h172 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h173 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicQT4H7UXAGZR5 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factQBQ34FCQLSQ7 Shared00.factTTXXUZPMBHN6 Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6BZGTJR6YSJS : ¬(TopologyByExample.BihomogeneousSpace (spZDQ4CRBB6W4K)) :=
  propLogicHSOW4744KAQM _ _ factRJCNXJDYXEM3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZDQ4CRBB6W4K)))
private theorem factHGSZBDZAZF6V : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZDQ4CRBB6W4K)) :=
  have _h178 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h179 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicZCB23OHFVZMP _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factQBQ34FCQLSQ7 Shared00.factO6GCY7QBHPJC Shared00.factTTXXUZPMBHN6 Shared00.factTJ7Y25BDNX7O Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4OTFHWYUN2ZE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZDQ4CRBB6W4K)) :=
  propLogicHSOW4744KAQM _ _ fact6BZGTJR6YSJS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZDQ4CRBB6W4K)))
private theorem factX5ACFSQ52BEX : ¬(TopologyByExample.RigidSpace (spZDQ4CRBB6W4K)) :=
  have _h184 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h185 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factAQQAI6NMP4FY («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3JZDLH7YFKHE : ¬(∃ o : LinearOrder (spZDQ4CRBB6W4K), @OrderTopology (spZDQ4CRBB6W4K) _ o.toPreorder) :=
  have _h188 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h189 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared00.factREE4VVS2OLAY Shared00.factTCHMJLVLKVF4 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNXA43UFSD3KB : ¬(TopologyByExample.EmbeddableInRealLine (spZDQ4CRBB6W4K)) :=
  have _h192 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h193 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact5BP7II4OFXYS : ¬(TopologyByExample.DimAtMostOneSpace (spZDQ4CRBB6W4K)) :=
  have _h196 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h197 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCMIEMSLXW7DV : ¬(TopologyByExample.FiniteDimensionalSpace (spZDQ4CRBB6W4K)) :=
  have _h200 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h201 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factVV6TZGHYOF6M : ¬(TopologyByExample.CountableDimensionalSpace (spZDQ4CRBB6W4K)) :=
  have _h204 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h205 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factM433NFXMRNLJ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spZDQ4CRBB6W4K)) :=
  have _h208 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h209 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZQLSISOVHKQM : TopologicalSpace.IsCompletelyMetrizableSpace (spZDQ4CRBB6W4K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact5GSDMTWT664V Shared00.factTB7WGTIWXYXY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factWBNMESRXQXMG : TopologicalSpace.SeparableSpace (spZDQ4CRBB6W4K) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factO6GCY7QBHPJC Shared00.fact22JIDME5OUEC (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYZEDEJSTVWGC : ¬(PreconnectedSpace (spLH6HQIWPVVLJ)) :=
  have _h216 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h217 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQHI7OC2Z2APA : ¬(TopologyByExample.PathPreconnectedSpace (spLH6HQIWPVVLJ)) :=
  have _h220 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h221 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCTEGG4FJVM5A : LocallyConnectedSpace (spLH6HQIWPVVLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact276S4DMEXZMQ Shared00.factDE6JA7AIX6AR (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factTL5HTGEMMRLA : ¬(TopologyByExample.BiconnectedSpace (spLH6HQIWPVVLJ)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.fact5LENA632WBRE Shared00.fact53OEPNTPDE5X («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6M2XFNWHKS7K : ¬(TopologyByExample.HasDispersionPoint (spLH6HQIWPVVLJ)) :=
  propLogicBTI3WTX5LYSO _ _ factTL5HTGEMMRLA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spLH6HQIWPVVLJ)))
private theorem factXING6IHZNVUF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spLH6HQIWPVVLJ)) :=
  have _h230 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h231 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSNXMGYF2QAOB : ¬(TotallyDisconnectedSpace (spLH6HQIWPVVLJ)) :=
  have _h234 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h235 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factGSCLVZFSPD2C : ¬(TotallySeparatedSpace (spLH6HQIWPVVLJ)) :=
  have _h238 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h239 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXGFC7JGHZU2F : ¬(ZeroDimensionalSpace (spLH6HQIWPVVLJ)) :=
  have _h242 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h243 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQPNEAF73TCX6 : ¬(TopologyByExample.ScatteredSpace (spLH6HQIWPVVLJ)) :=
  have _h246 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h247 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEBNH2ASGIYBS («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact5KIJF642HTVQ : ¬(DiscreteTopology (spLH6HQIWPVVLJ)) :=
  have _h250 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared00.fact4KQSEDRHUJPS («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factG7FIW6BVEEWP : ¬(TopologyByExample.PunctiformSpace (spLH6HQIWPVVLJ)) :=
  have _h253 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h254 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factR53FU2ODM7DS : ¬(TopologyByExample.HasCountableDispersionSet (spLH6HQIWPVVLJ)) :=
  have _h257 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h258 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factIYKZQ6LRSV5F : ¬(ContractibleSpace (spLH6HQIWPVVLJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4LFCQEDUHDVY («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factN4FXZXB4DDVV : ¬(TopologyByExample.FixedPointProperty (spLH6HQIWPVVLJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXYM444EGZ627 : ¬(CompactSpace (spLH6HQIWPVVLJ)) :=
  have _h265 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h266 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factP62BY6PWJDVZ : LocallyCompactSpace (spLH6HQIWPVVLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD6VHW4RVWGLK Shared00.factXOAQ2XWCOESK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6RG3DXO3XWAA : SigmaCompactSpace (spLH6HQIWPVVLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factSEID3ZHK6EUD Shared00.factE4JK3BQNJG6J (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53N3K7L2ZDE6 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLH6HQIWPVVLJ)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factDT647Q4HHE2V Shared00.factR4ESMJQPRTFR («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7VRJBBBLCO7R : ¬(TopologyByExample.HasIsolatedPoint (spLH6HQIWPVVLJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact6DFV2JL3KYHP («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factG3MZG4XXETC4 : ¬(TopologyByExample.HomogeneousSpace (spLH6HQIWPVVLJ)) :=
  have _h277 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h278 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factTTXXUZPMBHN6 Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factOTAPR6V66WF7 : ¬(TopologyByExample.BihomogeneousSpace (spLH6HQIWPVVLJ)) :=
  propLogicHSOW4744KAQM _ _ factG3MZG4XXETC4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLH6HQIWPVVLJ)))
private theorem factN4GIHCZAUXOR : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLH6HQIWPVVLJ)) :=
  have _h283 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h284 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factDA5EWWZ2Q4L7 Shared00.factTTXXUZPMBHN6 Shared00.factTJ7Y25BDNX7O Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3FSDVX5JRX43 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLH6HQIWPVVLJ)) :=
  propLogicHSOW4744KAQM _ _ factOTAPR6V66WF7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLH6HQIWPVVLJ)))
private theorem factGO4NILIEBNWD : ¬(TopologyByExample.RigidSpace (spLH6HQIWPVVLJ)) :=
  have _h289 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h290 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUZFMH6QHU3B6 : ¬(∃ o : LinearOrder (spLH6HQIWPVVLJ), @OrderTopology (spLH6HQIWPVVLJ) _ o.toPreorder) :=
  have _h293 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h294 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factREE4VVS2OLAY Shared00.factTCHMJLVLKVF4 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7VJXF3QCKDRT : ¬(TopologyByExample.EmbeddableInRealLine (spLH6HQIWPVVLJ)) :=
  have _h297 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h298 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factPRN3SUGG7SQL : ¬(TopologyByExample.DimAtMostOneSpace (spLH6HQIWPVVLJ)) :=
  have _h301 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h302 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factP5U3JAE33ZOX : ¬(TopologyByExample.FiniteDimensionalSpace (spLH6HQIWPVVLJ)) :=
  have _h305 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h306 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYF423FRMRTDR : ¬(TopologyByExample.CountableDimensionalSpace (spLH6HQIWPVVLJ)) :=
  have _h309 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h310 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3DKJWGDXJLKJ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spLH6HQIWPVVLJ)) :=
  have _h313 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h314 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZDPHTJS4LP6J : TopologicalSpace.IsCompletelyMetrizableSpace (spLH6HQIWPVVLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factAYT723KE6FN7 Shared00.factTB7WGTIWXYXY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZTHOZ5DSKAX4 : TopologicalSpace.SeparableSpace (spLH6HQIWPVVLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.fact22JIDME5OUEC (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLET46CRHP6CN : ¬(PreconnectedSpace (spVAYGRWST5VNA)) :=
  have _h321 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h322 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRDDLI5RQYL5M : ¬(TopologyByExample.PathPreconnectedSpace (spVAYGRWST5VNA)) :=
  have _h325 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h326 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCZAT4SV5K3KT : ¬(LocallyConnectedSpace (spVAYGRWST5VNA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factEUU3H77GCXK5 : ¬(TopologyByExample.BiconnectedSpace (spVAYGRWST5VNA)) :=
  propLogicHSOW4744KAQM _ _ factLET46CRHP6CN (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spVAYGRWST5VNA)))
private theorem factIVNPYRRTIP3T : ¬(TopologyByExample.HasCountableDispersionSet (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factR5NUVYG7QZIJ : ¬(TopologyByExample.HasDispersionPoint (spVAYGRWST5VNA)) :=
  propLogicBTI3WTX5LYSO _ _ factIVNPYRRTIP3T (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spVAYGRWST5VNA)))
private theorem factABI3QDZLKLDW : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factWBREMNY4ZUOK : ¬(TotallyDisconnectedSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factS55CPH546YDP : ¬(TotallySeparatedSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factPZ5QJLZ2BWVV : ¬(ZeroDimensionalSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4VVB7CC2PKTY : ¬(TopologyByExample.ScatteredSpace (spVAYGRWST5VNA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUEQFKAVMPOCX : ¬(DiscreteTopology (spVAYGRWST5VNA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRTSMUPVPIQEC : ¬(TopologyByExample.PunctiformSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factH4ENIGQO7SWB : ¬(ContractibleSpace (spVAYGRWST5VNA)) :=
  propLogicHSOW4744KAQM _ _ factRDDLI5RQYL5M (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spVAYGRWST5VNA)))
private theorem factJRZXEHE5ERZ7 : ¬(TopologyByExample.FixedPointProperty (spVAYGRWST5VNA)) :=
  propLogicBTI3WTX5LYSO _ _ factLET46CRHP6CN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spVAYGRWST5VNA)))
private theorem factUFGP57SKKEMW : CompactSpace (spVAYGRWST5VNA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV Shared00.factREE4VVS2OLAY («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYPR4MSRQCNZF : LocallyCompactSpace (spVAYGRWST5VNA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTTOL2UZI6OBG Shared00.factXOAQ2XWCOESK («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factX575FQYBNLUW : SigmaCompactSpace (spVAYGRWST5VNA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factH2QKYGLQH4PR Shared00.factE4JK3BQNJG6J («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factVAMM5STOOAHY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVAYGRWST5VNA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNEXCY35PUQ5U : ¬(TopologyByExample.HasIsolatedPoint (spVAYGRWST5VNA)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3U4CR55TYHCD Shared00.fact6DFV2JL3KYHP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK52LMYU3DO5X : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h366 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h366
private theorem factWNJ5Q7EEQQQ7 : ¬(TopologyByExample.HomogeneousSpace (spVAYGRWST5VNA)) :=
  have _h365 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h367 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factTTXXUZPMBHN6 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factTKE6C362332M : ¬(TopologyByExample.BihomogeneousSpace (spVAYGRWST5VNA)) :=
  propLogicHSOW4744KAQM _ _ factWNJ5Q7EEQQQ7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVAYGRWST5VNA)))
private theorem factPBJOBK5PBXON : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVAYGRWST5VNA)) :=
  have _h372 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h373 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.fact22JIDME5OUEC Shared00.factY4JKAKQJQ4AV Shared00.factTTXXUZPMBHN6 Shared00.factSHBISO7ZBJ6Y («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRIFEBOTKMZO5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVAYGRWST5VNA)) :=
  propLogicHSOW4744KAQM _ _ factTKE6C362332M (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVAYGRWST5VNA)))
private theorem factCUOYEP5X2IGO : ¬(TopologyByExample.RigidSpace (spVAYGRWST5VNA)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factPEHQH7DA2AMR : ¬(∃ o : LinearOrder (spVAYGRWST5VNA), @OrderTopology (spVAYGRWST5VNA) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factREE4VVS2OLAY Shared00.factTCHMJLVLKVF4 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact65M6YLZ4U3BO : ¬(TopologyByExample.EmbeddableInRealLine (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact37DOC4SOADBZ : ¬(TopologyByExample.DimAtMostOneSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLD5YQBHWD3IP : ¬(TopologyByExample.FiniteDimensionalSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKXCGQTNCQGED : ¬(TopologyByExample.CountableDimensionalSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKAD4QBYK764T : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spVAYGRWST5VNA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLRKBRMXWV366 : TopologicalSpace.IsCompletelyMetrizableSpace (spVAYGRWST5VNA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factTB7WGTIWXYXY («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQ6HI67BYUQBJ : TopologicalSpace.SeparableSpace (spVAYGRWST5VNA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.fact22JIDME5OUEC («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVXVSCP7Y6Q73 : Nonempty TopologyByExample.PolCompactum := by
  have h397 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h397
private theorem factOWWH7FUYXEZE : ¬(PreconnectedSpace (spTFPNQILAA6XA)) :=
  have _h396 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h398 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factGH5KR6UQORVD : ¬(TopologyByExample.PathPreconnectedSpace (spTFPNQILAA6XA)) :=
  have _h401 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h402 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact7RPYVA7HO37T : ¬(LocallyConnectedSpace (spTFPNQILAA6XA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factRO4GP27JC5JU : ¬(TopologyByExample.BiconnectedSpace (spTFPNQILAA6XA)) :=
  propLogicHSOW4744KAQM _ _ factOWWH7FUYXEZE (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spTFPNQILAA6XA)))
private theorem fact5EQ2ZOIRBNQY : ¬(TopologyByExample.HasCountableDispersionSet (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRLQS6PYD5Z4V («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factG2DAUYAI3EBS : ¬(TopologyByExample.HasDispersionPoint (spTFPNQILAA6XA)) :=
  propLogicBTI3WTX5LYSO _ _ fact5EQ2ZOIRBNQY (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spTFPNQILAA6XA)))
private theorem factSBYN5LD4I5E5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZJBUYAWTVIBK («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factR5KHNK77QYSA : ¬(TotallyDisconnectedSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRESIXR65P2D2 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factMGKKOJHMRFGI : ¬(TotallySeparatedSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVV5O7OU7YGPM («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factF74XZKGX4PPY : ¬(ZeroDimensionalSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJDPTCZM55HJP («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factYJBZEQJSX5YX : ¬(TopologyByExample.ScatteredSpace (spTFPNQILAA6XA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factQCJ4EGGOY6TN : ¬(DiscreteTopology (spTFPNQILAA6XA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factOTPXEMCHRLIN : ¬(TopologyByExample.PunctiformSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRPQ7FWOVLF42 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factKTUTHZM6AR66 : ¬(ContractibleSpace (spTFPNQILAA6XA)) :=
  propLogicHSOW4744KAQM _ _ factGH5KR6UQORVD (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spTFPNQILAA6XA)))
private theorem fact63VZAREC2KQ6 : ¬(TopologyByExample.FixedPointProperty (spTFPNQILAA6XA)) :=
  propLogicBTI3WTX5LYSO _ _ factOWWH7FUYXEZE (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spTFPNQILAA6XA)))
private theorem factGGNEBMMEJT7I : ¬(CompactSpace (spTFPNQILAA6XA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factJ5JTORWMTOGK : ¬(LocallyCompactSpace (spTFPNQILAA6XA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factB5UXQ2HWPTTT : ¬(SigmaCompactSpace (spTFPNQILAA6XA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factBA2ETXKK65FN : ¬(TopologyByExample.NowhereLocallyCompactSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQZRDTDLL4V54 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factT5WUSQU5LX3F : TopologyByExample.HasIsolatedPoint (spTFPNQILAA6XA) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.fact4PN5RI3NJKO3 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factTLDUHKTUO245 : ¬(TopologyByExample.HomogeneousSpace (spTFPNQILAA6XA)) :=
  have _h441 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h442 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factV7XBV4C2KWCK Shared00.factRESIXR65P2D2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factAPJKTK6KSRTS : ¬(TopologyByExample.BihomogeneousSpace (spTFPNQILAA6XA)) :=
  propLogicHSOW4744KAQM _ _ factTLDUHKTUO245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTFPNQILAA6XA)))
private theorem factVODLJT4CGW6E : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTFPNQILAA6XA)) :=
  propLogicRRXW56JFACCL _ _ _ _ _ _ _ _ _ _ Shared00.factS3AVZIU5ZFIB Shared00.factRXMC6EX56D6H Shared00.factGDJQ7ZHE2WSR Shared00.factR6X52LRHDNYG Shared00.factSJG4UJBHQ2KT («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factC4GE2PWX2UYB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTFPNQILAA6XA)) :=
  propLogicHSOW4744KAQM _ _ factAPJKTK6KSRTS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTFPNQILAA6XA)))
private theorem fact3V2C4KRROOF5 : ¬(TopologyByExample.RigidSpace (spTFPNQILAA6XA)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factPJ2UP23TXCZY : SecondCountableTopology (spTFPNQILAA6XA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKH3PD26I725J Shared00.fact3L7VOJ6RVG6T («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact3JUHABJK5Y4K : ¬(TopologyByExample.EmbeddableInRealLine (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5FT6GXFQN4VJ («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ5QI6NYNBJXR : ¬(∃ o : LinearOrder (spTFPNQILAA6XA), @OrderTopology (spTFPNQILAA6XA) _ o.toPreorder) := by
  have h457 : (SecondCountableTopology (spTFPNQILAA6XA)) → (∃ o : LinearOrder (spTFPNQILAA6XA), @OrderTopology (spTFPNQILAA6XA) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spTFPNQILAA6XA)) := by
    clear * -
    let X : Type _ := spTFPNQILAA6XA
    intro h1 h2
    let : SecondCountableTopology (spTFPNQILAA6XA) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spTFPNQILAA6XA))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spTFPNQILAA6XA))
  have h452 : ¬(∃ o : LinearOrder (spTFPNQILAA6XA), @OrderTopology (spTFPNQILAA6XA) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spTFPNQILAA6XA)) (∃ o : LinearOrder (spTFPNQILAA6XA), @OrderTopology (spTFPNQILAA6XA) _ o.toPreorder) (SecondCountableTopology (spTFPNQILAA6XA)) factPJ2UP23TXCZY fact3JUHABJK5Y4K h457
  exact h452
private theorem fact3O4P4JOFGBPK : ¬(TopologyByExample.DimAtMostOneSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factON2BFSPBVTW4 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factSJM33AEZSQW4 : ¬(TopologyByExample.FiniteDimensionalSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factF3KHRFMHUKSZ («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factI33GX5ZJMO6Z : ¬(TopologyByExample.CountableDimensionalSpace (spTFPNQILAA6XA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDUASD6BEM7PB («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factSSQUZTI3YZKQ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spTFPNQILAA6XA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factODQBWEYKKRH5 Shared00.factGLC65P4EQPDW («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factHIKYAZPP5Z4M : TopologicalSpace.IsCompletelyMetrizableSpace (spTFPNQILAA6XA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBBYOC3E5WOK3 Shared00.factYBRF6IE54DFL («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem factQIQY7OZAODYN : TopologicalSpace.SeparableSpace (spTFPNQILAA6XA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS3AVZIU5ZFIB Shared00.factRXMC6EX56D6H («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBTS2PALSXWYF : Nonempty TopologyByExample.InfiniteBroom := by
  have h471 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h471
private theorem factNRD75BKSAUQZ : ¬(PreconnectedSpace (spAN7OP6RB6C4Q)) :=
  have _h472 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  have _h473 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factAGL4L3DGQSYM : ¬(TopologyByExample.PathPreconnectedSpace (spAN7OP6RB6C4Q)) :=
  have _h476 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  have _h477 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factYL65DYNB5Z3X : ¬(LocallyConnectedSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWFTOG5D357EH («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factKTLYYXFZ7NU4 : ¬(TopologyByExample.BiconnectedSpace (spAN7OP6RB6C4Q)) :=
  propLogicHSOW4744KAQM _ _ factNRD75BKSAUQZ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spAN7OP6RB6C4Q)))
private theorem fact3LDUJKJJAI4L : ¬(TopologyByExample.HasCountableDispersionSet (spAN7OP6RB6C4Q)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRLQS6PYD5Z4V («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factN6CZ2R7VH6JO : ¬(TopologyByExample.HasDispersionPoint (spAN7OP6RB6C4Q)) :=
  propLogicBTI3WTX5LYSO _ _ fact3LDUJKJJAI4L (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spAN7OP6RB6C4Q)))
private theorem factS2N54LUHC6XM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4XY733D32DX7 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact5O7BOKAUTQYN : ¬(TotallyDisconnectedSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSCNYMSIE4XSE («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factW4HPZROPEAAK : ¬(TotallySeparatedSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJRZPCDVYLCUD («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factY2YME6BAPQSA : ¬(ZeroDimensionalSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factTE4NH2KK2RRP («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factRILJ2GIQWFUW : ¬(TopologyByExample.ScatteredSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSJBSB3CXBIAE («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factUKTBM2BBPFCC : ¬(DiscreteTopology (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factF5MBDYK5N6Z5 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factRBGD7G3QEJKQ : ¬(TopologyByExample.PunctiformSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSIIB7Z2GP5K7 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factNAZDMLAPMJYM : ¬(ContractibleSpace (spAN7OP6RB6C4Q)) :=
  propLogicHSOW4744KAQM _ _ factAGL4L3DGQSYM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spAN7OP6RB6C4Q)))
private theorem factOB7MO672LBM7 : ¬(TopologyByExample.FixedPointProperty (spAN7OP6RB6C4Q)) :=
  propLogicBTI3WTX5LYSO _ _ factNRD75BKSAUQZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spAN7OP6RB6C4Q)))
private theorem factDQYCQDYUZIVS : ¬(CompactSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSONJCEYCTYS7 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factZNYW7DZ4TPDJ : ¬(LocallyCompactSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDK4HSJALCKVC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factBK5OFDG7D4LG : SigmaCompactSpace (spAN7OP6RB6C4Q) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFETKBAD3354F Shared00.fact27D7NZUX6UPF («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factQ7WBDQC4XHYQ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDOMPDCAX5SAO («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factPCEWVLM72OIP : TopologyByExample.HasIsolatedPoint (spAN7OP6RB6C4Q) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact4PN5RI3NJKO3 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factM7GK7KFYZIDF : ¬(TopologyByExample.HomogeneousSpace (spAN7OP6RB6C4Q)) :=
  have _h516 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  have _h517 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicC262M67YKTE6 _ _ _ _ _ Shared00.factDK4HSJALCKVC Shared00.factR6X52LRHDNYG («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factOVYYJYEJC4GH : ¬(TopologyByExample.BihomogeneousSpace (spAN7OP6RB6C4Q)) :=
  propLogicHSOW4744KAQM _ _ factM7GK7KFYZIDF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spAN7OP6RB6C4Q)))
private theorem factEOZ6OTCAE4QY : SecondCountableTopology (spAN7OP6RB6C4Q) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBMXGYPAQDUZS Shared00.fact3L7VOJ6RVG6T («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factOD2OLCJTAXLB : T2Space (spAN7OP6RB6C4Q) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAUVPJGEVPRBA Shared00.factQLLD4DT4HZDF («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factDROTJ6RLFZZ4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spAN7OP6RB6C4Q)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factBK5OFDG7D4LG factEOZ6OTCAE4QY factOD2OLCJTAXLB factZNYW7DZ4TPDJ (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spAN7OP6RB6C4Q)))
private theorem factPODE6KO3IYFQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spAN7OP6RB6C4Q)) :=
  propLogicHSOW4744KAQM _ _ factOVYYJYEJC4GH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spAN7OP6RB6C4Q)))
private theorem fact5UP5BCIYYI3Q : ¬(TopologyByExample.RigidSpace (spAN7OP6RB6C4Q)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factFGUKISERWQOX («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factRUGV35KOP6ZW : ¬(TopologyByExample.EmbeddableInRealLine (spAN7OP6RB6C4Q)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIBCYRCEP7Y4L («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQTFLGU2NQJC4 : ¬(∃ o : LinearOrder (spAN7OP6RB6C4Q), @OrderTopology (spAN7OP6RB6C4Q) _ o.toPreorder) := by
  have h534 : (SecondCountableTopology (spAN7OP6RB6C4Q)) → (∃ o : LinearOrder (spAN7OP6RB6C4Q), @OrderTopology (spAN7OP6RB6C4Q) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spAN7OP6RB6C4Q)) := by
    clear * -
    let X : Type _ := spAN7OP6RB6C4Q
    intro h1 h2
    let : SecondCountableTopology (spAN7OP6RB6C4Q) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spAN7OP6RB6C4Q))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spAN7OP6RB6C4Q))
  have h531 : ¬(∃ o : LinearOrder (spAN7OP6RB6C4Q), @OrderTopology (spAN7OP6RB6C4Q) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spAN7OP6RB6C4Q)) (∃ o : LinearOrder (spAN7OP6RB6C4Q), @OrderTopology (spAN7OP6RB6C4Q) _ o.toPreorder) (SecondCountableTopology (spAN7OP6RB6C4Q)) factEOZ6OTCAE4QY factRUGV35KOP6ZW h534
  exact h531
private theorem factI742RUTVIARR : ¬(TopologyByExample.DimAtMostOneSpace (spAN7OP6RB6C4Q)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factON2BFSPBVTW4 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factEXNPTT4U75MJ : ¬(TopologyByExample.FiniteDimensionalSpace (spAN7OP6RB6C4Q)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factF3KHRFMHUKSZ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact64A5MYDG3LL7 : ¬(TopologyByExample.CountableDimensionalSpace (spAN7OP6RB6C4Q)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDUASD6BEM7PB («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factOOWHMB2AL3MJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spAN7OP6RB6C4Q) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDIHK45WLBMH5 Shared00.factGLC65P4EQPDW («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factSKGWHTJ23AWI : TopologicalSpace.IsCompletelyMetrizableSpace (spAN7OP6RB6C4Q) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact77HVQH2P7HGV Shared00.factYBRF6IE54DFL («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem factG5ZIHCAXPJCR : TopologicalSpace.SeparableSpace (spAN7OP6RB6C4Q) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHF3QPKAZA6Z5 Shared00.factRXMC6EX56D6H («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h550 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFJ6NAZEWNRW6 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h549 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h549
  have h551 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  let : Nonempty TopologyByExample.CombSpace := h551
  have h548 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h548
private theorem factFXK453DKUJC4 : ¬(PreconnectedSpace (spL7KFNGN5ZUHF)) :=
  have _h552 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h553 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factRYMLSF2LPDG2 : ¬(TopologyByExample.PathPreconnectedSpace (spL7KFNGN5ZUHF)) :=
  have _h556 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h557 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem fact6XQJZOPXHTY7 : ¬(LocallyConnectedSpace (spL7KFNGN5ZUHF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factG5FHQJITX3I3 : ¬(TopologyByExample.BiconnectedSpace (spL7KFNGN5ZUHF)) :=
  propLogicHSOW4744KAQM _ _ factFXK453DKUJC4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spL7KFNGN5ZUHF)))
private theorem factBCNCWBXL2ZEJ : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h566 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h567 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicTADB45TKJZ3E _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factDVWX535IMQZN Shared00.fact5GLI347YJ3VN Shared00.fact3U4CR55TYHCD Shared00.factZ5UWYR3SIGEA («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factOUSGS5KR54M3 : ¬(TopologyByExample.HasCountableDispersionSet (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBCNCWBXL2ZEJ («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem fact4IMBBDGQRRXU : ¬(TopologyByExample.HasDispersionPoint (spL7KFNGN5ZUHF)) :=
  propLogicBTI3WTX5LYSO _ _ factOUSGS5KR54M3 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spL7KFNGN5ZUHF)))
private theorem factPDWEVWCFDQNH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h573 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h574 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4DEJJBYF3GYA («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factPW6FDMHNYQRE : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPDWEVWCFDQNH («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem fact5V67AURSBOQR : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h579 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h580 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZ5UWYR3SIGEA («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factCJW7O54TVZPB : ¬(TotallyDisconnectedSpace (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5V67AURSBOQR («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factSK7DPXAE2V2H : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h585 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h586 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4UW7C6AQJIKL («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factRBZC2PTOFFFD : ¬(TotallySeparatedSpace (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSK7DPXAE2V2H («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factM7L2FK22O2MD : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h591 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h592 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQS6AUBSVE5MO («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factOWUSLJEDIWZ4 : ¬(ZeroDimensionalSpace (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM7L2FK22O2MD («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem fact6EXO5IJNTUZ2 : ¬(TopologyByExample.ScatteredSpace (spL7KFNGN5ZUHF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem fact6YRIUATJVQ27 : ¬(DiscreteTopology (spL7KFNGN5ZUHF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factTQBRA5475KYZ : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h601 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h602 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factEZSX6IJH7QXB («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factASYTMHZIC34K : ¬(TopologyByExample.PunctiformSpace (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTQBRA5475KYZ («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem fact3YZ46JD7MUZT : ¬(ContractibleSpace (spL7KFNGN5ZUHF)) :=
  propLogicHSOW4744KAQM _ _ factRYMLSF2LPDG2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spL7KFNGN5ZUHF)))
private theorem factMKEPJJ4M3TP4 : ¬(TopologyByExample.FixedPointProperty (spL7KFNGN5ZUHF)) :=
  propLogicBTI3WTX5LYSO _ _ factFXK453DKUJC4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spL7KFNGN5ZUHF)))
private theorem factD3WNDUD6POX6 : ¬(CompactSpace (spL7KFNGN5ZUHF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factB3YRTDCLLQTL : ¬(LocallyCompactSpace (spL7KFNGN5ZUHF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factIUGAROX6QLH3 : ¬(SigmaCompactSpace (spL7KFNGN5ZUHF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factQMFUFPARWZ6B : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3AJ6HM64QSIP Shared00.factK2UO2IWZZCW6 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factUCP4EE4JTAVB : ¬(TopologyByExample.NowhereLocallyCompactSpace (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQMFUFPARWZ6B («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factW2PVDG2UCGSL : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factGIK472YS23R2 : ¬(TopologyByExample.HasIsolatedPoint (spL7KFNGN5ZUHF)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factW2PVDG2UCGSL Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factJDHUYWEF5JMP : ¬(TopologyByExample.HomogeneousSpace (spL7KFNGN5ZUHF)) :=
  have _h624 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h625 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicYKPW44Q5KJOU _ _ _ _ _ fact5V67AURSBOQR Shared00.factV7XBV4C2KWCK («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factTX3O4YOSGM44 : ¬(TopologyByExample.BihomogeneousSpace (spL7KFNGN5ZUHF)) :=
  propLogicHSOW4744KAQM _ _ factJDHUYWEF5JMP (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spL7KFNGN5ZUHF)))
private theorem fact6KLGKMT6W7RE : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factRAFJHQKEUDSR (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact4SBQH62YBBPQ : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factTTOL2UZI6OBG Shared00.factAHCI5FDWO6DS (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact4S6DWTFOIMW3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h635 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h636 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factK6ZP6FDQYJS2 Shared00.fact2B2YZ4FBU24H Shared00.fact6NLSTDJXRVRT Shared00.factJU6ORPKVGYHM («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factU6R3YYWN3R7Z : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spL7KFNGN5ZUHF)) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ fact6KLGKMT6W7RE Shared00.factS3AVZIU5ZFIB fact4SBQH62YBBPQ Shared00.factGDJQ7ZHE2WSR fact4S6DWTFOIMW3 («conditional_rule.sum-lc-nlc-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factH2PGGNHVVWOR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spL7KFNGN5ZUHF)) :=
  propLogicHSOW4744KAQM _ _ factTX3O4YOSGM44 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spL7KFNGN5ZUHF)))
private theorem factM2SXLA4IQEAU : ¬(TopologyByExample.RigidSpace (spL7KFNGN5ZUHF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factWHGOCHSCTOPR : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.fact6NLSTDJXRVRT (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factAJ5GNZQPAHGE : SecondCountableTopology (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWHGOCHSCTOPR Shared00.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factLCWV7TFFJW4C : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h650 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h651 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factYFH4NIZ2WQP3 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact3S2RHDTGTOLV : ¬(TopologyByExample.EmbeddableInRealLine (spL7KFNGN5ZUHF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLCWV7TFFJW4C («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYKEK4ETMLTBE : ¬(∃ o : LinearOrder (spL7KFNGN5ZUHF), @OrderTopology (spL7KFNGN5ZUHF) _ o.toPreorder) := by
  have h654 : (SecondCountableTopology (spL7KFNGN5ZUHF)) → (∃ o : LinearOrder (spL7KFNGN5ZUHF), @OrderTopology (spL7KFNGN5ZUHF) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spL7KFNGN5ZUHF)) := by
    clear * -
    let X : Type _ := spL7KFNGN5ZUHF
    intro h1 h2
    let : SecondCountableTopology (spL7KFNGN5ZUHF) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spL7KFNGN5ZUHF))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spL7KFNGN5ZUHF))
  have h643 : ¬(∃ o : LinearOrder (spL7KFNGN5ZUHF), @OrderTopology (spL7KFNGN5ZUHF) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spL7KFNGN5ZUHF)) (∃ o : LinearOrder (spL7KFNGN5ZUHF), @OrderTopology (spL7KFNGN5ZUHF) _ o.toPreorder) (SecondCountableTopology (spL7KFNGN5ZUHF)) factAJ5GNZQPAHGE fact3S2RHDTGTOLV h654
  exact h643
private theorem factMXSPFSYQVGWX : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicQESWQQTIZVGB _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factGEQMZFXENIYF Shared00.factQYXZBQYYA5PO Shared00.factKVJTNGSLP4CB («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factSTSH2DHKLYRB : TopologyByExample.DimAtMostOneSpace (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMXSPFSYQVGWX Shared00.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factBXRNJ6674D2X : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicVK7VGPMDJUC4 _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factGEQMZFXENIYF Shared00.factQYXZBQYYA5PO Shared00.factJK32BAIFUFZJ («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact7MZNHOFYOB2K : TopologyByExample.FiniteDimensionalSpace (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBXRNJ6674D2X Shared00.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factUASZ7O7II5JX : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factLKU56JW3M7VW (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factD5UVE24DTW66 : TopologyByExample.CountableDimensionalSpace (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUASZ7O7II5JX Shared00.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factBTSZ3KUMURF7 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ Shared00.factPLBZ6J73KGPA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
private theorem factULKRCWADOXGS : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factBTSZ3KUMURF7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
private theorem factP2YDE3D6AI2Y : NormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factXV67EOTIOSKM Shared00.factBT7MKTLRPNFQ Shared00.fact2DYDEHNRKHO4 factULKRCWADOXGS («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factSHKVWXFFGCNI : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicIRMZMUXRMMDI _ _ _ factP2YDE3D6AI2Y factBXRNJ6674D2X (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem factH6RMNUVUTX2O : TopologyByExample.WeaklyInfiniteDimensionalSpace (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSHKVWXFFGCNI Shared00.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factSJIAR5TQODOH : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.fact2TC6EJBQUBTF (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factAV7QY3FGJXHV : TopologicalSpace.IsCompletelyMetrizableSpace (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSJIAR5TQODOH Shared00.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factLU6QPBVOLHJL : TopologicalSpace.SeparableSpace (spL7KFNGN5ZUHF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6KLGKMT6W7RE Shared00.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ → ℕ)))
private theorem factNKCMTZOEC3Z4 : ¬(PreconnectedSpace (spNUYWUXHWCV6D)) :=
  have _h684 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h685 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factAB7AQYRJP43T : ¬(TopologyByExample.PathPreconnectedSpace (spNUYWUXHWCV6D)) :=
  have _h688 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h689 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factQ4UPZKGA755W : ¬(LocallyConnectedSpace (spNUYWUXHWCV6D)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factI4FQVPOREJET : ¬(TopologyByExample.BiconnectedSpace (spNUYWUXHWCV6D)) :=
  propLogicHSOW4744KAQM _ _ factNKCMTZOEC3Z4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNUYWUXHWCV6D)))
private theorem factQOFFD42BFOAP : T1Space (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXJ4R3HF4XLE3 Shared00.fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact5ZIUGMRLDN4F : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4DEJJBYF3GYA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factLDK4YTFMIWUP : ¬(TopologyByExample.HasDispersionPoint (spNUYWUXHWCV6D)) :=
  propLogicNXLAYIACK4BU _ _ _ factQOFFD42BFOAP fact5ZIUGMRLDN4F (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spNUYWUXHWCV6D)))
private theorem fact7XNH2EXFZWNF : ¬(TotallyDisconnectedSpace (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ5UWYR3SIGEA («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factGJIJFLHU3EUC : ¬(TotallySeparatedSpace (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4UW7C6AQJIKL («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factUMVILEO7G6Y3 : ¬(ZeroDimensionalSpace (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQS6AUBSVE5MO («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact4W33QKJLBMF6 : ¬(TopologyByExample.ScatteredSpace (spNUYWUXHWCV6D)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factX24VNVBXEIOZ : ¬(DiscreteTopology (spNUYWUXHWCV6D)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact3FNERSLPIMIX : ¬(TopologyByExample.PunctiformSpace (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEZSX6IJH7QXB («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factMMP4C2FD6ZWJ : TopologyByExample.HasCountableDispersionSet (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKKKO7XUVCIYP Shared00.factRX3P67KREOVR («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factZN5WU2JZYHJA : ¬(ContractibleSpace (spNUYWUXHWCV6D)) :=
  propLogicHSOW4744KAQM _ _ factAB7AQYRJP43T (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNUYWUXHWCV6D)))
private theorem factA3FVLVPQO6SH : ¬(TopologyByExample.FixedPointProperty (spNUYWUXHWCV6D)) :=
  propLogicBTI3WTX5LYSO _ _ factNKCMTZOEC3Z4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNUYWUXHWCV6D)))
private theorem factP5OGEVVCYUU3 : ¬(CompactSpace (spNUYWUXHWCV6D)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factG4KDJO5LLPPL : ¬(LocallyCompactSpace (spNUYWUXHWCV6D)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factEPVXJXDIYWEP : ¬(SigmaCompactSpace (spNUYWUXHWCV6D)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact7E6H7WOBFQGG : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK2UO2IWZZCW6 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factE5BODQN4FDTV : ¬(TopologyByExample.HasIsolatedPoint (spNUYWUXHWCV6D)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factAASJN4OWOGP5 Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factGQLFMXQE5OJ6 : ¬(TopologyByExample.HomogeneousSpace (spNUYWUXHWCV6D)) :=
  have _h730 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h731 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicYKPW44Q5KJOU _ _ _ _ _ Shared00.factZ5UWYR3SIGEA Shared00.factV7XBV4C2KWCK («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factCXL4QPH5UV57 : ¬(TopologyByExample.BihomogeneousSpace (spNUYWUXHWCV6D)) :=
  propLogicHSOW4744KAQM _ _ factGQLFMXQE5OJ6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNUYWUXHWCV6D)))
private theorem factRDD6PFGXYYWW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNUYWUXHWCV6D)) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ Shared00.factRAFJHQKEUDSR Shared00.factS3AVZIU5ZFIB Shared00.factAHCI5FDWO6DS Shared00.factGDJQ7ZHE2WSR Shared00.fact7XCY5DW4GZJM («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factESJYUA6BKS3V : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNUYWUXHWCV6D)) :=
  propLogicHSOW4744KAQM _ _ factCXL4QPH5UV57 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNUYWUXHWCV6D)))
private theorem factV6ZLFEBOCOPN : ¬(TopologyByExample.RigidSpace (spNUYWUXHWCV6D)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factP3KWJYBNML7S : SecondCountableTopology (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6NLSTDJXRVRT Shared00.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factDJHK5UV3H3MT : ¬(TopologyByExample.EmbeddableInRealLine (spNUYWUXHWCV6D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYFH4NIZ2WQP3 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOWP7ILNWRPCP : ¬(∃ o : LinearOrder (spNUYWUXHWCV6D), @OrderTopology (spNUYWUXHWCV6D) _ o.toPreorder) := by
  have h746 : (SecondCountableTopology (spNUYWUXHWCV6D)) → (∃ o : LinearOrder (spNUYWUXHWCV6D), @OrderTopology (spNUYWUXHWCV6D) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spNUYWUXHWCV6D)) := by
    clear * -
    let X : Type _ := spNUYWUXHWCV6D
    intro h1 h2
    let : SecondCountableTopology (spNUYWUXHWCV6D) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spNUYWUXHWCV6D))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spNUYWUXHWCV6D))
  have h741 : ¬(∃ o : LinearOrder (spNUYWUXHWCV6D), @OrderTopology (spNUYWUXHWCV6D) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spNUYWUXHWCV6D)) (∃ o : LinearOrder (spNUYWUXHWCV6D), @OrderTopology (spNUYWUXHWCV6D) _ o.toPreorder) (SecondCountableTopology (spNUYWUXHWCV6D)) factP3KWJYBNML7S factDJHK5UV3H3MT h746
  exact h741
private theorem factUP6BKJC56HUW : TopologyByExample.DimAtMostOneSpace (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKVJTNGSLP4CB Shared00.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factXZ4X6LJBB4SY : TopologyByExample.FiniteDimensionalSpace (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJK32BAIFUFZJ Shared00.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factYYYHETRWZICT : TopologyByExample.CountableDimensionalSpace (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLKU56JW3M7VW Shared00.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact6DV45KXLTSLC : TopologyByExample.WeaklyInfiniteDimensionalSpace (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSXZZWI3MCDUN Shared00.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact6NTORNYZVGGP : TopologicalSpace.IsCompletelyMetrizableSpace (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2TC6EJBQUBTF Shared00.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factFIU37XY4QMPF : TopologicalSpace.SeparableSpace (spNUYWUXHWCV6D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRAFJHQKEUDSR Shared00.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem factWNJBNIAKMDSY : ¬(PreconnectedSpace (spMIVJPFVG5VLZ)) :=
  have _h760 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h761 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factLSLCX4AMLILB : ¬(TopologyByExample.PathPreconnectedSpace (spMIVJPFVG5VLZ)) :=
  have _h764 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h765 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factMK6HF2FW3WY5 : ¬(LocallyConnectedSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factWFTOG5D357EH («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factWRL6HZ4ADXVV : ¬(TopologyByExample.BiconnectedSpace (spMIVJPFVG5VLZ)) :=
  propLogicHSOW4744KAQM _ _ factWNJBNIAKMDSY (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spMIVJPFVG5VLZ)))
private theorem fact4KTV7XSXDFDT : ¬(TopologyByExample.HasCountableDispersionSet (spMIVJPFVG5VLZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBCNCWBXL2ZEJ («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factN7M6ZZNP7VAW : ¬(TopologyByExample.HasDispersionPoint (spMIVJPFVG5VLZ)) :=
  propLogicBTI3WTX5LYSO _ _ fact4KTV7XSXDFDT (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spMIVJPFVG5VLZ)))
private theorem factP3QMJGATWFE6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4XY733D32DX7 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factHDWTV5RDUOMU : ¬(TotallyDisconnectedSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSCNYMSIE4XSE («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factHQVMT3A76IQQ : ¬(TotallySeparatedSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJRZPCDVYLCUD («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factMFHMNBEVZ4LZ : ¬(ZeroDimensionalSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTE4NH2KK2RRP («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factBRIG4VQUBKGY : ¬(TopologyByExample.ScatteredSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSJBSB3CXBIAE («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factM73CVTKZYD66 : ¬(DiscreteTopology (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factF5MBDYK5N6Z5 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factNJBHVTV3YD2L : ¬(TopologyByExample.PunctiformSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSIIB7Z2GP5K7 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact2UFLP2MZ7DNV : ¬(ContractibleSpace (spMIVJPFVG5VLZ)) :=
  propLogicHSOW4744KAQM _ _ factLSLCX4AMLILB (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spMIVJPFVG5VLZ)))
private theorem factHYPJOESYHFEN : ¬(TopologyByExample.FixedPointProperty (spMIVJPFVG5VLZ)) :=
  propLogicBTI3WTX5LYSO _ _ factWNJBNIAKMDSY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spMIVJPFVG5VLZ)))
private theorem factLO42ATXAKGAS : ¬(CompactSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSONJCEYCTYS7 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factCFZM7VJFRO2Q : ¬(LocallyCompactSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDK4HSJALCKVC («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact7H4LJURTY7OG : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factH2QKYGLQH4PR Shared00.factLKYMJGTJ3BH2 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factECMUWQNEIEC5 : SigmaCompactSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7H4LJURTY7OG Shared00.factFETKBAD3354F («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factLWIIFFHYSXZG : ¬(TopologyByExample.NowhereLocallyCompactSpace (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDOMPDCAX5SAO («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact5LUVEV6ARWSH : ¬(TopologyByExample.HasIsolatedPoint (spMIVJPFVG5VLZ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factW2PVDG2UCGSL Shared00.factTUWJNP6NBKS3 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factNGKLF26EGDWW : ¬(TopologyByExample.HomogeneousSpace (spMIVJPFVG5VLZ)) :=
  have _h806 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h807 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogicVSCBQ75JP7AR _ _ _ _ _ fact4SBQH62YBBPQ Shared00.factDK4HSJALCKVC («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factUSOA23ZE3FTM : ¬(TopologyByExample.BihomogeneousSpace (spMIVJPFVG5VLZ)) :=
  propLogicHSOW4744KAQM _ _ factNGKLF26EGDWW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMIVJPFVG5VLZ)))
private theorem factKKWQEFYDB2KI : SecondCountableTopology (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWHGOCHSCTOPR Shared00.factBMXGYPAQDUZS («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factY47HGTATFSN3 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.factJODATFTY4GTQ (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factY2YM2MDILA7N : T2Space (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factY47HGTATFSN3 Shared00.factAUVPJGEVPRBA («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact5ZOYFDVLALF4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spMIVJPFVG5VLZ)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factECMUWQNEIEC5 factKKWQEFYDB2KI factY2YM2MDILA7N factCFZM7VJFRO2Q (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spMIVJPFVG5VLZ)))
private theorem factMLUW3V3CBVRY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMIVJPFVG5VLZ)) :=
  propLogicHSOW4744KAQM _ _ factUSOA23ZE3FTM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spMIVJPFVG5VLZ)))
private theorem factBGJ4QVAKQIX2 : ¬(TopologyByExample.RigidSpace (spMIVJPFVG5VLZ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFGUKISERWQOX («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factP2OVKMDH7PIR : ¬(TopologyByExample.EmbeddableInRealLine (spMIVJPFVG5VLZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIBCYRCEP7Y4L («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVFA6IY3WSCN5 : ¬(∃ o : LinearOrder (spMIVJPFVG5VLZ), @OrderTopology (spMIVJPFVG5VLZ) _ o.toPreorder) := by
  have h826 : (SecondCountableTopology (spMIVJPFVG5VLZ)) → (∃ o : LinearOrder (spMIVJPFVG5VLZ), @OrderTopology (spMIVJPFVG5VLZ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spMIVJPFVG5VLZ)) := by
    clear * -
    let X : Type _ := spMIVJPFVG5VLZ
    intro h1 h2
    let : SecondCountableTopology (spMIVJPFVG5VLZ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spMIVJPFVG5VLZ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spMIVJPFVG5VLZ))
  have h823 : ¬(∃ o : LinearOrder (spMIVJPFVG5VLZ), @OrderTopology (spMIVJPFVG5VLZ) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spMIVJPFVG5VLZ)) (∃ o : LinearOrder (spMIVJPFVG5VLZ), @OrderTopology (spMIVJPFVG5VLZ) _ o.toPreorder) (SecondCountableTopology (spMIVJPFVG5VLZ)) factKKWQEFYDB2KI factP2OVKMDH7PIR h826
  exact h823
private theorem factZOR3JM3473SJ : TopologyByExample.DimAtMostOneSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMXSPFSYQVGWX Shared00.factSVMP3CPFYO6I («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factA63M3HIRRGQA : TopologyByExample.FiniteDimensionalSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBXRNJ6674D2X Shared00.factIRW7MICXJ34S («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact64HPXPVU3NQ4 : TopologyByExample.CountableDimensionalSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUASZ7O7II5JX Shared00.factVIBGQRQE7FC7 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact6DXKHCOL27K5 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSHKVWXFFGCNI Shared00.factDIHK45WLBMH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factOCKXXWZNFZO7 : TopologicalSpace.IsCompletelyMetrizableSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSJIAR5TQODOH Shared00.fact77HVQH2P7HGV («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem factA2NIKBY3BYL5 : TopologicalSpace.SeparableSpace (spMIVJPFVG5VLZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6KLGKMT6W7RE Shared00.factHF3QPKAZA6Z5 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR2NSMRIJRRFH : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h842 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h842
  have h841 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h841
private theorem factJ3SOJNDAU6GS : ¬(PreconnectedSpace (spSRLWX32YKHB2)) :=
  have _h840 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h843 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact4UI4SXS6VSWW : ¬(TopologyByExample.PathPreconnectedSpace (spSRLWX32YKHB2)) :=
  have _h846 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h847 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact3XLHOKDYDNR6 : ¬(LocallyConnectedSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factH56YNGBZW4SX («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factXJWUYIVQ2JJV : ¬(TopologyByExample.BiconnectedSpace (spSRLWX32YKHB2)) :=
  propLogicHSOW4744KAQM _ _ factJ3SOJNDAU6GS (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spSRLWX32YKHB2)))
private theorem factQDZFY2AXBN7E : ¬(TopologyByExample.HasDispersionPoint (spSRLWX32YKHB2)) :=
  propLogicBTI3WTX5LYSO _ _ factXJWUYIVQ2JJV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spSRLWX32YKHB2)))
private theorem factPGZIQ2KIKSNK : TopologyByExample.TotallyPathDisconnectedSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJCZ35ZFMFRNB Shared00.factVWOYLOAGXUM6 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factCVIAS7GU74A4 : ¬(TotallyDisconnectedSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factOHDXB27XANVC («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact3QNHHHDPFRAG : ¬(TotallySeparatedSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factT6QO53D2KP47 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factACSE3VHRFFTV : ¬(ZeroDimensionalSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factU27K4OQZXCLS («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factEFUZEO4S5XXV : ¬(TopologyByExample.ScatteredSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factTZBHT6SAUFWG («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factA5LOPCR73PRX : ¬(DiscreteTopology (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact3ZNBW4AQ7GRZ («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYKHP6MJSUH5I : TopologyByExample.PunctiformSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOGXKZLBEGCID Shared00.fact6EMHM6R5ADSH («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factY2IOVTKXEIDO : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPEULGKFQDCFQ Shared00.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factZFJNVWCWT5VT : TopologyByExample.HasCountableDispersionSet (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factKU2H6NZE5NYX factY2IOVTKXEIDO («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact6DF5ASKXRWVT : ¬(ContractibleSpace (spSRLWX32YKHB2)) :=
  propLogicHSOW4744KAQM _ _ fact4UI4SXS6VSWW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spSRLWX32YKHB2)))
private theorem fact24U6CI2LZ6YO : ¬(TopologyByExample.FixedPointProperty (spSRLWX32YKHB2)) :=
  propLogicBTI3WTX5LYSO _ _ factJ3SOJNDAU6GS (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spSRLWX32YKHB2)))
private theorem factX2EO7ERX4V4X : ¬(CompactSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYHD3EEAJGTAH («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factSFNC6VYJZAB6 : ¬(LocallyCompactSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factZXZ4M6MKOT5B («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact7Z3UEFC3NMGG : ¬(SigmaCompactSpace (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factIDNRMFDNLWA6 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact7Y77F2LWEHUQ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spSRLWX32YKHB2)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factKAOLUCBXMVRF («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factLAGV2JRO7Q7T : TopologyByExample.HasIsolatedPoint (spSRLWX32YKHB2) :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared00.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factK5PM52NNEHAL : ¬(TopologyByExample.HomogeneousSpace (spSRLWX32YKHB2)) :=
  have _h888 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h889 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared00.factOHDXB27XANVC Shared00.factOSRRHYEQXR2J («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact5QJGC6DXOBMX : ¬(TopologyByExample.BihomogeneousSpace (spSRLWX32YKHB2)) :=
  propLogicHSOW4744KAQM _ _ factK5PM52NNEHAL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spSRLWX32YKHB2)))
private theorem factGDNQNQ5T7O6B : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spSRLWX32YKHB2)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared00.factNRP4OC3XQU7A Shared00.factKBEQPFTFIFYF Shared00.factAWDVYZ2Y7CAJ Shared00.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factBVVPD7PQNUWM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spSRLWX32YKHB2)) :=
  propLogicHSOW4744KAQM _ _ fact5QJGC6DXOBMX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spSRLWX32YKHB2)))
private theorem factANVRPWEEYMD6 : ¬(TopologyByExample.RigidSpace (spSRLWX32YKHB2)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.factRWUKDKPIDJHH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factQ4X3NUHVO66G : SecondCountableTopology (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factNRP4OC3XQU7A Shared00.factKBEQPFTFIFYF («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factRX74WZXA55VX : ¬(TopologyByExample.EmbeddableInRealLine (spSRLWX32YKHB2)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factJSFD5OK2IPQO («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHKUK64EFLH4D : ¬(∃ o : LinearOrder (spSRLWX32YKHB2), @OrderTopology (spSRLWX32YKHB2) _ o.toPreorder) := by
  have h904 : (SecondCountableTopology (spSRLWX32YKHB2)) → (∃ o : LinearOrder (spSRLWX32YKHB2), @OrderTopology (spSRLWX32YKHB2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spSRLWX32YKHB2)) := by
    clear * -
    let X : Type _ := spSRLWX32YKHB2
    intro h1 h2
    let : SecondCountableTopology (spSRLWX32YKHB2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spSRLWX32YKHB2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spSRLWX32YKHB2))
  have h899 : ¬(∃ o : LinearOrder (spSRLWX32YKHB2), @OrderTopology (spSRLWX32YKHB2) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spSRLWX32YKHB2)) (∃ o : LinearOrder (spSRLWX32YKHB2), @OrderTopology (spSRLWX32YKHB2) _ o.toPreorder) (SecondCountableTopology (spSRLWX32YKHB2)) factQ4X3NUHVO66G factRX74WZXA55VX h904
  exact h899
private theorem factX6PKPOXCCO2Y : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTQ6OAF7PQ67I Shared00.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact66Z6UO54HJRF : TopologyByExample.DimAtMostOneSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJLHSEGYPENOU factX6PKPOXCCO2Y («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factXLQGURAMWDRZ : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAGRDPTRTZ7RO Shared00.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factYLBIA7LZ2ODV : TopologyByExample.FiniteDimensionalSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factKUFNVX2H4YQG factXLQGURAMWDRZ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factR5AVA5LCXQYV : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKJGLG433DHP4 Shared00.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factOIQT7SMAQNBD : TopologyByExample.CountableDimensionalSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factZHCPTPBRBIXD factR5AVA5LCXQYV («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMRHFEL7FSZ2M : TopologyByExample.WeaklyInfiniteDimensionalSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYYWKN2JSABOW Shared00.factVRYZNRSDMI34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factUN6LCBV37YHP : TopologicalSpace.IsCompletelyMetrizableSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYGLOMGWWZNAP Shared00.factXPFJ3HT7GN76 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factRYD7IKBMIDIE : TopologicalSpace.SeparableSpace (spSRLWX32YKHB2) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factMFEDOZNEP6IZ Shared00.fact2D6PAETS5VQN («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factTNQFVQAAPIJG : ¬(PreconnectedSpace (spVNZPP2FPNA6F)) :=
  have _h924 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h925 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factH7N3YTAI4GMG : ¬(TopologyByExample.PathPreconnectedSpace (spVNZPP2FPNA6F)) :=
  have _h928 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h929 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factQ4AYNVVTPGOW : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h933 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h934 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact7Z2LOCDCNYIQ : ¬(LocallyConnectedSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQ4AYNVVTPGOW («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factQY3FEHOERHCV : ¬(TopologyByExample.BiconnectedSpace (spVNZPP2FPNA6F)) :=
  propLogicHSOW4744KAQM _ _ factTNQFVQAAPIJG (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spVNZPP2FPNA6F)))
private theorem factFWTEOW6XEFSN : ¬(TopologyByExample.HasCountableDispersionSet (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBCNCWBXL2ZEJ («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem fact7QWROFZGV74U : ¬(TopologyByExample.HasDispersionPoint (spVNZPP2FPNA6F)) :=
  propLogicBTI3WTX5LYSO _ _ factFWTEOW6XEFSN (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spVNZPP2FPNA6F)))
private theorem fact52VJJWP6PMAM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPDWEVWCFDQNH («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factPWA42L7TIB43 : ¬(TotallyDisconnectedSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5V67AURSBOQR («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factUMTHMX2EW26H : ¬(TotallySeparatedSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSK7DPXAE2V2H («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factLQLG7XNAAPNK : ¬(ZeroDimensionalSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM7L2FK22O2MD («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factPKAMQTGO2AYN : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h953 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h954 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact6C6A2AJMZTDS : ¬(TopologyByExample.ScatteredSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPKAMQTGO2AYN («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem fact3KRUHEFSTKZ2 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h959 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFMFBO3QBI4TO _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact2H2M2SPXVPYJ : ¬(DiscreteTopology (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3KRUHEFSTKZ2 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factFPH2TXIC4G5W : ¬(TopologyByExample.PunctiformSpace (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTQBRA5475KYZ («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem fact4Z3HTNMLEYQE : ¬(ContractibleSpace (spVNZPP2FPNA6F)) :=
  propLogicHSOW4744KAQM _ _ factH7N3YTAI4GMG (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spVNZPP2FPNA6F)))
private theorem factZ2IINDI5A3WZ : ¬(TopologyByExample.FixedPointProperty (spVNZPP2FPNA6F)) :=
  propLogicBTI3WTX5LYSO _ _ factTNQFVQAAPIJG (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spVNZPP2FPNA6F)))
private theorem factULYFO2OLS2GN : ¬(CompactSpace (spVNZPP2FPNA6F)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factDFIRWAXJDCI6 : LocallyCompactSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4SBQH62YBBPQ Shared00.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem fact77YOJQDB5TSK : SigmaCompactSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7H4LJURTY7OG Shared00.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factDOKGALSAGXNJ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVNZPP2FPNA6F)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factJDCBJSIQG5TF : TopologyByExample.HasIsolatedPoint (spVNZPP2FPNA6F) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factFO26QQKUVH4P : ¬(TopologyByExample.HomogeneousSpace (spVNZPP2FPNA6F)) :=
  have _h979 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h980 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicTFPEMK7M3Q2Y _ _ _ factQ4AYNVVTPGOW Shared00.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factRP4O3MR2F5T7 : ¬(TopologyByExample.BihomogeneousSpace (spVNZPP2FPNA6F)) :=
  propLogicHSOW4744KAQM _ _ factFO26QQKUVH4P (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVNZPP2FPNA6F)))
private theorem factYE5RXJ4QQBGL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVNZPP2FPNA6F)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ fact6KLGKMT6W7RE Shared00.factDA5EWWZ2Q4L7 factW2PVDG2UCGSL Shared00.factRSWT63ZE73VV fact4S6DWTFOIMW3 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factF7Z7YKTMH5VW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVNZPP2FPNA6F)) :=
  propLogicHSOW4744KAQM _ _ factRP4O3MR2F5T7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVNZPP2FPNA6F)))
private theorem fact6P3RVLOIMWR5 : ¬(TopologyByExample.RigidSpace (spVNZPP2FPNA6F)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factBMMXNG5T6ISM : SecondCountableTopology (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWHGOCHSCTOPR Shared00.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factJT4HXBYCXVMT : ¬(TopologyByExample.EmbeddableInRealLine (spVNZPP2FPNA6F)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLCWV7TFFJW4C («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6MOKIDNFXEYZ : ¬(∃ o : LinearOrder (spVNZPP2FPNA6F), @OrderTopology (spVNZPP2FPNA6F) _ o.toPreorder) := by
  have h995 : (SecondCountableTopology (spVNZPP2FPNA6F)) → (∃ o : LinearOrder (spVNZPP2FPNA6F), @OrderTopology (spVNZPP2FPNA6F) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spVNZPP2FPNA6F)) := by
    clear * -
    let X : Type _ := spVNZPP2FPNA6F
    intro h1 h2
    let : SecondCountableTopology (spVNZPP2FPNA6F) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spVNZPP2FPNA6F))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spVNZPP2FPNA6F))
  have h990 : ¬(∃ o : LinearOrder (spVNZPP2FPNA6F), @OrderTopology (spVNZPP2FPNA6F) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spVNZPP2FPNA6F)) (∃ o : LinearOrder (spVNZPP2FPNA6F), @OrderTopology (spVNZPP2FPNA6F) _ o.toPreorder) (SecondCountableTopology (spVNZPP2FPNA6F)) factBMMXNG5T6ISM factJT4HXBYCXVMT h995
  exact h990
private theorem factEE3AXU4Z2PJX : TopologyByExample.DimAtMostOneSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMXSPFSYQVGWX Shared00.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem fact6CHLBZPYBR3F : TopologyByExample.FiniteDimensionalSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBXRNJ6674D2X Shared00.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factWHUUSHTTH62F : TopologyByExample.CountableDimensionalSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUASZ7O7II5JX Shared00.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factOJWSNWSEXLRE : TopologyByExample.WeaklyInfiniteDimensionalSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSHKVWXFFGCNI Shared00.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factWZVGXR7MIKYV : TopologicalSpace.IsCompletelyMetrizableSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSJIAR5TQODOH Shared00.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factWPLOAIADFWOM : TopologicalSpace.SeparableSpace (spVNZPP2FPNA6F) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6KLGKMT6W7RE Shared00.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (ℕ)))
private theorem factQ3SLHI3VIGZD : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h1009 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1010 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factZTQJHXTHCGUO : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h1013 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1014 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factX32NLMAHFGWW : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factXITHUNMFUN5S : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factQ3SLHI3VIGZD (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact53UO2F2E76JD : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5GLI347YJ3VN Shared00.fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factXMEK3QJDUOQB : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.fact3XDCPFZ2Y5CU («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
private theorem fact3O42237VU7CD : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6XSIBGJM5SVG _ _ _ factXMEK3QJDUOQB Shared00.factU3N3TVTXNVRE («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact22UB5QPRYKUA : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicNDFIW4KYMVYV _ _ _ fact53UO2F2E76JD fact3O42237VU7CD (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem factVY2TJF6GCUA6 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJENTAEOU43NR Shared00.factNP27VFGVYMOH («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factHEY6IWOGDPPY : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factV7XBV4C2KWCK («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factXVIM4DI57N57 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factHLFWBCIC7ETO («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact2EKWCBV53FVV : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXVIM4DI57N57 Shared00.factJBM57BVFZCP3 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factI5UIXM54K2U2 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGEQMZFXENIYF Shared00.factTIHFQXKXT73R («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factBQ5I5I2XYFK2 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factYIRLZOXFPDMV : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factGWJNV6QDBFWR : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factY2RQGTUFGCS6 Shared00.factEMKLXKW74JXR («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factPJTC6LY7CU6T : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOILS73XWGSG5 Shared00.factRX3P67KREOVR («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factNBZQQBNCT65P : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factZTQJHXTHCGUO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem factUOO3IHJN4MC7 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factQ3SLHI3VIGZD (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem factFHZNOOMMA4QZ : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factYRO2FJWXBPXY : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact5FSDQ2UGRTVX : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factEHPCYZCW73ZE : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factRAZQNISQXMAR : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.fact3U4CR55TYHCD Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factRXZHA7T6D6EX : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h1061 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1062 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicVSCBQ75JP7AR _ _ _ _ _ Shared00.factTTOL2UZI6OBG Shared00.factHT7FBYJWUBAC («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factF26VWAANQCKJ : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factRXZHA7T6D6EX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem factGFKY6UA6QS2E : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factVDT2UMRDJT5N Shared00.factRHPS45AXKOVD (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factNXPRDXUC63VF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factF26VWAANQCKJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem factXFTSSYQVMJB6 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factPHDUNKXZ3QW3 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLBAWDGZKRZUW : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1075 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h1072 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) factI5UIXM54K2U2 factPHDUNKXZ3QW3 fact53UO2F2E76JD h1075
    exact h1072
private theorem factJOHZBHW2UYQ7 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factO6WFHAJMKSQZ Shared00.factI6J5PHW6NQ4D («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factB6VCBHB6N7A5 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5VIXBCMLH6JQ Shared00.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factGQIOHBPJVI27 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5SAU2OFNOG4O Shared00.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factDB2JVF63LWUX : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact7IE5U2VLU7GR : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHCNIYY7Z4PX2 Shared00.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factCKELAEDJ7IZR : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factP7ETVX6BQUQF : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h1091 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1091
private theorem factLIYJRITU3IMN : ¬(PreconnectedSpace (spDXB3NIHWYP5T)) :=
  have _h1092 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1093 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factMNO6YWADVY7D : ¬(TopologyByExample.PathPreconnectedSpace (spDXB3NIHWYP5T)) :=
  have _h1096 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1097 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factKKRTZSTH62TP : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
private theorem factIUNPQNZ5O22V : ¬(LocallyConnectedSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factHQWKMA6GF25W : ¬(TopologyByExample.BiconnectedSpace (spDXB3NIHWYP5T)) :=
  propLogicHSOW4744KAQM _ _ factLIYJRITU3IMN (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spDXB3NIHWYP5T)))
private theorem factQBD74YLQF27H : ¬(TopologyByExample.HasDispersionPoint (spDXB3NIHWYP5T)) :=
  propLogicBTI3WTX5LYSO _ _ factHQWKMA6GF25W (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spDXB3NIHWYP5T)))
private theorem factCW2LSKM4JQHR : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem factISVTZNEJCY4N : TopologyByExample.TotallyPathDisconnectedSpace (spDXB3NIHWYP5T) :=
  propLogicWZFWVUAVDWQS _ _ _ factCW2LSKM4JQHR Shared00.factHXPMKIAFROSB («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factUV4KA7RV6MZG : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact622PVBA4SBBF : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factJIUE7I6OIGDZ : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factUV4KA7RV6MZG fact622PVBA4SBBF (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact4VI22SI7VZVO : ¬(TotallyDisconnectedSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factAWRYIDTPCTX7 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJIUE7I6OIGDZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factZXQVDVNWEON2 : ¬(TotallySeparatedSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factAUU37Q44PXNP : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
private theorem factEQH5WUTUZNOH : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCW2LSKM4JQHR (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTPWDQDKYGIOL : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
private theorem factSFOY7CFT7Z7L : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factAUU37Q44PXNP factEQH5WUTUZNOH factTPWDQDKYGIOL (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factN2ZFZ4IFYMJA : ¬(ZeroDimensionalSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factEUAVOGUMJNTK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factEQH5WUTUZNOH factJIUE7I6OIGDZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factRY7KRM3PX3PR : ¬(TopologyByExample.ScatteredSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factIYRNZZ35ZLXX : ¬(DiscreteTopology (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factU7327HKGUHSV : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem factSEMMC6QQEHLR : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factU7327HKGUHSV factJIUE7I6OIGDZ (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact5ERPUNCXEXS5 : ¬(TopologyByExample.PunctiformSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factXBL5ONLQSMEH : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
private theorem factIX6TFHF5LSGJ : TopologyByExample.HasCountableDispersionSet (spDXB3NIHWYP5T) :=
  propLogicWZFWVUAVDWQS _ _ _ factXBL5ONLQSMEH Shared00.factFOTLYE3KENGR («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factRIPIQV7GHCRD : ¬(ContractibleSpace (spDXB3NIHWYP5T)) :=
  propLogicHSOW4744KAQM _ _ factMNO6YWADVY7D (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spDXB3NIHWYP5T)))
private theorem fact3IQHK6663HEE : ¬(TopologyByExample.FixedPointProperty (spDXB3NIHWYP5T)) :=
  propLogicBTI3WTX5LYSO _ _ factLIYJRITU3IMN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spDXB3NIHWYP5T)))
private theorem factABPK5KX5TLAK : ¬(CompactSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factBLQNIO7V25WD («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7F26WXPBIQDT : ¬(LocallyCompactSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP7SN3OIRVANH («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factXHSDRSR3IGII : ¬(SigmaCompactSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJ3RD2MZJFX3K («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factQ5NARYJ4MMAP : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factJL2QIJHVGCFW : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  have _h1149 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  propLogic27A7SAUGIGCQ _ _ factQ5NARYJ4MMAP (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factH254UMHYCSDE : ¬(TopologyByExample.NowhereLocallyCompactSpace (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factOHMDUKIAX422 : TopologyByExample.HasIsolatedPoint (spDXB3NIHWYP5T) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.fact47UK34ZFU3HM («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWNDK3JCD7CCY : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h1155 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1155
private theorem factY7E74ISRNIWS : ¬(TopologyByExample.HomogeneousSpace (spDXB3NIHWYP5T)) :=
  have _h1156 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h1157 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ factUV4KA7RV6MZG Shared00.factC4AZTVB7FEHL («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factSPRQIBZBFNWK : ¬(TopologyByExample.BihomogeneousSpace (spDXB3NIHWYP5T)) :=
  propLogicHSOW4744KAQM _ _ factY7E74ISRNIWS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spDXB3NIHWYP5T)))
private theorem factZUY77FSDSHP3 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factYCSOWUEIGPXK : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem factDWUIPDWQWU43 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factYCSOWUEIGPXK factQ5NARYJ4MMAP (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factHE6LE45Y37F6 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factXMTYVT6CG4BP : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factHE6LE45Y37F6 factQ5NARYJ4MMAP (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factBXU7VZ65J2CQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ factDWUIPDWQWU43 factZUY77FSDSHP3 factUV4KA7RV6MZG factXMTYVT6CG4BP factKKRTZSTH62TP (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factCPWMLYUSPZHC : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spDXB3NIHWYP5T)) :=
  have _h1172 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h1173 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicPAVYAJCRGYYI _ _ _ _ _ _ _ _ _ _ _ factZUY77FSDSHP3 Shared00.factKKQ7LAOY4JZI factUV4KA7RV6MZG Shared00.factC4AZTVB7FEHL factBXU7VZ65J2CQ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact4DVOONQX5FF2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDXB3NIHWYP5T)) :=
  propLogicHSOW4744KAQM _ _ factSPRQIBZBFNWK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spDXB3NIHWYP5T)))
private theorem factPIKSUA5K2ZUW : ¬(TopologyByExample.RigidSpace (spDXB3NIHWYP5T)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factVVKQ4V77LHBC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact5YARNPRLG3ZA : SecondCountableTopology (spDXB3NIHWYP5T) :=
  propLogicWZFWVUAVDWQS _ _ _ factAUU37Q44PXNP Shared00.factFJEZG4KTESZG («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factFRS7R7HYNML5 : ¬(TopologyByExample.EmbeddableInRealLine (spDXB3NIHWYP5T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBNXSXMX7SUVE : ¬(∃ o : LinearOrder (spDXB3NIHWYP5T), @OrderTopology (spDXB3NIHWYP5T) _ o.toPreorder) := by
  have h1184 : (SecondCountableTopology (spDXB3NIHWYP5T)) → (∃ o : LinearOrder (spDXB3NIHWYP5T), @OrderTopology (spDXB3NIHWYP5T) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spDXB3NIHWYP5T)) := by
    clear * -
    let X : Type _ := spDXB3NIHWYP5T
    intro h1 h2
    let : SecondCountableTopology (spDXB3NIHWYP5T) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spDXB3NIHWYP5T))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spDXB3NIHWYP5T))
  have h1179 : ¬(∃ o : LinearOrder (spDXB3NIHWYP5T), @OrderTopology (spDXB3NIHWYP5T) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spDXB3NIHWYP5T)) (∃ o : LinearOrder (spDXB3NIHWYP5T), @OrderTopology (spDXB3NIHWYP5T) _ o.toPreorder) (SecondCountableTopology (spDXB3NIHWYP5T)) fact5YARNPRLG3ZA factFRS7R7HYNML5 h1184
  exact h1179
private theorem factSDNZD2W4WGVH : ¬(TopologyByExample.DimAtMostOneSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2FIUR2SU7JSB («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact72MQLQLYWFJO : ¬(TopologyByExample.FiniteDimensionalSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNZKI5HY4CGPF («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact52NX757I6NCI : ¬(TopologyByExample.CountableDimensionalSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factM6J66YFFA5PK («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factO7TPXNEFV3FO : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spDXB3NIHWYP5T)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXXBER7L7FV5J («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factDJFQQCMUTCKY : TopologicalSpace.IsCompletelyMetrizableSpace (spDXB3NIHWYP5T) :=
  propLogicWZFWVUAVDWQS _ _ _ factDWUIPDWQWU43 Shared00.factIMR7GZXSBMUH («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factI7DUG2MYPV5P : TopologicalSpace.SeparableSpace (spDXB3NIHWYP5T) :=
  propLogicWZFWVUAVDWQS _ _ _ factZUY77FSDSHP3 Shared00.factKKQ7LAOY4JZI («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h1198 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1198
private theorem factBWMCFMXLWXVX : ¬(PreconnectedSpace (spNDO3TUWCADCI)) :=
  have _h1199 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1200 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7FV3KDXYMKTO : ¬(TopologyByExample.PathPreconnectedSpace (spNDO3TUWCADCI)) :=
  have _h1203 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1204 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factMD6TFBFIWMFM : ¬(LocallyConnectedSpace (spNDO3TUWCADCI)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.fact465TE6HFX35A («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact2CVSZBXEZ3MC : ¬(TopologyByExample.BiconnectedSpace (spNDO3TUWCADCI)) :=
  propLogicHSOW4744KAQM _ _ factBWMCFMXLWXVX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNDO3TUWCADCI)))
private theorem fact2FRONINJGANA : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factL73DXUMZQPIH : T1Space (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 fact2FRONINJGANA («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factMLCUT2EZCLDL : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factJKBRDX7P3K7W : ¬(TopologyByExample.HasDispersionPoint (spNDO3TUWCADCI)) :=
  propLogicNXLAYIACK4BU _ _ _ factL73DXUMZQPIH factMLCUT2EZCLDL (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spNDO3TUWCADCI)))
private theorem factZCZCKJGGUAB4 : ¬(TotallyDisconnectedSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factZC3F3JTOXYXF : ¬(TotallySeparatedSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factXT4RPMFXEKOA : ¬(ZeroDimensionalSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factCDVXIODXKHTV : ¬(TopologyByExample.ScatteredSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factGZT2TUYGJF2H : ¬(DiscreteTopology (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factY5ZYB2IDTCPR : ¬(TopologyByExample.PunctiformSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factFECYSSMCUBHK : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOILS73XWGSG5 Shared00.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factHIFG5522VQI4 : TopologyByExample.HasCountableDispersionSet (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 factFECYSSMCUBHK («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factTYVOC2RRUS2K : ¬(ContractibleSpace (spNDO3TUWCADCI)) :=
  propLogicHSOW4744KAQM _ _ fact7FV3KDXYMKTO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNDO3TUWCADCI)))
private theorem factR6Y3LJTHGYKT : ¬(TopologyByExample.FixedPointProperty (spNDO3TUWCADCI)) :=
  propLogicBTI3WTX5LYSO _ _ factBWMCFMXLWXVX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNDO3TUWCADCI)))
private theorem factRLIKHMD72AW5 : ¬(CompactSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factVQ6IHKRLCLYC : LocallyCompactSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factR2WCL74NM3XT Shared00.factY4BPNAGF6XZL («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factLOQ56BXMUOGY : SigmaCompactSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factG66A6Z3PRNCO («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact5P2SIDAYM4N4 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNDO3TUWCADCI)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factVDCXJ6R2BIMT : TopologyByExample.HasIsolatedPoint (spNDO3TUWCADCI) :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared00.factRWN65DZ5Z2L4 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact6LVHOP7H56SJ : ¬(TopologyByExample.HomogeneousSpace (spNDO3TUWCADCI)) :=
  have _h1249 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1250 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO Shared00.fact465TE6HFX35A («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factUAXTIIDOZS6O : ¬(TopologyByExample.BihomogeneousSpace (spNDO3TUWCADCI)) :=
  propLogicHSOW4744KAQM _ _ fact6LVHOP7H56SJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNDO3TUWCADCI)))
private theorem factINZF2DEMNNX7 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVDT2UMRDJT5N Shared00.fact5KWQUD5MS5TH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factDCOKQ4CLA6RH : TopologyByExample.CountableDenseHomogeneousSpace (spNDO3TUWCADCI) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared00.factQAHQQ64WXGSH factINZF2DEMNNX7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact6D5C5ARTSP5I : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNDO3TUWCADCI)) :=
  propLogicHSOW4744KAQM _ _ factUAXTIIDOZS6O (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNDO3TUWCADCI)))
private theorem factWU3A2RWUUTGE : ¬(TopologyByExample.RigidSpace (spNDO3TUWCADCI)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factJHCMLE6LJ6LQ : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGEQMZFXENIYF Shared00.factBDRKDOJASCVW («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC5DAE5OHRCKL : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1266 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h1263 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) factJHCMLE6LJ6LQ Shared00.factE2AKYU7XNLNP fact2FRONINJGANA h1266
    exact h1263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNUSAO37JBCHW : ∃ o : LinearOrder (spNDO3TUWCADCI), @OrderTopology (spNDO3TUWCADCI) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1267 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (spNDO3TUWCADCI), @OrderTopology (spNDO3TUWCADCI) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (spNDO3TUWCADCI), @OrderTopology (spNDO3TUWCADCI) _ o.toPreorder)))
    have h1262 : ∃ o : LinearOrder (spNDO3TUWCADCI), @OrderTopology (spNDO3TUWCADCI) _ o.toPreorder := propLogicJWH4TIG4ILL7 (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (spNDO3TUWCADCI), @OrderTopology (spNDO3TUWCADCI) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV factC5DAE5OHRCKL Shared00.factORBRTPO755C3 Shared00.factSUKWDB4SKV4D h1267
    exact h1262
private theorem factUFDXS6UFKQAK : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factO6WFHAJMKSQZ Shared00.factBT6N3LDMDCVD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factFW75MAIR45TF : TopologyByExample.EmbeddableInRealLine (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factUFDXS6UFKQAK («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factGOMPEDN2NDWE : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5VIXBCMLH6JQ Shared00.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factXO2GXT7OESFU : TopologyByExample.DimAtMostOneSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW factGOMPEDN2NDWE («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factGBYGV7RMWOP3 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5SAU2OFNOG4O Shared00.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factQZFFSJPTZS6C : TopologyByExample.FiniteDimensionalSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR factGBYGV7RMWOP3 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7HKMDP2BWA5T : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factX3BPNNDSTI26 : TopologyByExample.CountableDimensionalSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ fact7HKMDP2BWA5T («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factR3LVFXDN6BFP : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factHCNIYY7Z4PX2 Shared00.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factQ42C5BY4ZZYG : TopologyByExample.WeaklyInfiniteDimensionalSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA factR3LVFXDN6BFP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factRYEU3PBC56CO : TopologicalSpace.IsCompletelyMetrizableSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC Shared00.fact5GSDMTWT664V («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact62ZVEALYASZX : TopologicalSpace.SeparableSpace (spNDO3TUWCADCI) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 Shared00.factO6GCY7QBHPJC («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact66SEUB2YLQMB : ¬(PreconnectedSpace (sp33UQL6MI6PO3)) :=
  have _h1293 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1294 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factPP666BM6UFUC : ¬(TopologyByExample.PathPreconnectedSpace (sp33UQL6MI6PO3)) :=
  have _h1297 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1298 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact3YB4BDHPK7TU : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIEUOMISJKKDM («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factD24PL6DLPSLO : ¬(LocallyConnectedSpace (sp33UQL6MI6PO3)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact3YB4BDHPK7TU («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factUP7W3BNZD2II : ¬(TopologyByExample.BiconnectedSpace (sp33UQL6MI6PO3)) :=
  propLogicHSOW4744KAQM _ _ fact66SEUB2YLQMB (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp33UQL6MI6PO3)))
private theorem fact7KL3QTTS64OP : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factP72PPWU4RBKB Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factMJYDFTZ7YM2P : T1Space (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 fact7KL3QTTS64OP («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact4HQHU5544N2F : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factWIICGWNQF33O : ¬(TopologyByExample.HasDispersionPoint (sp33UQL6MI6PO3)) :=
  propLogicNXLAYIACK4BU _ _ _ factMJYDFTZ7YM2P fact4HQHU5544N2F (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp33UQL6MI6PO3)))
private theorem factJTSLCA3IF4SV : ¬(TotallyDisconnectedSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact57PXZ7XV3GRT : ¬(TotallySeparatedSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact2F3QCOKP46WM : ¬(ZeroDimensionalSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factG3JEZO6A53BN : ¬(TopologyByExample.ScatteredSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factHD47OMK3ZTXN : ¬(DiscreteTopology (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factQ7BHQS25MWM2 : ¬(TopologyByExample.PunctiformSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factTXOV3WSFRWU5 : TopologyByExample.HasCountableDispersionSet (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 factY2IOVTKXEIDO («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factPV5IPGT46MKV : ¬(ContractibleSpace (sp33UQL6MI6PO3)) :=
  propLogicHSOW4744KAQM _ _ factPP666BM6UFUC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp33UQL6MI6PO3)))
private theorem factMSJRDP2U6GUP : ¬(TopologyByExample.FixedPointProperty (sp33UQL6MI6PO3)) :=
  propLogicBTI3WTX5LYSO _ _ fact66SEUB2YLQMB (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp33UQL6MI6PO3)))
private theorem factWY5DU42KY3QJ : ¬(CompactSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factC5LP3N7423YK : LocallyCompactSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factR2WCL74NM3XT Shared00.factTWZUSZ2CBNCQ («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factUZTV7NQGKBJX : SigmaCompactSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factAQ6LS4BNMSKJ («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact5MY72J6P3HGZ : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp33UQL6MI6PO3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factY6VD3ZQC5TL5 : TopologyByExample.HasIsolatedPoint (sp33UQL6MI6PO3) :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared00.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factQDUITZQNZHTF : ¬(TopologyByExample.HomogeneousSpace (sp33UQL6MI6PO3)) :=
  have _h1343 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1344 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO fact3YB4BDHPK7TU («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factBIMOTKENT56H : ¬(TopologyByExample.BihomogeneousSpace (sp33UQL6MI6PO3)) :=
  propLogicHSOW4744KAQM _ _ factQDUITZQNZHTF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp33UQL6MI6PO3)))
private theorem fact7XK6RDMUNMHB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp33UQL6MI6PO3)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared00.factLYEEXVTCGFNW Shared00.factKBEQPFTFIFYF Shared00.factAWDVYZ2Y7CAJ Shared00.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYRUZQU4HWHMT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp33UQL6MI6PO3)) :=
  propLogicHSOW4744KAQM _ _ factBIMOTKENT56H (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp33UQL6MI6PO3)))
private theorem factJXVS75UDH472 : ¬(TopologyByExample.RigidSpace (sp33UQL6MI6PO3)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMKPW5XQMTYOX : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogicVSDGXN4GWEPC _ _ _ Shared00.factBDRKDOJASCVW Shared00.factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem factWDRCGIPUCJBF : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMKPW5XQMTYOX Shared00.factBDRKDOJASCVW («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUJNPCPBCRKO5 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1360 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h1355 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) factWDRCGIPUCJBF Shared00.factKBEQPFTFIFYF fact7KL3QTTS64OP h1360
    exact h1355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRU3SK3RR5DR7 : ∃ o : LinearOrder (sp33UQL6MI6PO3), @OrderTopology (sp33UQL6MI6PO3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1361 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp33UQL6MI6PO3), @OrderTopology (sp33UQL6MI6PO3) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp33UQL6MI6PO3), @OrderTopology (sp33UQL6MI6PO3) _ o.toPreorder)))
    have h1354 : ∃ o : LinearOrder (sp33UQL6MI6PO3), @OrderTopology (sp33UQL6MI6PO3) _ o.toPreorder := propLogicJWH4TIG4ILL7 (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp33UQL6MI6PO3), @OrderTopology (sp33UQL6MI6PO3) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV factUJNPCPBCRKO5 Shared00.factORBRTPO755C3 Shared00.factDLIWOIMEYZOJ h1361
    exact h1354
private theorem factZCA32737QEF6 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIGRGQUIEWV2Y Shared00.factBT6N3LDMDCVD («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factJQ6VPXN33DQM : TopologyByExample.EmbeddableInRealLine (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factZCA32737QEF6 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYI2ZZCLRFOA6 : TopologyByExample.DimAtMostOneSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW factX6PKPOXCCO2Y («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factCLQLVRUDG3XS : TopologyByExample.FiniteDimensionalSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR factXLQGURAMWDRZ («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYHIH4ONJXNEW : TopologyByExample.CountableDimensionalSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ factR5AVA5LCXQYV («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMYWOGKFBKLQJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA Shared00.factVRYZNRSDMI34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factD67H3FTFKCIN : TopologicalSpace.IsCompletelyMetrizableSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC Shared00.factXPFJ3HT7GN76 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factNKV3HEWSC3GM : TopologicalSpace.SeparableSpace (sp33UQL6MI6PO3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 Shared00.fact2D6PAETS5VQN («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factP6CWVVSAWMVB : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicHSOW4744KAQM _ _ Shared00.factN7K4TBHCYFCB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact6UIVKNYZ2XXC : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ Shared00.factP56HYTLRYQ2C (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem factGN4E7C3WYIQN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompleteErdosInfinity) :=
  propLogicPO62FX7M2V75 _ _ _ fact6UIVKNYZ2XXC Shared00.factRJ5ZWTZ5Q2ID (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHCHMUFN5RKRF : ¬(∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) := by
  have h1385 : (SecondCountableTopology TopologyByExample.CompleteErdosInfinity) → (∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := by
    clear * -
    let X : Type _ := TopologyByExample.CompleteErdosInfinity
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity)
  have h1384 : ¬(∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) (∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompleteErdosInfinity) Shared00.factNRP4OC3XQU7A Shared00.factJSFD5OK2IPQO h1385
  exact h1384
-- 0000010000010000000000000000000: sum(cantor-set, product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨factXTEGPJYDNUKV, factWK24WR63DACO, factYS46KDRATZ5D, factFOXWRY3IMZT5, factR6TNARJW32XX, factV4IP6XRLIUEB, factWTW7E6WCNLTT, fact77IYQZNXDJJV, factUSLQ7FFIBJ5V, factIOZFPNDZNNIH, fact5VVYYBXM3BT4, fact7PG4HNAKIMXN, factQGEY6D3HDYC6, fact4NABCKBA4LYP, factKDBMNH4UXW5V, factCGIF6DCUQQ26, factUZKXP4Z4CV63, factCIKBTIRVBRUX, factOVDWFKIE2E5B, fact6Z6VO3NXUHVN, factAVSTI7LUHPR2, fact6WPARIAUUQ22, factVYSDDCXCRESW, factOSLP45A4KV5J, factXZ3LFDKISARE, factGBGQRTRGHU7Z, factIIYFUSJAXLN5, factRJVK2FZHWWSZ, factIBJJBE3DSAEQ, factUH4KWSKQT7HV, factQCNNOGJMYPH4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (2080 : Nat).testBit i.val) :=
  Core.mk_realises 2080 (dec_false factXTEGPJYDNUKV) (dec_false factWK24WR63DACO) (dec_false factYS46KDRATZ5D) (dec_false factFOXWRY3IMZT5) (dec_false factR6TNARJW32XX) (dec_true factV4IP6XRLIUEB) (dec_false factWTW7E6WCNLTT) (dec_false fact77IYQZNXDJJV) (dec_false factUSLQ7FFIBJ5V) (dec_false factIOZFPNDZNNIH) (dec_false fact5VVYYBXM3BT4) (dec_true fact7PG4HNAKIMXN) (dec_false factQGEY6D3HDYC6) (dec_false fact4NABCKBA4LYP) (dec_false factKDBMNH4UXW5V) (dec_false factCGIF6DCUQQ26) (dec_false factUZKXP4Z4CV63) (dec_false factCIKBTIRVBRUX) (dec_false factOVDWFKIE2E5B) (dec_false fact6Z6VO3NXUHVN) (dec_false factAVSTI7LUHPR2) (dec_false fact6WPARIAUUQ22) (dec_false factVYSDDCXCRESW) (dec_false factOSLP45A4KV5J) (dec_false factXZ3LFDKISARE) (dec_false factGBGQRTRGHU7Z) (dec_false factIIYFUSJAXLN5) (dec_false factRJVK2FZHWWSZ) (dec_false factIBJJBE3DSAEQ) (dec_false factUH4KWSKQT7HV) (dec_false factQCNNOGJMYPH4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨factALK2CKGTWJBN, factTCEVJ4D7V6YY⟩, realises6⟩
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨factSW3SQZ2IF5XC, factBYAEXFD2DHEY, factSP7JGODBGBRR, fact7OQQNKWDTGTX, fact3ESNCPL4LK5R, factB5BFOYDIEZRJ, fact45KPAI5GD77X, factXWWDO5IFX3OL, factKRV7MJM5IRZA, fact7A7LQ5LGLGT4, factNR77Y246KXWA, factB5DOMQSZQTNN, factFAKYB4Y4A4FV, factOCTW3PNYJIXP, factWLXM6OLAFUHR, fact4YURFYXBIMFA, factLEHW3QUQSFRZ, factNQFPH77TVVIS, factFRWBFCB7SNVO, factOADNJ6UF7ZIF, factRJCNXJDYXEM3, fact6BZGTJR6YSJS, factHGSZBDZAZF6V, fact4OTFHWYUN2ZE, factX5ACFSQ52BEX, fact3JZDLH7YFKHE, factNXA43UFSD3KB, fact5BP7II4OFXYS, factCMIEMSLXW7DV, factVV6TZGHYOF6M, factM433NFXMRNLJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false factSW3SQZ2IF5XC) (dec_false factBYAEXFD2DHEY) (dec_false factSP7JGODBGBRR) (dec_false fact7OQQNKWDTGTX) (dec_false fact3ESNCPL4LK5R) (dec_false factB5BFOYDIEZRJ) (dec_false fact45KPAI5GD77X) (dec_false factXWWDO5IFX3OL) (dec_false factKRV7MJM5IRZA) (dec_false fact7A7LQ5LGLGT4) (dec_false factNR77Y246KXWA) (dec_false factB5DOMQSZQTNN) (dec_false factFAKYB4Y4A4FV) (dec_false factOCTW3PNYJIXP) (dec_false factWLXM6OLAFUHR) (dec_false fact4YURFYXBIMFA) (dec_true factLEHW3QUQSFRZ) (dec_true factNQFPH77TVVIS) (dec_false factFRWBFCB7SNVO) (dec_false factOADNJ6UF7ZIF) (dec_false factRJCNXJDYXEM3) (dec_false fact6BZGTJR6YSJS) (dec_false factHGSZBDZAZF6V) (dec_false fact4OTFHWYUN2ZE) (dec_false factX5ACFSQ52BEX) (dec_false fact3JZDLH7YFKHE) (dec_false factNXA43UFSD3KB) (dec_false fact5BP7II4OFXYS) (dec_false factCMIEMSLXW7DV) (dec_false factVV6TZGHYOF6M) (dec_false factM433NFXMRNLJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factZQLSISOVHKQM, factWBNMESRXQXMG⟩, realises16⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨factYZEDEJSTVWGC, factQHI7OC2Z2APA, factCTEGG4FJVM5A, factTL5HTGEMMRLA, fact6M2XFNWHKS7K, factXING6IHZNVUF, factSNXMGYF2QAOB, factGSCLVZFSPD2C, factXGFC7JGHZU2F, factQPNEAF73TCX6, fact5KIJF642HTVQ, factG7FIW6BVEEWP, factR53FU2ODM7DS, factIYKZQ6LRSV5F, factN4FXZXB4DDVV, factXYM444EGZ627, factP62BY6PWJDVZ, fact6RG3DXO3XWAA, fact53N3K7L2ZDE6, fact7VRJBBBLCO7R, factG3MZG4XXETC4, factOTAPR6V66WF7, factN4GIHCZAUXOR, fact3FSDVX5JRX43, factGO4NILIEBNWD, factUZFMH6QHU3B6, fact7VJXF3QCKDRT, factPRN3SUGG7SQL, factP5U3JAE33ZOX, factYF423FRMRTDR, fact3DKJWGDXJLKJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false factYZEDEJSTVWGC) (dec_false factQHI7OC2Z2APA) (dec_true factCTEGG4FJVM5A) (dec_false factTL5HTGEMMRLA) (dec_false fact6M2XFNWHKS7K) (dec_false factXING6IHZNVUF) (dec_false factSNXMGYF2QAOB) (dec_false factGSCLVZFSPD2C) (dec_false factXGFC7JGHZU2F) (dec_false factQPNEAF73TCX6) (dec_false fact5KIJF642HTVQ) (dec_false factG7FIW6BVEEWP) (dec_false factR53FU2ODM7DS) (dec_false factIYKZQ6LRSV5F) (dec_false factN4FXZXB4DDVV) (dec_false factXYM444EGZ627) (dec_true factP62BY6PWJDVZ) (dec_true fact6RG3DXO3XWAA) (dec_false fact53N3K7L2ZDE6) (dec_false fact7VRJBBBLCO7R) (dec_false factG3MZG4XXETC4) (dec_false factOTAPR6V66WF7) (dec_false factN4GIHCZAUXOR) (dec_false fact3FSDVX5JRX43) (dec_false factGO4NILIEBNWD) (dec_false factUZFMH6QHU3B6) (dec_false fact7VJXF3QCKDRT) (dec_false factPRN3SUGG7SQL) (dec_false factP5U3JAE33ZOX) (dec_false factYF423FRMRTDR) (dec_false fact3DKJWGDXJLKJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factZDPHTJS4LP6J, factZTHOZ5DSKAX4⟩, realises17⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨factLET46CRHP6CN, factRDDLI5RQYL5M, factCZAT4SV5K3KT, factEUU3H77GCXK5, factR5NUVYG7QZIJ, factABI3QDZLKLDW, factWBREMNY4ZUOK, factS55CPH546YDP, factPZ5QJLZ2BWVV, fact4VVB7CC2PKTY, factUEQFKAVMPOCX, factRTSMUPVPIQEC, factIVNPYRRTIP3T, factH4ENIGQO7SWB, factJRZXEHE5ERZ7, factUFGP57SKKEMW, factYPR4MSRQCNZF, factX575FQYBNLUW, factVAMM5STOOAHY, factNEXCY35PUQ5U, factWNJ5Q7EEQQQ7, factTKE6C362332M, factPBJOBK5PBXON, factRIFEBOTKMZO5, factCUOYEP5X2IGO, factPEHQH7DA2AMR, fact65M6YLZ4U3BO, fact37DOC4SOADBZ, factLD5YQBHWD3IP, factKXCGQTNCQGED, factKAD4QBYK764T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false factLET46CRHP6CN) (dec_false factRDDLI5RQYL5M) (dec_false factCZAT4SV5K3KT) (dec_false factEUU3H77GCXK5) (dec_false factR5NUVYG7QZIJ) (dec_false factABI3QDZLKLDW) (dec_false factWBREMNY4ZUOK) (dec_false factS55CPH546YDP) (dec_false factPZ5QJLZ2BWVV) (dec_false fact4VVB7CC2PKTY) (dec_false factUEQFKAVMPOCX) (dec_false factRTSMUPVPIQEC) (dec_false factIVNPYRRTIP3T) (dec_false factH4ENIGQO7SWB) (dec_false factJRZXEHE5ERZ7) (dec_true factUFGP57SKKEMW) (dec_true factYPR4MSRQCNZF) (dec_true factX575FQYBNLUW) (dec_false factVAMM5STOOAHY) (dec_false factNEXCY35PUQ5U) (dec_false factWNJ5Q7EEQQQ7) (dec_false factTKE6C362332M) (dec_false factPBJOBK5PBXON) (dec_false factRIFEBOTKMZO5) (dec_false factCUOYEP5X2IGO) (dec_false factPEHQH7DA2AMR) (dec_false fact65M6YLZ4U3BO) (dec_false fact37DOC4SOADBZ) (dec_false factLD5YQBHWD3IP) (dec_false factKXCGQTNCQGED) (dec_false factKAD4QBYK764T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factLRKBRMXWV366, factQ6HI67BYUQBJ⟩, realises18⟩
-- 0000000000000000000100000000001: sum(baire-space, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) := ⟨factOWWH7FUYXEZE, factGH5KR6UQORVD, fact7RPYVA7HO37T, factRO4GP27JC5JU, factG2DAUYAI3EBS, factSBYN5LD4I5E5, factR5KHNK77QYSA, factMGKKOJHMRFGI, factF74XZKGX4PPY, factYJBZEQJSX5YX, factQCJ4EGGOY6TN, factOTPXEMCHRLIN, fact5EQ2ZOIRBNQY, factKTUTHZM6AR66, fact63VZAREC2KQ6, factGGNEBMMEJT7I, factJ5JTORWMTOGK, factB5UXQ2HWPTTT, factBA2ETXKK65FN, factT5WUSQU5LX3F, factTLDUHKTUO245, factAPJKTK6KSRTS, factVODLJT4CGW6E, factC4GE2PWX2UYB, fact3V2C4KRROOF5, factZ5QI6NYNBJXR, fact3JUHABJK5Y4K, fact3O4P4JOFGBPK, factSJM33AEZSQW4, factI33GX5ZJMO6Z, factSSQUZTI3YZKQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  Core.mk_realises 1074266112 (dec_false factOWWH7FUYXEZE) (dec_false factGH5KR6UQORVD) (dec_false fact7RPYVA7HO37T) (dec_false factRO4GP27JC5JU) (dec_false factG2DAUYAI3EBS) (dec_false factSBYN5LD4I5E5) (dec_false factR5KHNK77QYSA) (dec_false factMGKKOJHMRFGI) (dec_false factF74XZKGX4PPY) (dec_false factYJBZEQJSX5YX) (dec_false factQCJ4EGGOY6TN) (dec_false factOTPXEMCHRLIN) (dec_false fact5EQ2ZOIRBNQY) (dec_false factKTUTHZM6AR66) (dec_false fact63VZAREC2KQ6) (dec_false factGGNEBMMEJT7I) (dec_false factJ5JTORWMTOGK) (dec_false factB5UXQ2HWPTTT) (dec_false factBA2ETXKK65FN) (dec_true factT5WUSQU5LX3F) (dec_false factTLDUHKTUO245) (dec_false factAPJKTK6KSRTS) (dec_false factVODLJT4CGW6E) (dec_false factC4GE2PWX2UYB) (dec_false fact3V2C4KRROOF5) (dec_false factZ5QI6NYNBJXR) (dec_false fact3JUHABJK5Y4K) (dec_false fact3O4P4JOFGBPK) (dec_false factSJM33AEZSQW4) (dec_false factI33GX5ZJMO6Z) (dec_true factSSQUZTI3YZKQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨factHIKYAZPP5Z4M, factQIQY7OZAODYN⟩, realises53⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨factNRD75BKSAUQZ, factAGL4L3DGQSYM, factYL65DYNB5Z3X, factKTLYYXFZ7NU4, factN6CZ2R7VH6JO, factS2N54LUHC6XM, fact5O7BOKAUTQYN, factW4HPZROPEAAK, factY2YME6BAPQSA, factRILJ2GIQWFUW, factUKTBM2BBPFCC, factRBGD7G3QEJKQ, fact3LDUJKJJAI4L, factNAZDMLAPMJYM, factOB7MO672LBM7, factDQYCQDYUZIVS, factZNYW7DZ4TPDJ, factBK5OFDG7D4LG, factQ7WBDQC4XHYQ, factPCEWVLM72OIP, factM7GK7KFYZIDF, factOVYYJYEJC4GH, factDROTJ6RLFZZ4, factPODE6KO3IYFQ, fact5UP5BCIYYI3Q, factQTFLGU2NQJC4, factRUGV35KOP6ZW, factI742RUTVIARR, factEXNPTT4U75MJ, fact64A5MYDG3LL7, factOOWHMB2AL3MJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false factNRD75BKSAUQZ) (dec_false factAGL4L3DGQSYM) (dec_false factYL65DYNB5Z3X) (dec_false factKTLYYXFZ7NU4) (dec_false factN6CZ2R7VH6JO) (dec_false factS2N54LUHC6XM) (dec_false fact5O7BOKAUTQYN) (dec_false factW4HPZROPEAAK) (dec_false factY2YME6BAPQSA) (dec_false factRILJ2GIQWFUW) (dec_false factUKTBM2BBPFCC) (dec_false factRBGD7G3QEJKQ) (dec_false fact3LDUJKJJAI4L) (dec_false factNAZDMLAPMJYM) (dec_false factOB7MO672LBM7) (dec_false factDQYCQDYUZIVS) (dec_false factZNYW7DZ4TPDJ) (dec_true factBK5OFDG7D4LG) (dec_false factQ7WBDQC4XHYQ) (dec_true factPCEWVLM72OIP) (dec_false factM7GK7KFYZIDF) (dec_false factOVYYJYEJC4GH) (dec_false factDROTJ6RLFZZ4) (dec_false factPODE6KO3IYFQ) (dec_false fact5UP5BCIYYI3Q) (dec_false factQTFLGU2NQJC4) (dec_false factRUGV35KOP6ZW) (dec_false factI742RUTVIARR) (dec_false factEXNPTT4U75MJ) (dec_false fact64A5MYDG3LL7) (dec_true factOOWHMB2AL3MJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨factSKGWHTJ23AWI, factG5ZIHCAXPJCR⟩, realises54⟩
-- 0000000000000000000000000001111: sum(product(cantor-set, comb-space), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) := ⟨factFXK453DKUJC4, factRYMLSF2LPDG2, fact6XQJZOPXHTY7, factG5FHQJITX3I3, fact4IMBBDGQRRXU, factPW6FDMHNYQRE, factCJW7O54TVZPB, factRBZC2PTOFFFD, factOWUSLJEDIWZ4, fact6EXO5IJNTUZ2, fact6YRIUATJVQ27, factASYTMHZIC34K, factOUSGS5KR54M3, fact3YZ46JD7MUZT, factMKEPJJ4M3TP4, factD3WNDUD6POX6, factB3YRTDCLLQTL, factIUGAROX6QLH3, factUCP4EE4JTAVB, factGIK472YS23R2, factJDHUYWEF5JMP, factTX3O4YOSGM44, factU6R3YYWN3R7Z, factH2PGGNHVVWOR, factM2SXLA4IQEAU, factYKEK4ETMLTBE, fact3S2RHDTGTOLV, factSTSH2DHKLYRB, fact7MZNHOFYOB2K, factD5UVE24DTW66, factH6RMNUVUTX2O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  Core.mk_realises 2013265920 (dec_false factFXK453DKUJC4) (dec_false factRYMLSF2LPDG2) (dec_false fact6XQJZOPXHTY7) (dec_false factG5FHQJITX3I3) (dec_false fact4IMBBDGQRRXU) (dec_false factPW6FDMHNYQRE) (dec_false factCJW7O54TVZPB) (dec_false factRBZC2PTOFFFD) (dec_false factOWUSLJEDIWZ4) (dec_false fact6EXO5IJNTUZ2) (dec_false fact6YRIUATJVQ27) (dec_false factASYTMHZIC34K) (dec_false factOUSGS5KR54M3) (dec_false fact3YZ46JD7MUZT) (dec_false factMKEPJJ4M3TP4) (dec_false factD3WNDUD6POX6) (dec_false factB3YRTDCLLQTL) (dec_false factIUGAROX6QLH3) (dec_false factUCP4EE4JTAVB) (dec_false factGIK472YS23R2) (dec_false factJDHUYWEF5JMP) (dec_false factTX3O4YOSGM44) (dec_false factU6R3YYWN3R7Z) (dec_false factH2PGGNHVVWOR) (dec_false factM2SXLA4IQEAU) (dec_false factYKEK4ETMLTBE) (dec_false fact3S2RHDTGTOLV) (dec_true factSTSH2DHKLYRB) (dec_true fact7MZNHOFYOB2K) (dec_true factD5UVE24DTW66) (dec_true factH6RMNUVUTX2O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), inferInstance, ⟨factAV7QY3FGJXHV, factLU6QPBVOLHJL⟩, realises102⟩
-- 0000000000001000000000000001111: sum(comb-space, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) := ⟨factNKCMTZOEC3Z4, factAB7AQYRJP43T, factQ4UPZKGA755W, factI4FQVPOREJET, factLDK4YTFMIWUP, fact5ZIUGMRLDN4F, fact7XNH2EXFZWNF, factGJIJFLHU3EUC, factUMVILEO7G6Y3, fact4W33QKJLBMF6, factX24VNVBXEIOZ, fact3FNERSLPIMIX, factMMP4C2FD6ZWJ, factZN5WU2JZYHJA, factA3FVLVPQO6SH, factP5OGEVVCYUU3, factG4KDJO5LLPPL, factEPVXJXDIYWEP, fact7E6H7WOBFQGG, factE5BODQN4FDTV, factGQLFMXQE5OJ6, factCXL4QPH5UV57, factRDD6PFGXYYWW, factESJYUA6BKS3V, factV6ZLFEBOCOPN, factOWP7ILNWRPCP, factDJHK5UV3H3MT, factUP6BKJC56HUW, factXZ4X6LJBB4SY, factYYYHETRWZICT, fact6DV45KXLTSLC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  Core.mk_realises 2013270016 (dec_false factNKCMTZOEC3Z4) (dec_false factAB7AQYRJP43T) (dec_false factQ4UPZKGA755W) (dec_false factI4FQVPOREJET) (dec_false factLDK4YTFMIWUP) (dec_false fact5ZIUGMRLDN4F) (dec_false fact7XNH2EXFZWNF) (dec_false factGJIJFLHU3EUC) (dec_false factUMVILEO7G6Y3) (dec_false fact4W33QKJLBMF6) (dec_false factX24VNVBXEIOZ) (dec_false fact3FNERSLPIMIX) (dec_true factMMP4C2FD6ZWJ) (dec_false factZN5WU2JZYHJA) (dec_false factA3FVLVPQO6SH) (dec_false factP5OGEVVCYUU3) (dec_false factG4KDJO5LLPPL) (dec_false factEPVXJXDIYWEP) (dec_false fact7E6H7WOBFQGG) (dec_false factE5BODQN4FDTV) (dec_false factGQLFMXQE5OJ6) (dec_false factCXL4QPH5UV57) (dec_false factRDD6PFGXYYWW) (dec_false factESJYUA6BKS3V) (dec_false factV6ZLFEBOCOPN) (dec_false factOWP7ILNWRPCP) (dec_false factDJHK5UV3H3MT) (dec_true factUP6BKJC56HUW) (dec_true factXZ4X6LJBB4SY) (dec_true factYYYHETRWZICT) (dec_true fact6DV45KXLTSLC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact6NTORNYZVGGP, factFIU37XY4QMPF⟩, realises104⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨factWNJBNIAKMDSY, factLSLCX4AMLILB, factMK6HF2FW3WY5, factWRL6HZ4ADXVV, factN7M6ZZNP7VAW, factP3QMJGATWFE6, factHDWTV5RDUOMU, factHQVMT3A76IQQ, factMFHMNBEVZ4LZ, factBRIG4VQUBKGY, factM73CVTKZYD66, factNJBHVTV3YD2L, fact4KTV7XSXDFDT, fact2UFLP2MZ7DNV, factHYPJOESYHFEN, factLO42ATXAKGAS, factCFZM7VJFRO2Q, factECMUWQNEIEC5, factLWIIFFHYSXZG, fact5LUVEV6ARWSH, factNGKLF26EGDWW, factUSOA23ZE3FTM, fact5ZOYFDVLALF4, factMLUW3V3CBVRY, factBGJ4QVAKQIX2, factVFA6IY3WSCN5, factP2OVKMDH7PIR, factZOR3JM3473SJ, factA63M3HIRRGQA, fact64HPXPVU3NQ4, fact6DXKHCOL27K5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false factWNJBNIAKMDSY) (dec_false factLSLCX4AMLILB) (dec_false factMK6HF2FW3WY5) (dec_false factWRL6HZ4ADXVV) (dec_false factN7M6ZZNP7VAW) (dec_false factP3QMJGATWFE6) (dec_false factHDWTV5RDUOMU) (dec_false factHQVMT3A76IQQ) (dec_false factMFHMNBEVZ4LZ) (dec_false factBRIG4VQUBKGY) (dec_false factM73CVTKZYD66) (dec_false factNJBHVTV3YD2L) (dec_false fact4KTV7XSXDFDT) (dec_false fact2UFLP2MZ7DNV) (dec_false factHYPJOESYHFEN) (dec_false factLO42ATXAKGAS) (dec_false factCFZM7VJFRO2Q) (dec_true factECMUWQNEIEC5) (dec_false factLWIIFFHYSXZG) (dec_false fact5LUVEV6ARWSH) (dec_false factNGKLF26EGDWW) (dec_false factUSOA23ZE3FTM) (dec_false fact5ZOYFDVLALF4) (dec_false factMLUW3V3CBVRY) (dec_false factBGJ4QVAKQIX2) (dec_false factVFA6IY3WSCN5) (dec_false factP2OVKMDH7PIR) (dec_true factZOR3JM3473SJ) (dec_true factA63M3HIRRGQA) (dec_true fact64HPXPVU3NQ4) (dec_true fact6DXKHCOL27K5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨factOCKXXWZNFZO7, factA2NIKBY3BYL5⟩, realises106⟩
-- 0000010000011000000100000001111: sum(complete-erdos-dispersion-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨factJ3SOJNDAU6GS, fact4UI4SXS6VSWW, fact3XLHOKDYDNR6, factXJWUYIVQ2JJV, factQDZFY2AXBN7E, factPGZIQ2KIKSNK, factCVIAS7GU74A4, fact3QNHHHDPFRAG, factACSE3VHRFFTV, factEFUZEO4S5XXV, factA5LOPCR73PRX, factYKHP6MJSUH5I, factZFJNVWCWT5VT, fact6DF5ASKXRWVT, fact24U6CI2LZ6YO, factX2EO7ERX4V4X, factSFNC6VYJZAB6, fact7Z3UEFC3NMGG, fact7Y77F2LWEHUQ, factLAGV2JRO7Q7T, factK5PM52NNEHAL, fact5QJGC6DXOBMX, factGDNQNQ5T7O6B, factBVVPD7PQNUWM, factANVRPWEEYMD6, factHKUK64EFLH4D, factRX74WZXA55VX, fact66Z6UO54HJRF, factYLBIA7LZ2ODV, factOIQT7SMAQNBD, factMRHFEL7FSZ2M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  Core.mk_realises 2013796384 (dec_false factJ3SOJNDAU6GS) (dec_false fact4UI4SXS6VSWW) (dec_false fact3XLHOKDYDNR6) (dec_false factXJWUYIVQ2JJV) (dec_false factQDZFY2AXBN7E) (dec_true factPGZIQ2KIKSNK) (dec_false factCVIAS7GU74A4) (dec_false fact3QNHHHDPFRAG) (dec_false factACSE3VHRFFTV) (dec_false factEFUZEO4S5XXV) (dec_false factA5LOPCR73PRX) (dec_true factYKHP6MJSUH5I) (dec_true factZFJNVWCWT5VT) (dec_false fact6DF5ASKXRWVT) (dec_false fact24U6CI2LZ6YO) (dec_false factX2EO7ERX4V4X) (dec_false factSFNC6VYJZAB6) (dec_false fact7Z3UEFC3NMGG) (dec_false fact7Y77F2LWEHUQ) (dec_true factLAGV2JRO7Q7T) (dec_false factK5PM52NNEHAL) (dec_false fact5QJGC6DXOBMX) (dec_false factGDNQNQ5T7O6B) (dec_false factBVVPD7PQNUWM) (dec_false factANVRPWEEYMD6) (dec_false factHKUK64EFLH4D) (dec_false factRX74WZXA55VX) (dec_true fact66Z6UO54HJRF) (dec_true factYLBIA7LZ2ODV) (dec_true factOIQT7SMAQNBD) (dec_true factMRHFEL7FSZ2M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨factUN6LCBV37YHP, factRYD7IKBMIDIE⟩, realises129⟩
-- 0000000000000000110100000001111: sum(product(cantor-set, comb-space), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) := ⟨factTNQFVQAAPIJG, factH7N3YTAI4GMG, fact7Z2LOCDCNYIQ, factQY3FEHOERHCV, fact7QWROFZGV74U, fact52VJJWP6PMAM, factPWA42L7TIB43, factUMTHMX2EW26H, factLQLG7XNAAPNK, fact6C6A2AJMZTDS, fact2H2M2SPXVPYJ, factFPH2TXIC4G5W, factFWTEOW6XEFSN, fact4Z3HTNMLEYQE, factZ2IINDI5A3WZ, factULYFO2OLS2GN, factDFIRWAXJDCI6, fact77YOJQDB5TSK, factDOKGALSAGXNJ, factJDCBJSIQG5TF, factFO26QQKUVH4P, factRP4O3MR2F5T7, factYE5RXJ4QQBGL, factF7Z7YKTMH5VW, fact6P3RVLOIMWR5, fact6MOKIDNFXEYZ, factJT4HXBYCXVMT, factEE3AXU4Z2PJX, fact6CHLBZPYBR3F, factWHUUSHTTH62F, factOJWSNWSEXLRE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  Core.mk_realises 2013986816 (dec_false factTNQFVQAAPIJG) (dec_false factH7N3YTAI4GMG) (dec_false fact7Z2LOCDCNYIQ) (dec_false factQY3FEHOERHCV) (dec_false fact7QWROFZGV74U) (dec_false fact52VJJWP6PMAM) (dec_false factPWA42L7TIB43) (dec_false factUMTHMX2EW26H) (dec_false factLQLG7XNAAPNK) (dec_false fact6C6A2AJMZTDS) (dec_false fact2H2M2SPXVPYJ) (dec_false factFPH2TXIC4G5W) (dec_false factFWTEOW6XEFSN) (dec_false fact4Z3HTNMLEYQE) (dec_false factZ2IINDI5A3WZ) (dec_false factULYFO2OLS2GN) (dec_true factDFIRWAXJDCI6) (dec_true fact77YOJQDB5TSK) (dec_false factDOKGALSAGXNJ) (dec_true factJDCBJSIQG5TF) (dec_false factFO26QQKUVH4P) (dec_false factRP4O3MR2F5T7) (dec_false factYE5RXJ4QQBGL) (dec_false factF7Z7YKTMH5VW) (dec_false fact6P3RVLOIMWR5) (dec_false fact6MOKIDNFXEYZ) (dec_false factJT4HXBYCXVMT) (dec_true factEE3AXU4Z2PJX) (dec_true fact6CHLBZPYBR3F) (dec_true factWHUUSHTTH62F) (dec_true factOJWSNWSEXLRE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), inferInstance, ⟨factWZVGXR7MIKYV, factWPLOAIADFWOM⟩, realises134⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨factQ3SLHI3VIGZD, factZTQJHXTHCGUO, factX32NLMAHFGWW, factXITHUNMFUN5S, fact22UB5QPRYKUA, factVY2TJF6GCUA6, factHEY6IWOGDPPY, fact2EKWCBV53FVV, factI5UIXM54K2U2, factBQ5I5I2XYFK2, factYIRLZOXFPDMV, factGWJNV6QDBFWR, factPJTC6LY7CU6T, factNBZQQBNCT65P, factUOO3IHJN4MC7, factFHZNOOMMA4QZ, factYRO2FJWXBPXY, fact5FSDQ2UGRTVX, factEHPCYZCW73ZE, factRAZQNISQXMAR, factRXZHA7T6D6EX, factF26VWAANQCKJ, factGFKY6UA6QS2E, factNXPRDXUC63VF, factXFTSSYQVMJB6, factLBAWDGZKRZUW, factJOHZBHW2UYQ7, factB6VCBHB6N7A5, factGQIOHBPJVI27, factDB2JVF63LWUX, fact7IE5U2VLU7GR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false factQ3SLHI3VIGZD) (dec_false factZTQJHXTHCGUO) (dec_false factX32NLMAHFGWW) (dec_false factXITHUNMFUN5S) (dec_false fact22UB5QPRYKUA) (dec_true factVY2TJF6GCUA6) (dec_true factHEY6IWOGDPPY) (dec_true fact2EKWCBV53FVV) (dec_true factI5UIXM54K2U2) (dec_false factBQ5I5I2XYFK2) (dec_false factYIRLZOXFPDMV) (dec_true factGWJNV6QDBFWR) (dec_true factPJTC6LY7CU6T) (dec_false factNBZQQBNCT65P) (dec_false factUOO3IHJN4MC7) (dec_false factFHZNOOMMA4QZ) (dec_false factYRO2FJWXBPXY) (dec_false fact5FSDQ2UGRTVX) (dec_false factEHPCYZCW73ZE) (dec_false factRAZQNISQXMAR) (dec_false factRXZHA7T6D6EX) (dec_false factF26VWAANQCKJ) (dec_true factGFKY6UA6QS2E) (dec_false factNXPRDXUC63VF) (dec_false factXFTSSYQVMJB6) (dec_true factLBAWDGZKRZUW) (dec_true factJOHZBHW2UYQ7) (dec_true factB6VCBHB6N7A5) (dec_true factGQIOHBPJVI27) (dec_true factDB2JVF63LWUX) (dec_true fact7IE5U2VLU7GR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨factCKELAEDJ7IZR, factP7ETVX6BQUQF⟩, realises177⟩
-- 0000010000001000000100000000000: sum(arcless-hereditarily-decomposable-continuum, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨factLIYJRITU3IMN, factMNO6YWADVY7D, factIUNPQNZ5O22V, factHQWKMA6GF25W, factQBD74YLQF27H, factISVTZNEJCY4N, fact4VI22SI7VZVO, factZXQVDVNWEON2, factN2ZFZ4IFYMJA, factRY7KRM3PX3PR, factIYRNZZ35ZLXX, fact5ERPUNCXEXS5, factIX6TFHF5LSGJ, factRIPIQV7GHCRD, fact3IQHK6663HEE, factABPK5KX5TLAK, fact7F26WXPBIQDT, factXHSDRSR3IGII, factH254UMHYCSDE, factOHMDUKIAX422, factY7E74ISRNIWS, factSPRQIBZBFNWK, factCPWMLYUSPZHC, fact4DVOONQX5FF2, factPIKSUA5K2ZUW, factBNXSXMX7SUVE, factFRS7R7HYNML5, factSDNZD2W4WGVH, fact72MQLQLYWFJO, fact52NX757I6NCI, factO7TPXNEFV3FO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false factLIYJRITU3IMN) (dec_false factMNO6YWADVY7D) (dec_false factIUNPQNZ5O22V) (dec_false factHQWKMA6GF25W) (dec_false factQBD74YLQF27H) (dec_true factISVTZNEJCY4N) (dec_false fact4VI22SI7VZVO) (dec_false factZXQVDVNWEON2) (dec_false factN2ZFZ4IFYMJA) (dec_false factRY7KRM3PX3PR) (dec_false factIYRNZZ35ZLXX) (dec_false fact5ERPUNCXEXS5) (dec_true factIX6TFHF5LSGJ) (dec_false factRIPIQV7GHCRD) (dec_false fact3IQHK6663HEE) (dec_false factABPK5KX5TLAK) (dec_false fact7F26WXPBIQDT) (dec_false factXHSDRSR3IGII) (dec_false factH254UMHYCSDE) (dec_true factOHMDUKIAX422) (dec_false factY7E74ISRNIWS) (dec_false factSPRQIBZBFNWK) (dec_false factCPWMLYUSPZHC) (dec_false fact4DVOONQX5FF2) (dec_false factPIKSUA5K2ZUW) (dec_false factBNXSXMX7SUVE) (dec_false factFRS7R7HYNML5) (dec_false factSDNZD2W4WGVH) (dec_false fact72MQLQLYWFJO) (dec_false fact52NX757I6NCI) (dec_false factO7TPXNEFV3FO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨factDJFQQCMUTCKY, factI7DUG2MYPV5P⟩, realises203⟩
-- 0000000000001000110100100111111: sum(real-line, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) := ⟨factBWMCFMXLWXVX, fact7FV3KDXYMKTO, factMD6TFBFIWMFM, fact2CVSZBXEZ3MC, factJKBRDX7P3K7W, factMLCUT2EZCLDL, factZCZCKJGGUAB4, factZC3F3JTOXYXF, factXT4RPMFXEKOA, factCDVXIODXKHTV, factGZT2TUYGJF2H, factY5ZYB2IDTCPR, factHIFG5522VQI4, factTYVOC2RRUS2K, factR6Y3LJTHGYKT, factRLIKHMD72AW5, factVQ6IHKRLCLYC, factLOQ56BXMUOGY, fact5P2SIDAYM4N4, factVDCXJ6R2BIMT, fact6LVHOP7H56SJ, factUAXTIIDOZS6O, factDCOKQ4CLA6RH, fact6D5C5ARTSP5I, factWU3A2RWUUTGE, factNUSAO37JBCHW, factFW75MAIR45TF, factXO2GXT7OESFU, factQZFFSJPTZS6C, factX3BPNNDSTI26, factQ42C5BY4ZZYG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  Core.mk_realises 2118848512 (dec_false factBWMCFMXLWXVX) (dec_false fact7FV3KDXYMKTO) (dec_false factMD6TFBFIWMFM) (dec_false fact2CVSZBXEZ3MC) (dec_false factJKBRDX7P3K7W) (dec_false factMLCUT2EZCLDL) (dec_false factZCZCKJGGUAB4) (dec_false factZC3F3JTOXYXF) (dec_false factXT4RPMFXEKOA) (dec_false factCDVXIODXKHTV) (dec_false factGZT2TUYGJF2H) (dec_false factY5ZYB2IDTCPR) (dec_true factHIFG5522VQI4) (dec_false factTYVOC2RRUS2K) (dec_false factR6Y3LJTHGYKT) (dec_false factRLIKHMD72AW5) (dec_true factVQ6IHKRLCLYC) (dec_true factLOQ56BXMUOGY) (dec_false fact5P2SIDAYM4N4) (dec_true factVDCXJ6R2BIMT) (dec_false fact6LVHOP7H56SJ) (dec_false factUAXTIIDOZS6O) (dec_true factDCOKQ4CLA6RH) (dec_false fact6D5C5ARTSP5I) (dec_false factWU3A2RWUUTGE) (dec_true factNUSAO37JBCHW) (dec_true factFW75MAIR45TF) (dec_true factXO2GXT7OESFU) (dec_true factQZFFSJPTZS6C) (dec_true factX3BPNNDSTI26) (dec_true factQ42C5BY4ZZYG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨factRYEU3PBC56CO, fact62ZVEALYASZX⟩, realises221⟩
-- 0000000000001000110100000111111: sum(real-line, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(PreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact66SEUB2YLQMB, factPP666BM6UFUC, factD24PL6DLPSLO, factUP7W3BNZD2II, factWIICGWNQF33O, fact4HQHU5544N2F, factJTSLCA3IF4SV, fact57PXZ7XV3GRT, fact2F3QCOKP46WM, factG3JEZO6A53BN, factHD47OMK3ZTXN, factQ7BHQS25MWM2, factTXOV3WSFRWU5, factPV5IPGT46MKV, factMSJRDP2U6GUP, factWY5DU42KY3QJ, factC5LP3N7423YK, factUZTV7NQGKBJX, fact5MY72J6P3HGZ, factY6VD3ZQC5TL5, factQDUITZQNZHTF, factBIMOTKENT56H, fact7XK6RDMUNMHB, factYRUZQU4HWHMT, factJXVS75UDH472, factRU3SK3RR5DR7, factJQ6VPXN33DQM, factYI2ZZCLRFOA6, factCLQLVRUDG3XS, factYHIH4ONJXNEW, factMYWOGKFBKLQJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  Core.mk_realises 2114654208 (dec_false fact66SEUB2YLQMB) (dec_false factPP666BM6UFUC) (dec_false factD24PL6DLPSLO) (dec_false factUP7W3BNZD2II) (dec_false factWIICGWNQF33O) (dec_false fact4HQHU5544N2F) (dec_false factJTSLCA3IF4SV) (dec_false fact57PXZ7XV3GRT) (dec_false fact2F3QCOKP46WM) (dec_false factG3JEZO6A53BN) (dec_false factHD47OMK3ZTXN) (dec_false factQ7BHQS25MWM2) (dec_true factTXOV3WSFRWU5) (dec_false factPV5IPGT46MKV) (dec_false factMSJRDP2U6GUP) (dec_false factWY5DU42KY3QJ) (dec_true factC5LP3N7423YK) (dec_true factUZTV7NQGKBJX) (dec_false fact5MY72J6P3HGZ) (dec_true factY6VD3ZQC5TL5) (dec_false factQDUITZQNZHTF) (dec_false factBIMOTKENT56H) (dec_false fact7XK6RDMUNMHB) (dec_false factYRUZQU4HWHMT) (dec_false factJXVS75UDH472) (dec_true factRU3SK3RR5DR7) (dec_true factJQ6VPXN33DQM) (dec_true factYI2ZZCLRFOA6) (dec_true factCLQLVRUDG3XS) (dec_true factYHIH4ONJXNEW) (dec_true factMYWOGKFBKLQJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨factD67H3FTFKCIN, factNKV3HEWSC3GM⟩, realises222⟩
-- 1001110000011010001000000001111: complete-erdos-dispersion-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness233 : (PreconnectedSpace TopologyByExample.CompleteErdosInfinity) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity) ∧ (¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CompleteErdosInfinity) ∧ (¬(CompactSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompleteErdosInfinity)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity) := ⟨Shared00.factCBK2L5ZTFLMD, Shared00.factH22NC655MSIN, Shared00.factH56YNGBZW4SX, Shared00.factGEPZMTEAUULP, Shared00.factFY4VWGKKMUB7, Shared00.factJCZ35ZFMFRNB, Shared00.factOHDXB27XANVC, Shared00.factT6QO53D2KP47, Shared00.factU27K4OQZXCLS, Shared00.factTZBHT6SAUFWG, Shared00.fact3ZNBW4AQ7GRZ, Shared00.factOGXKZLBEGCID, Shared00.factKU2H6NZE5NYX, Shared00.factQSLVELL2HBNN, Shared00.factP56HYTLRYQ2C, Shared00.factYHD3EEAJGTAH, Shared00.factZXZ4M6MKOT5B, Shared00.factIDNRMFDNLWA6, Shared00.factWLLP7L6CZMAL, Shared00.factDK7PQ3JE7TAX, Shared00.factN7K4TBHCYFCB, factP6CWVVSAWMVB, Shared00.factJWXMALTT2GC6, factGN4E7C3WYIQN, Shared00.factRWUKDKPIDJHH, factHCHMUFN5RKRF, Shared00.factJSFD5OK2IPQO, Shared00.factJLHSEGYPENOU, Shared00.factKUFNVX2H4YQG, Shared00.factZHCPTPBRBIXD, Shared00.factYYWKN2JSABOW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises233 : Core.studyRow (TopologyByExample.CompleteErdosInfinity) = (fun i ↦ (2013550649 : Nat).testBit i.val) :=
  Core.mk_realises 2013550649 (dec_true Shared00.factCBK2L5ZTFLMD) (dec_false Shared00.factH22NC655MSIN) (dec_false Shared00.factH56YNGBZW4SX) (dec_true Shared00.factGEPZMTEAUULP) (dec_true Shared00.factFY4VWGKKMUB7) (dec_true Shared00.factJCZ35ZFMFRNB) (dec_false Shared00.factOHDXB27XANVC) (dec_false Shared00.factT6QO53D2KP47) (dec_false Shared00.factU27K4OQZXCLS) (dec_false Shared00.factTZBHT6SAUFWG) (dec_false Shared00.fact3ZNBW4AQ7GRZ) (dec_true Shared00.factOGXKZLBEGCID) (dec_true Shared00.factKU2H6NZE5NYX) (dec_false Shared00.factQSLVELL2HBNN) (dec_true Shared00.factP56HYTLRYQ2C) (dec_false Shared00.factYHD3EEAJGTAH) (dec_false Shared00.factZXZ4M6MKOT5B) (dec_false Shared00.factIDNRMFDNLWA6) (dec_true Shared00.factWLLP7L6CZMAL) (dec_false Shared00.factDK7PQ3JE7TAX) (dec_false Shared00.factN7K4TBHCYFCB) (dec_false factP6CWVVSAWMVB) (dec_false Shared00.factJWXMALTT2GC6) (dec_false factGN4E7C3WYIQN) (dec_false Shared00.factRWUKDKPIDJHH) (dec_false factHCHMUFN5RKRF) (dec_false Shared00.factJSFD5OK2IPQO) (dec_true Shared00.factJLHSEGYPENOU) (dec_true Shared00.factKUFNVX2H4YQG) (dec_true Shared00.factZHCPTPBRBIXD) (dec_true Shared00.factYYWKN2JSABOW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013550649 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompleteErdosInfinity), inferInstance, ⟨Shared00.factYGLOMGWWZNAP, Shared00.factMFEDOZNEP6IZ⟩, realises233⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
