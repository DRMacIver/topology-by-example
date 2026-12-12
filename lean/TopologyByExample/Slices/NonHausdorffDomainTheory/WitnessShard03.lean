/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared00
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared02
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp19 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp27 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp34 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp48 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp51 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp53 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp54 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp55 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp56 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp57 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp61 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp62 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp63 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp65 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp66 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp69 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp70 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact993 («conditional_rule.open-extension-t-d» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.Telophase := by
  have h6 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.SpecRealSpace := by
  have h8 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := by
  have h7 : Nonempty TopologyByExample.Telophase := condition1
  let : Nonempty TopologyByExample.Telophase := h7
  have h9 : Nonempty TopologyByExample.SpecRealSpace := condition2
  let : Nonempty TopologyByExample.SpecRealSpace := h9
  have h5 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := by
  have h10 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition3
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h10
  have h4 : Nonempty ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := inferInstance
  exact h4
private theorem fact5 : ¬(T1Space (sp11)) :=
  have _h11 : Nonempty ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := condition4
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact6 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h14 : Nonempty ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := condition4
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact7 : ¬(T2Space (sp11)) :=
  have _h17 : Nonempty ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := condition4
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact8 : TopologyByExample.DSpace (sp11) :=
  propLogic36 _ _ Shared02.fact974 («conditional_rule.open-extension-d-space» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact9 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic36 _ _ Shared02.fact1001 («conditional_rule.open-extension-well-filtered» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact10 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact990 («conditional_rule.open-extension-sober» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact11 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic31 _ _ Shared02.fact934 («conditional_rule.open-extension-alexandrov» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic31 _ _ Shared02.fact986 («conditional_rule.open-extension-scott» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact938 («conditional_rule.open-extension-b-space» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact950 («conditional_rule.open-extension-c-space» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact962 («conditional_rule.open-extension-core-compact» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact16 : CompactSpace (sp11) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact17 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact981 («conditional_rule.open-extension-locally-compact» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact18 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact957 («conditional_rule.open-extension-compact-open-basis» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact19 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact955 («conditional_rule.open-extension-coherent» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact20 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact983 («conditional_rule.open-extension-noetherian» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact21 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h46 : Nonempty ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := condition4
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact22 : ¬(Finite (sp11)) :=
  propLogic31 _ _ Shared02.fact976 («conditional_rule.open-extension-finite» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact23 : ¬(Countable (sp11)) :=
  propLogic31 _ _ Shared02.fact965 («conditional_rule.open-extension-countable» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact24 : ¬(FirstCountableTopology (sp11)) :=
  propLogic31 _ _ Shared02.fact980 («conditional_rule.open-extension-first-countable» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact25 : ¬(SecondCountableTopology (sp11)) :=
  propLogic31 _ _ Shared02.fact988 («conditional_rule.open-extension-second-countable» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact26 : ¬(BaireSpace (sp11)) :=
  propLogic31 _ _ Shared02.fact949 («conditional_rule.open-extension-baire» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact27 : T0Space (sp11) :=
  propLogic36 _ _ Shared02.fact997 («conditional_rule.open-extension-t0» (X := ((sp69) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact28 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact29 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact30 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact31 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact32 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact33 : TopologyByExample.TDSpace (sp42) :=
  propLogic35 _ _ _ fact32 Shared00.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(T1Space (sp42)) :=
  propLogic30 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact567 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(T2Space (sp42)) :=
  propLogic30 _ _ _ Shared00.fact581 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact42 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact43 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact44 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic58 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ _ fact31 fact44 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic26 _ _ _ fact45 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact32 fact45 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic26 _ _ _ fact47 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact32 fact45 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact50 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic26 _ _ _ fact50 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic26 _ _ _ fact49 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact54 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ _ fact30 fact53 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ _ fact54 fact53 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact56 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact57 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic35 _ _ _ fact56 Shared00.fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : CompactSpace (sp42) :=
  propLogic35 _ _ _ fact40 Shared00.fact552 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : LocallyCompactSpace (sp42) :=
  propLogic35 _ _ _ fact55 Shared00.fact568 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact61 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact63 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 _ _ _ _ fact61 fact30 fact62 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact64 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic41 _ _ _ fact63 fact55 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : PrespectralSpace (sp42) :=
  propLogic35 _ _ _ fact64 Shared00.fact554 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact550 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic24 _ _ _ fact67 fact43 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic26 _ _ _ fact68 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact583 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(Finite (sp42)) :=
  propLogic26 _ _ _ fact43 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact73 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact74 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic110 _ _ _ _ fact40 fact30 fact41 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact75 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic111 _ _ _ _ fact30 fact73 fact74 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact76 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact77 : ¬(Countable (sp42)) :=
  propLogic26 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic112 _ _ _ _ fact40 fact31 fact74 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact79 : ¬(FirstCountableTopology (sp42)) :=
  propLogic26 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : ¬(SecondCountableTopology (sp42)) :=
  propLogic26 _ _ _ fact42 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : ¬(BaireSpace (sp42)) :=
  propLogic30 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact82 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact83 : T0Space (sp42) :=
  propLogic35 _ _ _ fact82 Shared00.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact916 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact85 : ¬(T1Space (sp58)) :=
  propLogic28 _ _ _ Shared03.fact920 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact1073 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact87 : ¬(T2Space (sp58)) :=
  propLogic37 _ _ _ Shared01.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact88 : TopologyByExample.DSpace (sp58) :=
  propLogic50 _ _ _ Shared03.fact902 Shared02.fact966 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact89 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic50 _ _ _ Shared03.fact882 Shared02.fact960 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact90 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact989 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic37 _ _ _ Shared02.fact933 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact985 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact93 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact937 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact94 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact936 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact95 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact961 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact96 : ¬(CompactSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact944 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact97 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact935 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact98 : ¬(PrespectralSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact956 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact99 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic50 _ _ _ Shared03.fact1174 Shared01.fact234 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact100 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact101 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic37 _ _ _ Shared01.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact102 : ¬(Finite (sp58)) :=
  propLogic37 _ _ _ Shared02.fact975 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact103 : ¬(Countable (sp58)) :=
  propLogic28 _ _ _ Shared03.fact1068 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact104 : ¬(FirstCountableTopology (sp58)) :=
  propLogic37 _ _ _ Shared02.fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact105 : ¬(SecondCountableTopology (sp58)) :=
  propLogic37 _ _ _ Shared02.fact987 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact106 : ¬(BaireSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact948 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact107 : T0Space (sp58) :=
  propLogic50 _ _ _ Shared03.fact901 Shared02.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact108 : TopologyByExample.TDSpace (sp49) :=
  propLogic34 _ _ _ Shared02.fact456 Shared01.fact415 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact109 : ¬(T1Space (sp49)) :=
  propLogic29 _ _ _ Shared01.fact417 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact110 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp60)) :=
  propLogic13 _ _ Shared01.fact417 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp60)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp60)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ fact111 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact113 : CompactSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact114 : TopologyByExample.BiconnectedSpace (sp69) := TopologyByExample.UltrafilterTopology.biconnectedSpace
private theorem fact115 : PreconnectedSpace (sp69) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp69)))
private theorem fact116 : ¬(TotallyDisconnectedSpace (sp69)) :=
  propLogic43 _ _ _ fact115 Shared02.fact932 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp69)))
private theorem fact117 : ¬(TopologyByExample.ScatteredSpace (sp69)) :=
  propLogic48 _ _ _ Shared02.fact930 fact116 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp69)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace (sp60)) :=
  propLogic14 _ _ fact117 («conditional_rule.open-extension-scattered» (X := (sp69)))
private theorem fact119 : ¬(T2Space (sp60)) :=
  propLogic59 _ _ _ _ fact113 Shared01.fact407 fact118 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (sp60)))
private theorem fact120 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ fact119 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact121 : TopologyByExample.DSpace (sp49) :=
  propLogic34 _ _ _ Shared02.fact442 Shared01.fact408 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact122 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic34 _ _ _ Shared02.fact460 Shared01.fact418 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact123 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact414 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact124 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic14 _ _ Shared02.fact933 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact125 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ _ fact124 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic14 _ _ Shared02.fact985 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact127 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ fact126 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact128 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic14 _ _ Shared02.fact937 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact129 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ _ fact128 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic14 _ _ Shared02.fact936 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact131 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ _ fact130 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact132 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact406 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact133 : ¬(CompactSpace (sp49)) :=
  propLogic33 _ _ _ Shared02.fact434 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact134 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact410 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact135 : ¬(PrespectralSpace (sp60)) :=
  propLogic14 _ _ Shared02.fact956 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact136 : ¬(PrespectralSpace (sp49)) :=
  propLogic29 _ _ _ fact135 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact137 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic16 _ _ Shared01.fact234 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact138 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic34 _ _ _ Shared02.fact433 fact137 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic14 _ _ Shared02.fact982 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic29 _ _ _ fact139 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact141 : LocallyConnectedSpace (sp69) :=
  propLogic0 _ _ Shared02.fact939 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp69)))
private theorem fact142 : LocallyConnectedSpace (sp60) :=
  propLogic16 _ _ fact141 («conditional_rule.open-extension-locally-connected» (X := (sp69)))
private theorem fact143 : TopologyByExample.TotallyPathDisconnectedSpace (sp69) :=
  propLogic19 _ _ _ Shared02.fact940 Shared02.fact930 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp69)))
private theorem fact144 : ¬(LocallyPathConnectedSpace (sp69)) :=
  propLogic7 _ _ _ fact143 Shared02.fact932 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp69)))
private theorem fact145 : ¬(LocallyPathConnectedSpace (sp60)) :=
  propLogic14 _ _ fact144 («conditional_rule.open-extension-locally-path-connected» (X := (sp69)))
private theorem fact146 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic43 _ _ _ fact142 fact145 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (sp60)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ fact146 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact148 : ¬(Finite (sp60)) :=
  propLogic14 _ _ Shared02.fact975 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact149 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ fact148 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact150 : ¬(Countable (sp49)) :=
  propLogic33 _ _ _ Shared02.fact440 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact151 : ¬(FirstCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared01.fact409 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact152 : ¬(SecondCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared01.fact413 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact153 : ¬(BaireSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact154 : T0Space (sp49) :=
  propLogic34 _ _ _ Shared02.fact458 Shared01.fact416 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact155 : TopologyByExample.TDSpace (sp65) :=
  propLogic34 _ _ _ Shared02.fact456 Shared02.fact984 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact156 : T1Space (sp65) :=
  propLogic34 _ _ _ Shared02.fact459 Shared02.fact930 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact157 : TopologyByExample.KCSpace (sp65) :=
  propLogic34 _ _ _ Shared02.fact432 Shared02.fact959 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact158 : ¬(T2Space (sp65)) :=
  propLogic29 _ _ _ Shared01.fact253 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact159 : TopologyByExample.DSpace (sp65) :=
  propLogic34 _ _ _ Shared02.fact442 Shared02.fact966 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact160 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic34 _ _ _ Shared02.fact460 Shared02.fact960 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact161 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact989 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact162 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ Shared02.fact933 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact985 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact937 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact936 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact961 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact167 : ¬(CompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact944 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact168 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact935 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact169 : ¬(PrespectralSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact956 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact170 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic34 _ _ _ Shared02.fact433 Shared01.fact234 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact982 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ Shared01.fact255 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact173 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ Shared02.fact975 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact174 : ¬(Countable (sp65)) :=
  propLogic33 _ _ _ Shared02.fact440 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact175 : ¬(FirstCountableTopology (sp65)) :=
  propLogic29 _ _ _ Shared02.fact979 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact176 : ¬(SecondCountableTopology (sp65)) :=
  propLogic29 _ _ _ Shared02.fact987 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact177 : ¬(BaireSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact948 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact178 : T0Space (sp65) :=
  propLogic34 _ _ _ Shared02.fact458 Shared02.fact994 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact179 : TopologyByExample.TDSpace (sp66) :=
  propLogic34 _ _ _ Shared03.fact328 Shared02.fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact180 : T1Space (sp66) :=
  propLogic34 _ _ _ Shared03.fact303 Shared02.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic29 _ _ _ Shared01.fact348 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact182 : ¬(T2Space (sp66)) :=
  propLogic29 _ _ _ Shared01.fact356 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact183 : TopologyByExample.DSpace (sp66) :=
  propLogic34 _ _ _ Shared03.fact324 Shared02.fact754 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact184 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic34 _ _ _ Shared03.fact331 Shared01.fact357 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact185 : TopologyByExample.SoberSpace (sp66) :=
  propLogic34 _ _ _ Shared03.fact321 Shared02.fact749 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic33 _ _ _ Shared03.fact306 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact187 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact309 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact190 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact322 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact191 : ¬(CompactSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact320 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact192 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact317 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact193 : ¬(PrespectralSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact308 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact194 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic34 _ _ _ Shared03.fact319 Shared01.fact330 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact327 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact197 : ¬(Finite (sp66)) :=
  propLogic33 _ _ _ Shared03.fact325 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact198 : ¬(Countable (sp66)) :=
  propLogic33 _ _ _ Shared03.fact323 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact199 : ¬(FirstCountableTopology (sp66)) :=
  propLogic29 _ _ _ Shared02.fact757 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact200 : ¬(SecondCountableTopology (sp66)) :=
  propLogic29 _ _ _ Shared02.fact763 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact201 : ¬(BaireSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact312 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact202 : T0Space (sp66) :=
  propLogic34 _ _ _ Shared03.fact330 Shared02.fact768 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty (sp58) := by
  have h404 : Nonempty TopologyByExample.SpecRealSpace := condition2
  let : Nonempty TopologyByExample.SpecRealSpace := h404
  have h403 : Nonempty (sp58) := inferInstance
  exact h403
private theorem fact205 : ¬(T1Space (sp37)) :=
  have _h405 : Nonempty (sp58) := condition204
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h408 : Nonempty (sp58) := condition204
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact207 : ¬(T2Space (sp37)) :=
  have _h411 : Nonempty (sp58) := condition204
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact208 : TopologyByExample.DSpace (sp37) :=
  propLogic36 _ _ fact88 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact209 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic36 _ _ fact89 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact210 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact90 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ fact91 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact212 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ fact92 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact93 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact94 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact215 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic31 _ _ fact95 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact216 : CompactSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact217 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ fact97 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact218 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact98 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact219 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic36 _ _ fact99 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact100 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h440 : Nonempty (sp58) := condition204
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact222 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact102 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact223 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact103 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact224 : ¬(FirstCountableTopology (sp37)) :=
  propLogic31 _ _ fact104 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact225 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ fact105 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact226 : ¬(BaireSpace (sp37)) :=
  propLogic31 _ _ fact106 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact227 : T0Space (sp37) :=
  propLogic36 _ _ fact107 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact228 : TopologyByExample.TDSpace (sp50) :=
  propLogic36 _ _ fact155 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty ℝ := by
  have h459 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (ℝ × ℝ) := by
  have h460 : Nonempty ℝ := condition229
  let : Nonempty ℝ := h460
  have h461 : Nonempty ℝ := condition229
  let : Nonempty ℝ := h461
  have h458 : Nonempty (ℝ × ℝ) := inferInstance
  exact h458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition231 : Nonempty (sp65) := by
  have h462 : Nonempty (ℝ × ℝ) := condition230
  let : Nonempty (ℝ × ℝ) := h462
  have h457 : Nonempty (sp65) := inferInstance
  exact h457
private theorem fact232 : ¬(T1Space (sp50)) :=
  have _h463 : Nonempty (sp65) := condition231
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h466 : Nonempty (sp65) := condition231
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact234 : ¬(T2Space (sp50)) :=
  have _h469 : Nonempty (sp65) := condition231
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact235 : TopologyByExample.DSpace (sp50) :=
  propLogic36 _ _ fact159 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact236 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic36 _ _ fact160 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact237 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ fact161 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ fact162 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact239 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic31 _ _ fact163 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ fact164 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ fact165 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact242 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic31 _ _ fact166 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact243 : CompactSpace (sp50) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact244 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic31 _ _ fact168 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact245 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ fact169 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact246 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic36 _ _ fact170 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic31 _ _ fact171 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h498 : Nonempty (sp65) := condition231
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact249 : ¬(Finite (sp50)) :=
  propLogic31 _ _ fact173 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact250 : ¬(Countable (sp50)) :=
  propLogic31 _ _ fact174 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact251 : ¬(FirstCountableTopology (sp50)) :=
  propLogic31 _ _ fact175 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact252 : ¬(SecondCountableTopology (sp50)) :=
  propLogic31 _ _ fact176 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact253 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ fact177 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact254 : T0Space (sp50) :=
  propLogic36 _ _ fact178 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact255 : T1Space (sp70) :=
  propLogic16 _ _ Shared03.fact303 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact256 : TopologyByExample.TDSpace (sp70) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp70)))
private theorem fact257 : TopologyByExample.TDSpace (sp62) :=
  propLogic34 _ _ _ Shared02.fact766 fact256 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact258 : T1Space (sp62) :=
  propLogic34 _ _ _ Shared02.fact753 fact255 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic33 _ _ _ Shared01.fact348 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact260 : ¬(T2Space (sp70)) :=
  propLogic81 _ _ _ Shared03.fact316 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact261 : ¬(T2Space (sp62)) :=
  propLogic29 _ _ _ fact260 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact262 : TopologyByExample.DSpace (sp70) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp70)))
private theorem fact263 : TopologyByExample.DSpace (sp62) :=
  propLogic34 _ _ _ Shared02.fact754 fact262 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact264 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ Shared03.fact302 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact265 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic34 _ _ _ Shared01.fact357 fact264 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact266 : TopologyByExample.SoberSpace (sp70) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared03.fact302 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact267 : TopologyByExample.SoberSpace (sp62) :=
  propLogic34 _ _ _ Shared02.fact749 fact266 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact268 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact269 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact270 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic95 _ _ _ fact269 Shared03.fact305 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact271 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic13 _ _ fact270 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact272 : ¬(LocallyPathConnectedSpace (sp70)) :=
  propLogic12 _ _ fact271 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact273 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp70)))
private theorem fact274 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic29 _ _ _ fact273 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact275 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic7 _ _ _ fact256 fact273 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp70)))
private theorem fact276 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic29 _ _ _ fact275 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact277 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic78 _ _ _ _ _ _ _ _ _ _ Shared03.fact317 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact278 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp70)))
private theorem fact279 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp70)))
private theorem fact280 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic29 _ _ _ fact279 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic29 _ _ _ fact278 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact282 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic25 _ _ _ fact266 fact277 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp70)))
private theorem fact283 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic29 _ _ _ fact282 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact284 : CompactSpace (sp70) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact285 : CompactSpace (sp62) :=
  propLogic34 _ _ _ Shared02.fact744 fact284 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact286 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic29 _ _ _ fact277 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact287 : ¬(PrespectralSpace (sp70)) :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp70)))
private theorem fact288 : ¬(PrespectralSpace (sp62)) :=
  propLogic29 _ _ _ fact287 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact289 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic76 _ _ _ _ _ _ _ _ _ _ Shared03.fact302 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact290 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic34 _ _ _ Shared01.fact330 fact289 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic12 _ _ Shared03.fact327 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic29 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic12 _ _ Shared03.fact304 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic29 _ _ _ fact293 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact295 : ¬(Finite (sp70)) :=
  propLogic14 _ _ Shared03.fact325 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact296 : ¬(Finite (sp62)) :=
  propLogic29 _ _ _ fact295 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact297 : ¬(Countable (sp70)) :=
  propLogic14 _ _ Shared03.fact323 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact298 : ¬(Countable (sp62)) :=
  propLogic29 _ _ _ fact297 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact299 : TopologyByExample.KCSpace (sp70) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact302 Shared03.fact326 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact300 : TopologyByExample.UniqueSequentialLimitsSpace (sp70) :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp70)))
private theorem fact301 : ¬(FirstCountableTopology (sp70)) :=
  propLogic3 _ _ _ fact300 fact260 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp70)))
private theorem fact302 : ¬(FirstCountableTopology (sp62)) :=
  propLogic29 _ _ _ fact301 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact303 : ¬(SecondCountableTopology (sp70)) :=
  propLogic13 _ _ fact301 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp70)))
private theorem fact304 : ¬(SecondCountableTopology (sp62)) :=
  propLogic29 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact305 : ¬(BaireSpace (sp70)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared03.fact312 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact306 : ¬(BaireSpace (sp62)) :=
  propLogic29 _ _ _ fact305 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact307 : T0Space (sp70) :=
  propLogic16 _ _ Shared03.fact330 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact308 : T0Space (sp62) :=
  propLogic34 _ _ _ Shared02.fact768 fact307 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact309 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact720 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact310 : ¬(T1Space (sp26)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact311 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact312 : ¬(T2Space (sp26)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact313 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact709 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact314 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact725 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact719 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact316 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic30 _ _ _ Shared01.fact697 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact716 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact318 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact698 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact319 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact701 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact320 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic35 _ _ _ Shared02.fact185 Shared01.fact706 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact321 : CompactSpace (sp26) :=
  propLogic35 _ _ _ Shared02.fact176 Shared01.fact704 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact322 : LocallyCompactSpace (sp26) :=
  propLogic35 _ _ _ Shared02.fact198 Shared01.fact714 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact323 : PrespectralSpace (sp26) :=
  propLogic35 _ _ _ Shared02.fact180 Shared01.fact705 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact324 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic35 _ _ _ Shared03.fact501 Shared01.fact703 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact325 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact327 : ¬(Finite (sp26)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact328 : ¬(Countable (sp26)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact329 : ¬(FirstCountableTopology (sp26)) :=
  propLogic30 _ _ _ Shared01.fact711 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact330 : ¬(SecondCountableTopology (sp26)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact331 : ¬(BaireSpace (sp26)) :=
  propLogic30 _ _ _ Shared01.fact700 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact332 : T0Space (sp26) :=
  propLogic35 _ _ _ Shared03.fact555 Shared01.fact721 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact333 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact682 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact334 : ¬(T1Space (sp40)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact335 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact336 : ¬(T2Space (sp40)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact337 : TopologyByExample.DSpace (sp40) :=
  propLogic35 _ _ _ Shared02.fact188 Shared00.fact670 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact688 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact339 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact680 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact340 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ _ Shared00.fact649 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact341 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact677 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact342 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact650 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact343 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact652 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact344 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic35 _ _ _ Shared02.fact185 Shared00.fact663 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact345 : CompactSpace (sp40) :=
  propLogic35 _ _ _ Shared02.fact176 Shared00.fact658 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact346 : LocallyCompactSpace (sp40) :=
  propLogic35 _ _ _ Shared02.fact198 Shared00.fact676 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact347 : PrespectralSpace (sp40) :=
  propLogic35 _ _ _ Shared02.fact180 Shared00.fact660 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact348 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic35 _ _ _ Shared03.fact501 Shared00.fact655 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact349 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact351 : ¬(Finite (sp40)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact352 : ¬(Countable (sp40)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact353 : ¬(FirstCountableTopology (sp40)) :=
  propLogic30 _ _ _ Shared00.fact673 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact354 : ¬(SecondCountableTopology (sp40)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact355 : ¬(BaireSpace (sp40)) :=
  propLogic30 _ _ _ Shared00.fact651 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact356 : T0Space (sp40) :=
  propLogic35 _ _ _ Shared03.fact555 Shared00.fact683 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact357 : TopologyByExample.TDSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact211 Shared03.fact21 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact358 : ¬(T1Space (sp44)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact359 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact360 : ¬(T2Space (sp44)) :=
  propLogic29 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact361 : TopologyByExample.DSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact188 Shared03.fact13 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact362 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact363 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact364 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic29 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact365 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact366 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact367 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact368 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact369 : CompactSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact7 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact370 : LocallyCompactSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact371 : PrespectralSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact372 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic34 _ _ _ Shared03.fact501 Shared03.fact6 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact375 : ¬(Finite (sp44)) :=
  propLogic29 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact376 : ¬(Countable (sp44)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact377 : ¬(FirstCountableTopology (sp44)) :=
  propLogic29 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact378 : ¬(SecondCountableTopology (sp44)) :=
  propLogic29 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact379 : ¬(BaireSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact380 : T0Space (sp44) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact22 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact381 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact382 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact383 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact384 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact385 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact386 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact387 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact388 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact389 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact390 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ _ fact382 fact389 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact383 fact390 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact392 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact383 fact390 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact393 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact394 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition395 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h787 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h787
private theorem fact396 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h788 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition395
  propLogic2 _ _ fact394 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact397 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic95 _ _ _ fact386 fact396 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact398 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic25 _ _ _ fact387 fact397 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact399 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ _ fact381 fact388 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact400 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact401 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact402 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact399 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact403 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact404 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact388 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact405 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact406 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact405 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact407 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact408 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact409 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact410 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact411 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact412 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact413 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic30 _ _ _ Shared03.fact1056 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(T1Space (sp27)) :=
  propLogic30 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic30 _ _ _ Shared03.fact1048 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(T2Space (sp27)) :=
  propLogic26 _ _ _ Shared01.fact253 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : TopologyByExample.DSpace (sp27) :=
  propLogic35 _ _ _ Shared02.fact966 Shared03.fact1044 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic35 _ _ _ Shared02.fact960 Shared03.fact1061 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact989 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic26 _ _ _ Shared02.fact933 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact985 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact937 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact936 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact961 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(CompactSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact944 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact935 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : ¬(PrespectralSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact956 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic30 _ _ _ Shared03.fact1038 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact982 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic26 _ _ _ Shared01.fact255 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(Finite (sp27)) :=
  propLogic26 _ _ _ Shared02.fact975 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : Countable (sp27) :=
  propLogic35 _ _ _ Shared02.fact940 Shared03.fact1043 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(FirstCountableTopology (sp27)) :=
  propLogic26 _ _ _ Shared02.fact979 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(SecondCountableTopology (sp27)) :=
  propLogic26 _ _ _ Shared02.fact987 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(BaireSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact948 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : T0Space (sp27) :=
  propLogic35 _ _ _ Shared02.fact994 Shared03.fact1057 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : TopologyByExample.TDSpace (sp57) :=
  propLogic50 _ _ _ Shared03.fact1022 Shared02.fact984 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact438 : ¬(T1Space (sp57)) :=
  propLogic28 _ _ _ Shared03.fact1028 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic28 _ _ _ Shared02.fact812 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact440 : ¬(T2Space (sp57)) :=
  propLogic37 _ _ _ Shared01.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact441 : TopologyByExample.DSpace (sp57) :=
  propLogic50 _ _ _ Shared03.fact654 Shared02.fact966 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact442 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic50 _ _ _ Shared01.fact505 Shared02.fact960 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact989 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact444 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic37 _ _ _ Shared02.fact933 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact445 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact985 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact937 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact936 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact448 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact961 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact449 : ¬(CompactSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact944 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact450 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact935 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact451 : ¬(PrespectralSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact956 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact452 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic28 _ _ _ Shared03.fact627 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact455 : ¬(Finite (sp57)) :=
  propLogic37 _ _ _ Shared02.fact975 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact456 : Countable (sp57) :=
  propLogic50 _ _ _ Shared03.fact1010 Shared02.fact940 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact457 : ¬(FirstCountableTopology (sp57)) :=
  propLogic37 _ _ _ Shared02.fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact458 : ¬(SecondCountableTopology (sp57)) :=
  propLogic37 _ _ _ Shared02.fact987 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact459 : ¬(BaireSpace (sp57)) :=
  propLogic37 _ _ _ Shared02.fact948 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact460 : T0Space (sp57) :=
  propLogic50 _ _ _ Shared03.fact673 Shared02.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp69)))
private theorem fact461 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact413 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition462 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h915 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h915
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition463 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h917 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h917
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition464 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h916 : Nonempty TopologyByExample.PosetTwoZeros := condition462
  let : Nonempty TopologyByExample.PosetTwoZeros := h916
  have h918 : Nonempty TopologyByExample.NatTopScottSpace := condition463
  let : Nonempty TopologyByExample.NatTopScottSpace := h918
  have h914 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h914
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition465 : Nonempty (sp27) := by
  have h919 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition464
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h919
  have h913 : Nonempty (sp27) := inferInstance
  exact h913
private theorem fact466 : ¬(T1Space (sp7)) :=
  have _h920 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact467 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h923 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact468 : ¬(T2Space (sp7)) :=
  have _h926 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact469 : TopologyByExample.DSpace (sp7) :=
  propLogic36 _ _ fact417 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact470 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic36 _ _ fact418 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact471 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact419 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact472 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact420 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact473 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic31 _ _ fact421 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact422 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact475 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact423 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact476 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic31 _ _ fact424 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact477 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact478 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ fact426 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact479 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact427 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact480 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ fact428 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact481 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact429 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact482 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h955 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact483 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact431 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact484 : Countable (sp7) :=
  propLogic36 _ _ fact432 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact485 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ fact433 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact486 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact434 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact487 : ¬(BaireSpace (sp7)) :=
  propLogic31 _ _ fact435 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact488 : T0Space (sp7) :=
  propLogic36 _ _ fact436 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact489 : TopologyByExample.TDSpace (sp36) :=
  propLogic36 _ _ fact437 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition490 : Nonempty (sp57) := by
  have h973 : Nonempty TopologyByExample.PosetTwoZeros := condition462
  let : Nonempty TopologyByExample.PosetTwoZeros := h973
  have h972 : Nonempty (sp57) := inferInstance
  exact h972
private theorem fact491 : ¬(T1Space (sp36)) :=
  have _h974 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact492 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h977 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact493 : ¬(T2Space (sp36)) :=
  have _h980 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact494 : TopologyByExample.DSpace (sp36) :=
  propLogic36 _ _ fact441 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact495 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic36 _ _ fact442 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact496 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ fact443 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact497 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ fact444 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact498 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic31 _ _ fact445 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact499 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact446 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact500 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ fact447 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact501 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic31 _ _ fact448 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact502 : CompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact503 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic31 _ _ fact450 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact504 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact451 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact505 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic31 _ _ fact452 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact453 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1009 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact508 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact455 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact509 : Countable (sp36) :=
  propLogic36 _ _ fact456 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact510 : ¬(FirstCountableTopology (sp36)) :=
  propLogic31 _ _ fact457 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact511 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ fact458 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact512 : ¬(BaireSpace (sp36)) :=
  propLogic31 _ _ fact459 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact513 : T0Space (sp36) :=
  propLogic36 _ _ fact460 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact514 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic28 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact515 : ¬(T1Space (sp54)) :=
  propLogic28 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic28 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact517 : ¬(T2Space (sp54)) :=
  propLogic37 _ _ _ Shared01.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact518 : TopologyByExample.DSpace (sp54) :=
  propLogic50 _ _ _ Shared03.fact692 Shared02.fact966 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact519 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic50 _ _ _ Shared03.fact694 Shared02.fact960 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact520 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact989 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact521 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic37 _ _ _ Shared02.fact933 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact985 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact523 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact937 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact524 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact936 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact525 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact961 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact526 : ¬(CompactSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact944 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact527 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact935 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact528 : ¬(PrespectralSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact956 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact529 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic50 _ _ _ Shared03.fact221 Shared01.fact234 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic37 _ _ _ Shared01.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact532 : ¬(Finite (sp54)) :=
  propLogic37 _ _ _ Shared02.fact975 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact533 : Countable (sp54) :=
  propLogic50 _ _ _ Shared03.fact162 Shared02.fact940 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact534 : ¬(FirstCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared02.fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact535 : ¬(SecondCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared02.fact987 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact536 : ¬(BaireSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact948 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact537 : T0Space (sp54) :=
  propLogic50 _ _ _ Shared03.fact199 Shared02.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact538 : TopologyByExample.TDSpace (sp53) :=
  propLogic34 _ _ _ Shared02.fact901 Shared01.fact415 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp60)))
private theorem fact539 : ¬(T1Space (sp53)) :=
  propLogic29 _ _ _ Shared01.fact417 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp60)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic29 _ _ _ fact111 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact541 : ¬(T2Space (sp53)) :=
  propLogic29 _ _ _ fact119 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp60)))
private theorem fact542 : TopologyByExample.DSpace (sp53) :=
  propLogic34 _ _ _ Shared02.fact894 Shared01.fact408 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact543 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic34 _ _ _ Shared02.fact928 Shared01.fact418 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp60)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic29 _ _ _ Shared01.fact414 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp60)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic29 _ _ _ fact124 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp60)))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic29 _ _ _ fact126 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp60)))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic29 _ _ _ fact128 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic29 _ _ _ fact130 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact549 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic29 _ _ _ Shared01.fact406 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact550 : ¬(CompactSpace (sp53)) :=
  propLogic33 _ _ _ Shared02.fact917 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact551 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic29 _ _ _ Shared01.fact410 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact552 : ¬(PrespectralSpace (sp53)) :=
  propLogic29 _ _ _ fact135 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp60)))
private theorem fact553 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic34 _ _ _ Shared02.fact916 fact137 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp60)))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic29 _ _ _ fact139 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp60)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic29 _ _ _ fact146 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp60)))
private theorem fact556 : ¬(Finite (sp53)) :=
  propLogic29 _ _ _ fact148 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp60)))
private theorem fact557 : Countable (sp53) :=
  propLogic34 _ _ _ Shared03.fact52 Shared01.fact407 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact558 : ¬(FirstCountableTopology (sp53)) :=
  propLogic29 _ _ _ Shared01.fact409 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact559 : ¬(SecondCountableTopology (sp53)) :=
  propLogic29 _ _ _ Shared01.fact413 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact560 : ¬(BaireSpace (sp53)) :=
  propLogic29 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp60)))
private theorem fact561 : T0Space (sp53) :=
  propLogic34 _ _ _ Shared02.fact903 Shared01.fact416 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp60)))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic31 _ _ fact514 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition563 : Nonempty (sp54) := by
  have h1123 : Nonempty TopologyByExample.NatTopScottSpace := condition463
  let : Nonempty TopologyByExample.NatTopScottSpace := h1123
  have h1122 : Nonempty (sp54) := inferInstance
  exact h1122
private theorem fact564 : ¬(T1Space (sp33)) :=
  have _h1124 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact565 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1127 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact566 : ¬(T2Space (sp33)) :=
  have _h1130 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact567 : TopologyByExample.DSpace (sp33) :=
  propLogic36 _ _ fact518 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact568 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic36 _ _ fact519 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact569 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic31 _ _ fact520 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact570 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic31 _ _ fact521 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact571 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic31 _ _ fact522 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact572 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic31 _ _ fact523 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact573 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic31 _ _ fact524 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact574 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic31 _ _ fact525 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact575 : CompactSpace (sp33) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact576 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic31 _ _ fact527 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact577 : ¬(PrespectralSpace (sp33)) :=
  propLogic31 _ _ fact528 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact578 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic36 _ _ fact529 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact579 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic31 _ _ fact530 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact580 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1159 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact581 : ¬(Finite (sp33)) :=
  propLogic31 _ _ fact532 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact582 : Countable (sp33) :=
  propLogic36 _ _ fact533 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact583 : ¬(FirstCountableTopology (sp33)) :=
  propLogic31 _ _ fact534 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact584 : ¬(SecondCountableTopology (sp33)) :=
  propLogic31 _ _ fact535 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact585 : ¬(BaireSpace (sp33)) :=
  propLogic31 _ _ fact536 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact586 : T0Space (sp33) :=
  propLogic36 _ _ fact537 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact587 : TopologyByExample.TDSpace (sp32) :=
  propLogic34 _ _ _ Shared02.fact211 Shared01.fact786 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : ¬(T1Space (sp32)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact590 : ¬(T2Space (sp32)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact775 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact592 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact790 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact593 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact785 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact594 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic29 _ _ _ Shared01.fact759 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact595 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact783 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact596 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact760 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact764 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact598 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic34 _ _ _ Shared02.fact185 Shared01.fact769 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact599 : CompactSpace (sp32) :=
  propLogic34 _ _ _ Shared02.fact176 Shared01.fact767 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact600 : LocallyCompactSpace (sp32) :=
  propLogic34 _ _ _ Shared02.fact198 Shared01.fact779 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact601 : ¬(PrespectralSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact768 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact602 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact765 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact603 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact604 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact605 : ¬(Finite (sp32)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact606 : ¬(Countable (sp32)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact607 : FirstCountableTopology (sp32) :=
  propLogic34 _ _ _ Shared03.fact518 Shared01.fact777 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact608 : ¬(SecondCountableTopology (sp32)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact609 : ¬(BaireSpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact761 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact610 : T0Space (sp32) :=
  propLogic34 _ _ _ Shared03.fact555 Shared01.fact787 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact611 : TopologyByExample.TDSpace (sp23) :=
  propLogic35 _ _ _ Shared02.fact211 Shared00.fact576 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact612 : ¬(T1Space (sp23)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact613 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : ¬(T2Space (sp23)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact615 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact560 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ _ Shared00.fact543 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact572 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact546 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact621 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic35 _ _ _ Shared02.fact185 Shared00.fact557 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact623 : CompactSpace (sp23) :=
  propLogic35 _ _ _ Shared02.fact176 Shared00.fact552 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : LocallyCompactSpace (sp23) :=
  propLogic35 _ _ _ Shared02.fact198 Shared00.fact568 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : PrespectralSpace (sp23) :=
  propLogic35 _ _ _ Shared02.fact180 Shared00.fact554 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact550 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : ¬(Finite (sp23)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : ¬(Countable (sp23)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact631 : FirstCountableTopology (sp23) :=
  propLogic35 _ _ _ Shared03.fact518 Shared00.fact565 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact632 : ¬(SecondCountableTopology (sp23)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact633 : ¬(BaireSpace (sp23)) :=
  propLogic30 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact634 : T0Space (sp23) :=
  propLogic35 _ _ _ Shared03.fact555 Shared00.fact578 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact635 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(T1Space (sp5)) :=
  propLogic29 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact847 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(T2Space (sp5)) :=
  propLogic29 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : TopologyByExample.DSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact188 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact640 : TopologyByExample.DSpace (sp5) :=
  propLogic34 _ _ _ fact639 Shared03.fact838 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic29 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact851 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact820 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact826 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact185 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact648 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic34 _ _ _ fact647 Shared03.fact836 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : CompactSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact176 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact650 : CompactSpace (sp5) :=
  propLogic34 _ _ _ fact649 Shared03.fact831 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : LocallyCompactSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact198 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact652 : LocallyCompactSpace (sp5) :=
  propLogic34 _ _ _ fact651 Shared03.fact848 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : PrespectralSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact180 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact654 : PrespectralSpace (sp5) :=
  propLogic34 _ _ _ fact653 Shared03.fact833 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition655 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1312 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition656 : Nonempty (sp67) := by
  have h1313 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition655
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1313
  have h1311 : Nonempty (sp67) := inferInstance
  exact h1311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition657 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1315 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1315
private theorem fact658 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1314 : Nonempty (sp67) := condition656
  have _h1316 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic61 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact659 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic33 _ _ _ fact658 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1321 : Nonempty (sp67) := condition656
  have _h1322 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic33 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact864 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(Finite (sp5)) :=
  propLogic29 _ _ _ Shared03.fact842 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(Countable (sp47)) :=
  have _h1331 : Nonempty (sp67) := condition656
  have _h1332 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact665 : ¬(Countable (sp5)) :=
  propLogic33 _ _ _ fact664 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : FirstCountableTopology (sp47) :=
  propLogic41 _ _ _ Shared03.fact518 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact667 : FirstCountableTopology (sp5) :=
  propLogic34 _ _ _ fact666 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(SecondCountableTopology (sp47)) :=
  have _h1341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic12 _ _ Shared03.fact542 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact669 : ¬(SecondCountableTopology (sp5)) :=
  propLogic33 _ _ _ fact668 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : ¬(BaireSpace (sp5)) :=
  propLogic29 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : T0Space (sp47) :=
  propLogic41 _ _ _ Shared03.fact555 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact672 : T0Space (sp5) :=
  propLogic34 _ _ _ fact671 Shared03.fact856 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : TopologyByExample.TDSpace (sp34) :=
  propLogic35 _ _ _ Shared02.fact211 Shared02.fact584 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact674 : ¬(T1Space (sp34)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact676 : ¬(T2Space (sp34)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact677 : TopologyByExample.DSpace (sp34) :=
  propLogic35 _ _ _ Shared02.fact188 Shared02.fact568 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact590 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact582 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact680 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic30 _ _ _ Shared02.fact550 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact580 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact553 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact555 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact684 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic35 _ _ _ Shared02.fact185 Shared02.fact564 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact685 : CompactSpace (sp34) :=
  propLogic35 _ _ _ Shared02.fact176 Shared02.fact559 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact686 : LocallyCompactSpace (sp34) :=
  propLogic35 _ _ _ Shared02.fact198 Shared02.fact576 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact687 : PrespectralSpace (sp34) :=
  propLogic35 _ _ _ Shared02.fact180 Shared02.fact561 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact688 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact557 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact691 : ¬(Finite (sp34)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact692 : ¬(Countable (sp34)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact693 : FirstCountableTopology (sp34) :=
  propLogic35 _ _ _ Shared03.fact518 Shared02.fact573 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact694 : ¬(SecondCountableTopology (sp34)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact695 : ¬(BaireSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact554 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact696 : T0Space (sp34) :=
  propLogic35 _ _ _ Shared03.fact555 Shared02.fact586 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact697 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic26 _ _ _ Shared02.fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact698 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic29 _ _ _ fact697 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact699 : ¬(T1Space (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1145 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1134 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact701 : ¬(T2Space (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic33 _ _ _ Shared03.fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1140 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1141 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic26 _ _ _ Shared02.fact517 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact706 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic29 _ _ _ fact705 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact707 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic35 _ _ _ Shared03.fact534 Shared01.fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact708 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact1269 fact707 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic26 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact710 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic29 _ _ _ fact709 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact711 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic26 _ _ _ Shared02.fact520 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact712 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic29 _ _ _ fact711 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact713 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic41 _ _ _ Shared02.fact185 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact714 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic35 _ _ _ Shared02.fact535 fact713 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact715 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact240 fact714 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact716 : CompactSpace (sp14) :=
  propLogic35 _ _ _ Shared02.fact532 Shared01.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact717 : CompactSpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact763 fact716 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact718 : LocallyCompactSpace (sp45) :=
  propLogic41 _ _ _ Shared02.fact198 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact719 : LocallyCompactSpace (sp14) :=
  propLogic35 _ _ _ Shared02.fact525 fact718 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact720 : LocallyCompactSpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact239 fact719 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact721 : PrespectralSpace (sp45) :=
  propLogic41 _ _ _ Shared02.fact180 Shared03.fact483 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact722 : PrespectralSpace (sp14) :=
  propLogic35 _ _ _ Shared02.fact524 fact721 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact723 : PrespectralSpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact766 fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact724 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic30 _ _ _ Shared01.fact663 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact725 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic29 _ _ _ fact724 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1460 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1460
private theorem fact727 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1459 : Nonempty (sp67) := condition656
  have _h1461 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic30 _ _ _ fact727 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact729 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic29 _ _ _ fact728 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact730 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact731 : ¬(Finite (sp2)) :=
  propLogic33 _ _ _ Shared03.fact1133 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact732 : ¬(Countable (sp45)) :=
  have _h1472 : Nonempty (sp67) := condition656
  have _h1473 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact733 : ¬(Countable (sp14)) :=
  propLogic30 _ _ _ fact732 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact734 : ¬(Countable (sp2)) :=
  propLogic29 _ _ _ fact733 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact735 : FirstCountableTopology (sp14) :=
  propLogic35 _ _ _ Shared03.fact522 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact736 : FirstCountableTopology (sp2) :=
  propLogic34 _ _ _ Shared03.fact780 fact735 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact737 : ¬(SecondCountableTopology (sp14)) :=
  propLogic30 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact738 : ¬(SecondCountableTopology (sp2)) :=
  propLogic29 _ _ _ fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact739 : ¬(BaireSpace (sp2)) :=
  propLogic33 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact740 : T0Space (sp14) :=
  propLogic35 _ _ _ Shared03.fact556 Shared01.fact695 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact741 : T0Space (sp2) :=
  propLogic34 _ _ _ Shared03.fact289 fact740 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact742 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1130 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact743 : ¬(T1Space (sp4)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact745 : ¬(T2Space (sp4)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact746 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1116 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact747 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1134 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact748 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1129 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact749 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1103 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact750 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic35 _ _ _ Shared03.fact532 Shared01.fact1126 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact751 : TopologyByExample.BSpace (sp4) :=
  propLogic35 _ _ _ Shared02.fact165 Shared01.fact1105 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact752 : TopologyByExample.CSpace (sp4) :=
  propLogic35 _ _ _ Shared02.fact173 Shared01.fact1108 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact753 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic35 _ _ _ Shared02.fact185 Shared01.fact1114 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact754 : CompactSpace (sp4) :=
  propLogic35 _ _ _ Shared02.fact176 Shared01.fact1110 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact755 : LocallyCompactSpace (sp4) :=
  propLogic35 _ _ _ Shared02.fact198 Shared01.fact1122 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact756 : PrespectralSpace (sp4) :=
  propLogic35 _ _ _ Shared02.fact180 Shared01.fact1113 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact757 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1109 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact759 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact760 : ¬(Finite (sp4)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact761 : ¬(Countable (sp4)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact762 : FirstCountableTopology (sp4) :=
  propLogic35 _ _ _ Shared03.fact518 Shared01.fact1120 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact763 : ¬(SecondCountableTopology (sp4)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact764 : ¬(BaireSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1106 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact765 : T0Space (sp4) :=
  propLogic35 _ _ _ Shared03.fact555 Shared01.fact1131 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact766 : TopologyByExample.TDSpace (sp45) :=
  propLogic41 _ _ _ Shared02.fact211 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact767 : TopologyByExample.TDSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact793 fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact768 : ¬(T1Space (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1145 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact769 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1134 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact770 : ¬(T2Space (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact771 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic33 _ _ _ Shared03.fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1140 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1141 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact774 : AlexandrovDiscrete (sp67) :=
  propLogic85 _ _ _ Shared03.fact513 Shared02.fact163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact775 : AlexandrovDiscrete (sp45) :=
  propLogic41 _ _ _ fact774 Shared03.fact478 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact776 : AlexandrovDiscrete (sp19) :=
  propLogic34 _ _ _ Shared03.fact238 fact775 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact777 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact1269 Shared01.fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact778 : TopologyByExample.BSpace (sp45) :=
  propLogic41 _ _ _ Shared02.fact165 Shared03.fact479 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact779 : TopologyByExample.BSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact751 fact778 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact780 : TopologyByExample.CSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact757 Shared01.fact661 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact240 fact713 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact782 : CompactSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact763 Shared01.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact783 : LocallyCompactSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact239 fact718 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact784 : PrespectralSpace (sp19) :=
  propLogic34 _ _ _ Shared03.fact766 fact721 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact785 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic29 _ _ _ Shared01.fact663 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic29 _ _ _ fact727 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact788 : ¬(Finite (sp19)) :=
  propLogic33 _ _ _ Shared03.fact1133 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact789 : ¬(Countable (sp19)) :=
  propLogic29 _ _ _ fact732 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact790 : FirstCountableTopology (sp19) :=
  propLogic34 _ _ _ Shared03.fact780 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact791 : ¬(SecondCountableTopology (sp19)) :=
  propLogic29 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact792 : ¬(BaireSpace (sp19)) :=
  propLogic33 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact793 : T0Space (sp19) :=
  propLogic34 _ _ _ Shared03.fact289 Shared01.fact695 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact794 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1151 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact795 : ¬(T1Space (sp21)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact797 : ¬(T2Space (sp21)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact798 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1127 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact799 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1130 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact800 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1133 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact801 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic34 _ _ _ Shared02.fact185 Shared02.fact1143 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact802 : ¬(CompactSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1138 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact803 : LocallyCompactSpace (sp21) :=
  propLogic34 _ _ _ Shared02.fact198 Shared02.fact1146 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact804 : ¬(PrespectralSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1139 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact807 : ¬(Finite (sp21)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact808 : ¬(Countable (sp21)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact809 : ¬(BaireSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact1132 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact810 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact1165 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact811 : ¬(T1Space (sp52)) :=
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact812 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact813 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact814 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact509 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact815 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact546 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact816 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact547 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact817 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic37 _ _ _ Shared03.fact1154 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact818 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic50 _ _ _ Shared03.fact532 Shared03.fact533 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact819 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact1156 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact820 : TopologyByExample.CSpace (sp52) :=
  propLogic50 _ _ _ Shared02.fact173 Shared03.fact1158 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact821 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic50 _ _ _ Shared02.fact185 Shared03.fact1161 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact822 : ¬(CompactSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact1159 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact823 : LocallyCompactSpace (sp52) :=
  propLogic50 _ _ _ Shared02.fact198 Shared03.fact1160 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact824 : ¬(PrespectralSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact1155 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact825 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic50 _ _ _ Shared03.fact501 Shared03.fact502 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact826 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact827 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact828 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact829 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact830 : FirstCountableTopology (sp52) :=
  propLogic50 _ _ _ Shared03.fact518 Shared03.fact520 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact831 : ¬(SecondCountableTopology (sp52)) :=
  propLogic28 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact832 : ¬(BaireSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact1157 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact833 : T0Space (sp52) :=
  propLogic50 _ _ _ Shared03.fact555 Shared03.fact545 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact834 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic31 _ _ fact794 («conditional_rule.open-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition835 : Nonempty (sp21) := by
  have h1679 : Nonempty (sp67) := condition656
  let : Nonempty (sp67) := h1679
  have h1678 : Nonempty (sp21) := inferInstance
  exact h1678
private theorem fact836 : ¬(T1Space (sp3)) :=
  have _h1680 : Nonempty (sp21) := condition835
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact837 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1683 : Nonempty (sp21) := condition835
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact838 : ¬(T2Space (sp3)) :=
  have _h1686 : Nonempty (sp21) := condition835
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact839 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic31 _ _ fact798 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact840 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic31 _ _ fact799 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact841 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic31 _ _ fact800 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact842 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic36 _ _ fact801 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact843 : LocallyCompactSpace (sp3) :=
  propLogic36 _ _ fact803 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact844 : ¬(PrespectralSpace (sp3)) :=
  propLogic31 _ _ fact804 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact845 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic31 _ _ fact805 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact846 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1703 : Nonempty (sp21) := condition835
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact847 : ¬(Finite (sp3)) :=
  propLogic31 _ _ fact807 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact848 : ¬(Countable (sp3)) :=
  propLogic31 _ _ fact808 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact849 : ¬(BaireSpace (sp3)) :=
  propLogic31 _ _ fact809 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact850 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic31 _ _ fact810 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition851 : Nonempty (sp52) := by
  have h1715 : Nonempty (sp67) := condition656
  let : Nonempty (sp67) := h1715
  have h1714 : Nonempty (sp52) := inferInstance
  exact h1714
private theorem fact852 : ¬(T1Space (sp30)) :=
  have _h1716 : Nonempty (sp52) := condition851
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1719 : Nonempty (sp52) := condition851
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact854 : ¬(T2Space (sp30)) :=
  have _h1722 : Nonempty (sp52) := condition851
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact855 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic31 _ _ fact814 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact856 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic31 _ _ fact815 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact857 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact816 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact858 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic31 _ _ fact817 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact859 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic36 _ _ fact818 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact819 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact861 : TopologyByExample.CSpace (sp30) :=
  propLogic36 _ _ fact820 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact862 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic36 _ _ fact821 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact863 : CompactSpace (sp30) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact864 : LocallyCompactSpace (sp30) :=
  propLogic36 _ _ fact823 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact865 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact824 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact866 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic36 _ _ fact825 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact826 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1751 : Nonempty (sp52) := condition851
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact869 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact828 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact870 : ¬(Countable (sp30)) :=
  propLogic31 _ _ fact829 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact871 : FirstCountableTopology (sp30) :=
  propLogic36 _ _ fact830 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact872 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ fact831 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact873 : ¬(BaireSpace (sp30)) :=
  propLogic31 _ _ fact832 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact874 : T0Space (sp30) :=
  propLogic36 _ _ fact833 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact875 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact876 : ¬(T1Space (sp39)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact877 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact878 : ¬(T2Space (sp39)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact879 : TopologyByExample.DSpace (sp39) :=
  propLogic35 _ _ _ Shared02.fact188 Shared03.fact838 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact880 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact881 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact882 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic30 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact883 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact851 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact884 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact820 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact885 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact826 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact886 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic35 _ _ _ Shared02.fact185 Shared03.fact836 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact887 : CompactSpace (sp39) :=
  propLogic35 _ _ _ Shared02.fact176 Shared03.fact831 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact888 : LocallyCompactSpace (sp39) :=
  propLogic35 _ _ _ Shared02.fact198 Shared03.fact848 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact889 : PrespectralSpace (sp39) :=
  propLogic35 _ _ _ Shared02.fact180 Shared03.fact833 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact890 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic35 _ _ _ Shared03.fact501 Shared03.fact829 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : ¬(Finite (sp39)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : ¬(Countable (sp39)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : FirstCountableTopology (sp39) :=
  propLogic35 _ _ _ Shared03.fact518 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(SecondCountableTopology (sp39)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(BaireSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : T0Space (sp39) :=
  propLogic35 _ _ _ Shared03.fact555 Shared03.fact856 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : TopologyByExample.TDSpace (sp61) :=
  propLogic34 _ _ _ Shared02.fact211 Shared03.fact849 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact900 : ¬(T1Space (sp61)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact901 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact846 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact902 : ¬(T2Space (sp61)) :=
  propLogic29 _ _ _ Shared03.fact859 («conditional_rule.sum-t2» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact903 : TopologyByExample.DSpace (sp61) :=
  propLogic34 _ _ _ Shared02.fact188 Shared03.fact815 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact904 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact816 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact905 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-sober» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact906 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic29 _ _ _ Shared03.fact811 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact907 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact850 («conditional_rule.sum-scott» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact908 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact819 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact909 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact818 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact910 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact835 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact911 : CompactSpace (sp61) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact830 («conditional_rule.sum-compact» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact912 : LocallyCompactSpace (sp61) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact913 : PrespectralSpace (sp61) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact832 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact914 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic34 _ _ _ Shared03.fact501 Shared02.fact110 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact915 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact916 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact917 : ¬(Finite (sp61)) :=
  propLogic29 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact918 : ¬(Countable (sp61)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact919 : FirstCountableTopology (sp61) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact844 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact920 : ¬(SecondCountableTopology (sp61)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact921 : ¬(BaireSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact824 («conditional_rule.sum-baire» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact922 : T0Space (sp61) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact855 («conditional_rule.sum-t0» (X := (sp67)) (Y := (CofiniteTopology ℕ)))
private theorem fact923 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1097 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact924 : ¬(T1Space (sp22)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact925 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact926 : ¬(T2Space (sp22)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact927 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1090 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact928 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1101 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact929 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1096 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact930 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1081 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact931 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic35 _ _ _ Shared03.fact532 Shared00.fact1094 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1082 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1084 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact934 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic35 _ _ _ Shared02.fact185 Shared00.fact1089 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact935 : CompactSpace (sp22) :=
  propLogic35 _ _ _ Shared02.fact176 Shared00.fact1087 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact936 : LocallyCompactSpace (sp22) :=
  propLogic35 _ _ _ Shared02.fact198 Shared00.fact1093 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact937 : PrespectralSpace (sp22) :=
  propLogic35 _ _ _ Shared02.fact180 Shared00.fact1088 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact938 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic35 _ _ _ Shared03.fact501 Shared00.fact1085 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact940 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact941 : ¬(Finite (sp22)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact942 : ¬(Countable (sp22)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact943 : FirstCountableTopology (sp22) :=
  propLogic35 _ _ _ Shared03.fact518 Shared00.fact1091 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact944 : ¬(SecondCountableTopology (sp22)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact945 : ¬(BaireSpace (sp22)) :=
  propLogic30 _ _ _ Shared00.fact1083 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact946 : T0Space (sp22) :=
  propLogic35 _ _ _ Shared03.fact555 Shared00.fact1098 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact947 : TopologyByExample.TDSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact211 Shared03.fact794 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact948 : ¬(T1Space (sp16)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact949 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact950 : ¬(T2Space (sp16)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact951 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic30 _ _ _ Shared03.fact775 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact952 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic30 _ _ _ Shared03.fact800 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact953 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic30 _ _ _ Shared03.fact791 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact954 : AlexandrovDiscrete (sp16) :=
  propLogic35 _ _ _ fact774 Shared03.fact749 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic30 _ _ _ Shared03.fact787 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact956 : TopologyByExample.BSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact165 Shared03.fact752 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact957 : TopologyByExample.CSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact173 Shared03.fact758 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact958 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact185 Shared03.fact770 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact959 : CompactSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact176 Shared03.fact764 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact960 : LocallyCompactSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact198 Shared03.fact786 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact961 : PrespectralSpace (sp16) :=
  propLogic35 _ _ _ Shared02.fact180 Shared03.fact767 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact962 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic35 _ _ _ Shared03.fact501 Shared03.fact761 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact963 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact964 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact965 : ¬(Finite (sp16)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact966 : ¬(Countable (sp16)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact967 : FirstCountableTopology (sp16) :=
  propLogic35 _ _ _ Shared03.fact518 Shared03.fact781 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact968 : ¬(SecondCountableTopology (sp16)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact969 : ¬(BaireSpace (sp16)) :=
  propLogic30 _ _ _ Shared03.fact755 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact970 : T0Space (sp16) :=
  propLogic35 _ _ _ Shared03.fact555 Shared03.fact795 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact971 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic30 _ _ _ Shared00.fact1075 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact972 : ¬(T1Space (sp24)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact974 : ¬(T2Space (sp24)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact975 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic30 _ _ _ Shared00.fact1067 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact976 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic30 _ _ _ Shared00.fact1079 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact977 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic30 _ _ _ Shared00.fact1074 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact978 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic30 _ _ _ Shared00.fact1056 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact979 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact532 Shared00.fact1072 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact980 : TopologyByExample.BSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact165 Shared00.fact1057 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact981 : TopologyByExample.CSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact173 Shared00.fact1059 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact982 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact185 Shared00.fact1065 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact983 : CompactSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact176 Shared00.fact1062 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact984 : LocallyCompactSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact198 Shared00.fact1070 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact985 : PrespectralSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact180 Shared00.fact1064 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact986 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact501 Shared00.fact1061 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact987 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact989 : ¬(Finite (sp24)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact990 : ¬(Countable (sp24)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact991 : FirstCountableTopology (sp24) :=
  propLogic35 _ _ _ Shared03.fact518 Shared00.fact1068 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact992 : ¬(SecondCountableTopology (sp24)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact993 : ¬(BaireSpace (sp24)) :=
  propLogic30 _ _ _ Shared00.fact1058 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact994 : T0Space (sp24) :=
  propLogic35 _ _ _ Shared03.fact555 Shared00.fact1076 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact995 : TopologyByExample.TDSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact211 Shared03.fact793 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact996 : ¬(T1Space (sp55)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact998 : ¬(T2Space (sp55)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact999 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact251 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1000 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact1140 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1001 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact1141 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1002 : AlexandrovDiscrete (sp55) :=
  propLogic34 _ _ _ fact774 Shared03.fact238 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1003 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact532 Shared03.fact1269 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1004 : TopologyByExample.BSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact165 Shared03.fact751 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1005 : TopologyByExample.CSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact173 Shared03.fact757 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1006 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact240 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1007 : CompactSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact763 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1008 : LocallyCompactSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact239 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1009 : PrespectralSpace (sp55) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact766 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1010 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact501 Shared01.fact287 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1011 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1012 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1013 : ¬(Finite (sp55)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1014 : ¬(Countable (sp55)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1015 : FirstCountableTopology (sp55) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact780 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1016 : ¬(SecondCountableTopology (sp55)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1017 : ¬(BaireSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1018 : T0Space (sp55) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact289 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1019 : TopologyByExample.TDSpace (sp64) :=
  propLogic6 _ _ _ Shared03.fact328 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1020 : Nonempty TopologyByExample.ErdosSpace := by
  have h2056 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h2056
private theorem fact1021 : ¬(T1Space (sp64)) :=
  have _h2057 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic37 _ _ _ Shared03.fact496 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2061 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2062 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic84 _ _ _ Shared03.fact490 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : ¬(T2Space (sp64)) :=
  have _h2065 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2066 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic37 _ _ _ Shared03.fact497 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1024 : TopologyByExample.DSpace (sp64) :=
  propLogic6 _ _ _ Shared03.fact324 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : TopologyByExample.SoberSpace (sp64) :=
  propLogic6 _ _ _ Shared03.fact321 Shared03.fact493 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic0 _ _ fact1025 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact1027 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2075 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2076 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact306 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1028 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2079 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic38 _ _ _ _ _ Shared03.fact329 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2083 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2084 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact309 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1030 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2087 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2088 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact318 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h2091 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2092 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact322 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1032 : ¬(CompactSpace (sp64)) :=
  have _h2095 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact320 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1033 : ¬(LocallyCompactSpace (sp64)) :=
  have _h2099 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2100 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic53 _ _ _ Shared03.fact317 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1034 : ¬(PrespectralSpace (sp64)) :=
  have _h2103 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact308 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1035 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h2107 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic32 _ _ _ _ _ Shared03.fact481 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h2111 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact327 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2115 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact304 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1038 : ¬(Finite (sp64)) :=
  have _h2119 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact325 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1039 : ¬(Countable (sp64)) :=
  have _h2123 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2124 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic28 _ _ _ Shared03.fact323 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1040 : FirstCountableTopology (sp64) :=
  propLogic6 _ _ _ Shared03.fact326 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : SecondCountableTopology (sp64) :=
  propLogic6 _ _ _ Shared03.fact313 Shared03.fact492 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : ¬(BaireSpace (sp64)) :=
  have _h2131 : Nonempty TopologyByExample.ErdosSpace := condition1020
  have _h2132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic56 _ _ _ _ _ _ _ Shared03.fact312 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : T0Space (sp64) :=
  propLogic6 _ _ _ Shared03.fact330 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1044 : TopologyByExample.TDSpace (sp68) :=
  propLogic36 _ _ Shared03.fact328 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1045 : ¬(T1Space (sp68)) :=
  have _h2139 : Nonempty TopologyByExample.ErdosSpace := condition1020
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2142 : Nonempty TopologyByExample.ErdosSpace := condition1020
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1047 : ¬(T2Space (sp68)) :=
  have _h2145 : Nonempty TopologyByExample.ErdosSpace := condition1020
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1048 : TopologyByExample.DSpace (sp68) :=
  propLogic36 _ _ Shared03.fact324 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1049 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic36 _ _ Shared03.fact331 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1050 : TopologyByExample.SoberSpace (sp68) :=
  propLogic36 _ _ Shared03.fact321 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic31 _ _ Shared03.fact306 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1052 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic31 _ _ Shared03.fact329 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact309 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1054 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact318 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1055 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact322 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1056 : CompactSpace (sp68) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1057 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact317 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1058 : ¬(PrespectralSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact308 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1059 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic36 _ _ Shared03.fact319 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact327 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2174 : Nonempty TopologyByExample.ErdosSpace := condition1020
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1062 : ¬(Finite (sp68)) :=
  propLogic31 _ _ Shared03.fact325 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1063 : ¬(Countable (sp68)) :=
  propLogic31 _ _ Shared03.fact323 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1064 : FirstCountableTopology (sp68) :=
  propLogic36 _ _ Shared03.fact326 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1065 : SecondCountableTopology (sp68) :=
  propLogic36 _ _ Shared03.fact313 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1066 : ¬(BaireSpace (sp68)) :=
  propLogic31 _ _ Shared03.fact312 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1067 : T0Space (sp68) :=
  propLogic36 _ _ Shared03.fact330 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1068 : TopologyByExample.TDSpace (sp31) :=
  propLogic35 _ _ _ fact32 Shared01.fact565 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : ¬(T1Space (sp31)) :=
  propLogic30 _ _ _ Shared01.fact567 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic30 _ _ _ Shared01.fact559 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1071 : ¬(T2Space (sp31)) :=
  propLogic30 _ _ _ Shared01.fact569 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic30 _ _ _ Shared01.fact555 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1073 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ _ Shared01.fact570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1074 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ _ Shared01.fact564 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1075 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic26 _ _ _ fact45 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1076 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic26 _ _ _ fact47 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1077 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic26 _ _ _ fact50 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1078 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic26 _ _ _ fact49 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic35 _ _ _ fact56 Shared01.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1080 : CompactSpace (sp31) :=
  propLogic35 _ _ _ fact40 Shared01.fact551 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1081 : LocallyCompactSpace (sp31) :=
  propLogic35 _ _ _ fact55 Shared01.fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1082 : PrespectralSpace (sp31) :=
  propLogic35 _ _ _ fact64 Shared01.fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic30 _ _ _ Shared01.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1084 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic26 _ _ _ fact68 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1085 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic30 _ _ _ Shared01.fact571 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1086 : ¬(Finite (sp31)) :=
  propLogic26 _ _ _ fact43 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1087 : ¬(Countable (sp31)) :=
  propLogic26 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1088 : ¬(FirstCountableTopology (sp31)) :=
  propLogic26 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1089 : ¬(SecondCountableTopology (sp31)) :=
  propLogic26 _ _ _ fact42 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1090 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1091 : BaireSpace (sp31) :=
  propLogic35 _ _ _ fact1090 Shared01.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1092 : T0Space (sp31) :=
  propLogic35 _ _ _ fact82 Shared01.fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1093 : TopologyByExample.TDSpace (sp63) :=
  propLogic41 _ _ _ fact32 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1094 : T1Space (sp63) :=
  propLogic41 _ _ _ fact31 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1095 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2243 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2243
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2244 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2245 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic62 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1097 : ¬(T2Space (sp63)) :=
  have _h2248 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2249 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1098 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1099 : TopologyByExample.DSpace (sp63) :=
  propLogic41 _ _ _ fact1098 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1100 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1101 : TopologyByExample.SoberSpace (sp63) :=
  propLogic41 _ _ _ fact1100 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1102 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic0 _ _ fact1101 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2262 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2263 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1104 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2266 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2267 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic87 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2270 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2271 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2274 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2275 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1107 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic41 _ _ _ fact56 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1108 : CompactSpace (sp63) :=
  propLogic41 _ _ _ fact40 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1109 : LocallyCompactSpace (sp63) :=
  propLogic41 _ _ _ fact55 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1110 : PrespectralSpace (sp63) :=
  propLogic41 _ _ _ fact64 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h2286 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2287 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic61 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h2290 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2291 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2294 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2295 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1114 : ¬(Finite (sp63)) :=
  have _h2298 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2299 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1115 : ¬(Countable (sp63)) :=
  have _h2302 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2303 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1116 : ¬(FirstCountableTopology (sp63)) :=
  have _h2306 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic12 _ _ fact78 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : ¬(SecondCountableTopology (sp63)) :=
  have _h2309 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic12 _ _ fact42 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1118 : BaireSpace (sp63) :=
  have _h2312 : Nonempty TopologyByExample.FortTwoToC.Space := condition1095
  have _h2313 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic64 _ _ _ _ _ _ _ fact1090 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1119 : T0Space (sp63) :=
  propLogic41 _ _ _ fact82 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1120 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact603 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1121 : ¬(T1Space (sp17)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1123 : ¬(T2Space (sp17)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1124 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact594 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1125 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact608 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1126 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact601 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ _ Shared01.fact575 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1128 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact599 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1129 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact578 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1130 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic30 _ _ _ Shared01.fact585 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1131 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic35 _ _ _ Shared02.fact185 Shared01.fact592 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1132 : CompactSpace (sp17) :=
  propLogic35 _ _ _ Shared02.fact176 Shared01.fact589 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1133 : LocallyCompactSpace (sp17) :=
  propLogic35 _ _ _ Shared02.fact198 Shared01.fact598 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1134 : PrespectralSpace (sp17) :=
  propLogic35 _ _ _ Shared02.fact180 Shared01.fact590 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1135 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic35 _ _ _ Shared03.fact501 Shared01.fact587 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1138 : ¬(Finite (sp17)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1139 : ¬(Countable (sp17)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1140 : ¬(FirstCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared01.fact596 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1141 : ¬(SecondCountableTopology (sp17)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1142 : BaireSpace (sp17) :=
  propLogic35 _ _ _ Shared02.fact170 Shared01.fact584 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1143 : T0Space (sp17) :=
  propLogic35 _ _ _ Shared03.fact555 Shared01.fact605 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1144 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact916 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1145 : ¬(T1Space (sp56)) :=
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1147 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1148 : TopologyByExample.DSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact188 Shared03.fact902 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1149 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact219 Shared03.fact882 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1150 : TopologyByExample.SoberSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact207 Shared03.fact881 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic37 _ _ _ Shared03.fact1170 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1152 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact1175 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact1172 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact1171 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1155 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact185 Shared03.fact895 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1156 : CompactSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact176 Shared03.fact889 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1157 : LocallyCompactSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact198 Shared03.fact880 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1158 : PrespectralSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact180 Shared03.fact879 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1159 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic50 _ _ _ Shared03.fact501 Shared03.fact1174 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1162 : ¬(Finite (sp56)) :=
  propLogic28 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1163 : ¬(Countable (sp56)) :=
  propLogic28 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1164 : ¬(FirstCountableTopology (sp56)) :=
  propLogic37 _ _ _ Shared03.fact1169 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1165 : ¬(SecondCountableTopology (sp56)) :=
  propLogic28 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1166 : BaireSpace (sp56) :=
  propLogic50 _ _ _ Shared02.fact170 Shared03.fact1173 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1167 : T0Space (sp56) :=
  propLogic50 _ _ _ Shared03.fact555 Shared03.fact901 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1168 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1169 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic31 _ _ fact413 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1171 : ¬(T1Space (sp6)) :=
  have _h2420 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2423 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1173 : ¬(T2Space (sp6)) :=
  have _h2426 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1174 : TopologyByExample.DSpace (sp6) :=
  propLogic36 _ _ fact417 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1175 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic36 _ _ fact418 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1176 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact419 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic27 _ _ fact420 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1178 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic39 _ _ _ fact421 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1179 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact422 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1180 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ fact423 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1181 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ fact424 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1182 : ¬(CompactSpace (sp6)) :=
  propLogic31 _ _ fact425 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1183 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ fact426 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1184 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact427 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1185 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact428 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact429 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2455 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1188 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1189 : Countable (sp6) :=
  propLogic36 _ _ fact432 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1190 : ¬(FirstCountableTopology (sp6)) :=
  propLogic31 _ _ fact433 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1191 : ¬(SecondCountableTopology (sp6)) :=
  propLogic31 _ _ fact434 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1192 : BaireSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1193 : T0Space (sp6) :=
  propLogic36 _ _ fact436 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1194 : TopologyByExample.TDSpace (sp35) :=
  propLogic36 _ _ fact437 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1195 : ¬(T1Space (sp35)) :=
  have _h2472 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2475 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1197 : ¬(T2Space (sp35)) :=
  have _h2478 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1198 : TopologyByExample.DSpace (sp35) :=
  propLogic36 _ _ fact441 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1199 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic36 _ _ fact442 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic31 _ _ fact443 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic27 _ _ fact444 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic39 _ _ _ fact445 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ fact446 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ fact447 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1205 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic31 _ _ fact448 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1206 : ¬(CompactSpace (sp35)) :=
  propLogic31 _ _ fact449 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1207 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic31 _ _ fact450 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1208 : ¬(PrespectralSpace (sp35)) :=
  propLogic31 _ _ fact451 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1209 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic31 _ _ fact452 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic31 _ _ fact453 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2507 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1212 : ¬(Finite (sp35)) :=
  propLogic31 _ _ fact455 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1213 : Countable (sp35) :=
  propLogic36 _ _ fact456 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1214 : ¬(FirstCountableTopology (sp35)) :=
  propLogic31 _ _ fact457 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1215 : ¬(SecondCountableTopology (sp35)) :=
  propLogic31 _ _ fact458 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1216 : BaireSpace (sp35) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1217 : T0Space (sp35) :=
  propLogic36 _ _ fact460 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1218 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1219 : ¬(T1Space (sp1)) :=
  propLogic13 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic14 _ _ fact480 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic13 _ _ fact1220 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1222 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2534 : Nonempty (sp27) := condition465
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp27)))
private theorem fact1224 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic12 _ _ fact1223 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1225 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1226 : TopologyByExample.DSpace (sp1) :=
  propLogic16 _ _ fact469 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic16 _ _ fact470 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1228 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic14 _ _ fact471 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact472 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact473 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic14 _ _ fact474 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1232 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic14 _ _ fact475 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic14 _ _ fact476 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1234 : CompactSpace (sp1) :=
  propLogic16 _ _ fact477 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1235 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact478 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1236 : ¬(PrespectralSpace (sp1)) :=
  propLogic14 _ _ fact479 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1237 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic14 _ _ fact481 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1238 : LocallyPathConnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp7)))
private theorem fact1239 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1240 : CountablyCompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp27)))
private theorem fact1241 : CountablyCompactSpace (sp1) :=
  propLogic16 _ _ fact1240 («conditional_rule.closed-extension-countably-compact» (X := (sp7)))
private theorem fact1242 : ¬(FirstCountableTopology (sp1)) :=
  propLogic14 _ _ fact485 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1243 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic43 _ _ _ fact1241 fact1242 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1244 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact1239 fact1243 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1245 : ¬(Finite (sp1)) :=
  propLogic14 _ _ fact483 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1246 : Countable (sp1) :=
  propLogic16 _ _ fact484 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1247 : ¬(SecondCountableTopology (sp1)) :=
  propLogic14 _ _ fact486 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1248 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1249 : T0Space (sp1) :=
  propLogic16 _ _ fact488 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1250 : TopologyByExample.TDSpace (sp10) :=
  propLogic16 _ _ fact489 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1251 : Countable (sp10) :=
  propLogic16 _ _ fact509 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1252 : TopologyByExample.UltraconnectedSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp57)))
private theorem fact1253 : TopologyByExample.UltraconnectedSpace (sp10) :=
  propLogic16 _ _ fact1252 («conditional_rule.closed-extension-ultraconnected» (X := (sp36)))
private theorem fact1254 : NormalSpace (sp10) :=
  propLogic1 _ _ fact1253 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp10)))
private theorem fact1255 : CountablyCompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp57)))
private theorem fact1256 : CountablyCompactSpace (sp10) :=
  propLogic16 _ _ fact1255 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1257 : ¬(FirstCountableTopology (sp10)) :=
  propLogic14 _ _ fact510 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1258 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic43 _ _ _ fact1256 fact1257 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1259 : ¬(T1Space (sp10)) :=
  propLogic59 _ _ _ _ fact1251 fact1254 fact1258 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp10)))
private theorem fact1260 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic14 _ _ fact505 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1261 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic13 _ _ fact1260 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1262 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2615 : Nonempty (sp57) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1264 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic12 _ _ fact1263 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1265 : ¬(T2Space (sp10)) :=
  propLogic24 _ _ _ fact1262 fact1264 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1266 : TopologyByExample.DSpace (sp10) :=
  propLogic16 _ _ fact494 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1267 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic16 _ _ fact495 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1268 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic14 _ _ fact496 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1269 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic12 _ _ fact497 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1270 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic97 _ _ _ fact498 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1271 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic14 _ _ fact499 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1272 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic14 _ _ fact500 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1273 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic14 _ _ fact501 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1274 : CompactSpace (sp10) :=
  propLogic16 _ _ fact502 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1275 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic14 _ _ fact503 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1276 : ¬(PrespectralSpace (sp10)) :=
  propLogic14 _ _ fact504 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1277 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic14 _ _ fact506 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1278 : LocallyPathConnectedSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1279 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact1278 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact1280 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic43 _ _ _ fact1279 fact1258 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1281 : ¬(Finite (sp10)) :=
  propLogic14 _ _ fact508 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1282 : ¬(SecondCountableTopology (sp10)) :=
  propLogic14 _ _ fact511 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1283 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1284 : T0Space (sp10) :=
  propLogic16 _ _ fact513 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1285 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic31 _ _ fact514 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1286 : ¬(T1Space (sp29)) :=
  have _h2660 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2663 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1288 : ¬(T2Space (sp29)) :=
  have _h2666 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1289 : TopologyByExample.DSpace (sp29) :=
  propLogic36 _ _ fact518 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1290 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic36 _ _ fact519 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic31 _ _ fact520 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic27 _ _ fact521 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic39 _ _ _ fact522 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact523 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact524 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ fact525 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1297 : ¬(CompactSpace (sp29)) :=
  propLogic31 _ _ fact526 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ fact527 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1299 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact528 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1300 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic36 _ _ fact529 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact530 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2695 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1303 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact532 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1304 : Countable (sp29) :=
  propLogic36 _ _ fact533 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1305 : ¬(FirstCountableTopology (sp29)) :=
  propLogic31 _ _ fact534 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1306 : ¬(SecondCountableTopology (sp29)) :=
  propLogic31 _ _ fact535 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1307 : BaireSpace (sp29) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1308 : T0Space (sp29) :=
  propLogic36 _ _ fact537 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1309 : TopologyByExample.TDSpace (sp59) :=
  propLogic16 _ _ Shared02.fact984 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1310 : TopologyByExample.PathPreconnectedSpace (sp59) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp69)))
private theorem fact1311 : PreconnectedSpace (sp59) :=
  propLogic1 _ _ fact1310 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp59)))
private theorem fact1312 : TopologyByExample.HasIsolatedPoint (sp59) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp69)))
private theorem fact1313 : ¬(Finite (sp59)) :=
  propLogic14 _ _ Shared02.fact975 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1314 : ¬(Subsingleton (sp59)) :=
  propLogic13 _ _ fact1313 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp59)))
private theorem fact1315 : ¬(T1Space (sp59)) :=
  propLogic59 _ _ _ _ fact1311 fact1312 fact1314 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp59)))
private theorem fact1316 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp59)) :=
  propLogic13 _ _ fact1315 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp59)))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic2 _ _ fact1316 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp59)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact989 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1319 : ¬(T2Space (sp59)) :=
  propLogic13 _ _ fact1318 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp59)))
private theorem fact1320 : TopologyByExample.DSpace (sp59) :=
  propLogic16 _ _ Shared02.fact966 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1321 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic16 _ _ Shared02.fact960 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1322 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic12 _ _ Shared02.fact933 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1323 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic97 _ _ _ Shared02.fact985 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1324 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact937 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1325 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact936 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1326 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact961 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1327 : ¬(CompactSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact944 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1328 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact935 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1329 : ¬(PrespectralSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact956 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1330 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic16 _ _ Shared01.fact234 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1331 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic14 _ _ Shared02.fact982 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1332 : ¬(SecondCountableTopology (sp59)) :=
  propLogic14 _ _ Shared02.fact987 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1333 : ¬(IndiscreteTopology (sp59)) :=
  propLogic2 _ _ fact1332 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp59)))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic43 _ _ _ fact1311 fact1333 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp59)))
private theorem fact1335 : Countable (sp59) :=
  propLogic16 _ _ Shared02.fact940 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1336 : ¬(FirstCountableTopology (sp59)) :=
  propLogic14 _ _ Shared02.fact979 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1337 : BaireSpace (sp59) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1338 : T0Space (sp59) :=
  propLogic16 _ _ Shared02.fact994 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1339 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic14 _ _ fact562 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1340 : ¬(T1Space (sp8)) :=
  propLogic13 _ _ fact1339 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp8)))
private theorem fact1341 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic13 _ _ fact1340 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp8)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic2 _ _ fact1341 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp8)))
private theorem fact1343 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1344 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2782 : Nonempty (sp54) := condition563
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1345 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic12 _ _ fact1344 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1346 : ¬(T2Space (sp8)) :=
  propLogic24 _ _ _ fact1343 fact1345 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1347 : TopologyByExample.DSpace (sp8) :=
  propLogic16 _ _ fact567 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1348 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic16 _ _ fact568 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1349 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ fact569 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic12 _ _ fact570 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1351 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact571 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1352 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ fact572 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ fact573 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1354 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic14 _ _ fact574 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1355 : CompactSpace (sp8) :=
  propLogic16 _ _ fact575 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1356 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ fact576 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1357 : ¬(PrespectralSpace (sp8)) :=
  propLogic14 _ _ fact577 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1358 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic16 _ _ fact578 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1359 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact579 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1360 : LocallyPathConnectedSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1361 : LocallyConnectedSpace (sp8) :=
  propLogic1 _ _ fact1360 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1362 : CountablyCompactSpace (sp33) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1363 : CountablyCompactSpace (sp8) :=
  propLogic16 _ _ fact1362 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1364 : ¬(FirstCountableTopology (sp8)) :=
  propLogic14 _ _ fact583 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1365 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic43 _ _ _ fact1363 fact1364 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1366 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic43 _ _ _ fact1361 fact1365 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1367 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact581 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1368 : Countable (sp8) :=
  propLogic16 _ _ fact582 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1369 : ¬(SecondCountableTopology (sp8)) :=
  propLogic14 _ _ fact584 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1370 : BaireSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1371 : T0Space (sp8) :=
  propLogic16 _ _ fact586 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1372 : TopologyByExample.TDSpace (sp38) :=
  propLogic16 _ _ Shared01.fact415 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1373 : Countable (sp38) :=
  propLogic16 _ _ Shared01.fact407 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1374 : TopologyByExample.UltraconnectedSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp69)))
private theorem fact1375 : TopologyByExample.UltraconnectedSpace (sp38) :=
  propLogic16 _ _ fact1374 («conditional_rule.closed-extension-ultraconnected» (X := (sp60)))
private theorem fact1376 : NormalSpace (sp38) :=
  propLogic1 _ _ fact1375 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp38)))
private theorem fact1377 : CountablyCompactSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp69)))
private theorem fact1378 : CountablyCompactSpace (sp38) :=
  propLogic16 _ _ fact1377 («conditional_rule.closed-extension-countably-compact» (X := (sp60)))
private theorem fact1379 : ¬(FirstCountableTopology (sp38)) :=
  propLogic14 _ _ Shared01.fact409 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1380 : ¬(PerfectlyNormalSpace (sp38)) :=
  propLogic43 _ _ _ fact1378 fact1379 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp38)))
private theorem fact1381 : ¬(T1Space (sp38)) :=
  propLogic59 _ _ _ _ fact1373 fact1376 fact1380 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp38)))
private theorem fact1382 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp38)) :=
  propLogic13 _ _ fact1381 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp38)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic2 _ _ fact1382 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp38)))
private theorem fact1384 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1385 : TopologyByExample.PathPreconnectedSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (sp69)))
private theorem fact1386 : ¬(Subsingleton (sp60)) :=
  propLogic13 _ _ fact148 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp60)))
private theorem fact1387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  propLogic46 _ _ _ fact1385 fact1386 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp60)))
private theorem fact1388 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic12 _ _ fact1387 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1389 : ¬(T2Space (sp38)) :=
  propLogic24 _ _ _ fact1384 fact1388 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1390 : TopologyByExample.DSpace (sp38) :=
  propLogic16 _ _ Shared01.fact408 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1391 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic16 _ _ Shared01.fact418 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1392 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic14 _ _ Shared01.fact414 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic12 _ _ fact124 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1394 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic97 _ _ _ fact126 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic14 _ _ fact128 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic14 _ _ fact130 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1397 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic14 _ _ Shared01.fact406 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1398 : CompactSpace (sp38) :=
  propLogic16 _ _ fact113 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1399 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic14 _ _ Shared01.fact410 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1400 : ¬(PrespectralSpace (sp38)) :=
  propLogic14 _ _ fact135 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1401 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic16 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic14 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1403 : LocallyPathConnectedSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp60)))
private theorem fact1404 : LocallyConnectedSpace (sp38) :=
  propLogic1 _ _ fact1403 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic43 _ _ _ fact1404 fact1380 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp38)))
private theorem fact1406 : ¬(Finite (sp38)) :=
  propLogic14 _ _ fact148 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1407 : ¬(SecondCountableTopology (sp38)) :=
  propLogic14 _ _ Shared01.fact413 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1408 : BaireSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1409 : T0Space (sp38) :=
  propLogic16 _ _ Shared01.fact416 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1410 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic29 _ _ _ Shared00.fact886 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : ¬(T1Space (sp28)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : ¬(T2Space (sp28)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : TopologyByExample.DSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact188 Shared00.fact869 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact219 Shared00.fact893 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : TopologyByExample.SoberSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact207 Shared00.fact885 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic29 _ _ _ Shared00.fact839 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic29 _ _ _ Shared00.fact882 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic29 _ _ _ Shared00.fact842 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic29 _ _ _ Shared00.fact852 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact185 Shared00.fact862 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1422 : CompactSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact176 Shared00.fact858 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : LocallyCompactSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact198 Shared00.fact878 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : ¬(PrespectralSpace (sp28)) :=
  propLogic29 _ _ _ Shared00.fact859 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic29 _ _ _ Shared00.fact854 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : ¬(Finite (sp28)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : ¬(Countable (sp28)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : FirstCountableTopology (sp28) :=
  propLogic34 _ _ _ Shared03.fact518 Shared00.fact875 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : ¬(SecondCountableTopology (sp28)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : BaireSpace (sp28) :=
  propLogic34 _ _ _ Shared02.fact170 Shared00.fact847 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : T0Space (sp28) :=
  propLogic34 _ _ _ Shared03.fact555 Shared00.fact888 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic31 _ _ fact635 («conditional_rule.closed-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1435 : Nonempty (sp47) := by
  have h2965 : Nonempty (sp67) := condition656
  let : Nonempty (sp67) := h2965
  have h2966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2966
  have h2964 : Nonempty (sp47) := inferInstance
  exact h2964
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1436 : Nonempty (sp5) := by
  have h2967 : Nonempty (sp47) := condition1435
  let : Nonempty (sp47) := h2967
  have h2963 : Nonempty (sp5) := inferInstance
  exact h2963
private theorem fact1437 : ¬(T1Space (sp0)) :=
  have _h2968 : Nonempty (sp5) := condition1436
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2971 : Nonempty (sp5) := condition1436
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact1439 : ¬(T2Space (sp0)) :=
  have _h2974 : Nonempty (sp5) := condition1436
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact1440 : TopologyByExample.DSpace (sp0) :=
  propLogic36 _ _ fact640 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ fact641 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ fact642 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic27 _ _ fact643 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic39 _ _ _ fact644 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ fact645 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ fact646 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic36 _ _ fact648 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1448 : CompactSpace (sp0) :=
  propLogic36 _ _ fact650 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1449 : LocallyCompactSpace (sp0) :=
  propLogic36 _ _ fact652 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1450 : PrespectralSpace (sp0) :=
  propLogic36 _ _ fact654 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1451 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ fact659 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ fact661 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h3003 : Nonempty (sp5) := condition1436
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1454 : ¬(Finite (sp0)) :=
  propLogic31 _ _ fact663 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1455 : ¬(Countable (sp0)) :=
  propLogic31 _ _ fact665 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1456 : FirstCountableTopology (sp0) :=
  propLogic36 _ _ fact667 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1457 : ¬(SecondCountableTopology (sp0)) :=
  propLogic31 _ _ fact669 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1458 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1459 : T0Space (sp0) :=
  propLogic36 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1460 : TopologyByExample.TDSpace (sp9) :=
  propLogic36 _ _ fact673 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1461 : Nonempty (sp34) := by
  have h3021 : Nonempty (sp67) := condition656
  let : Nonempty (sp67) := h3021
  have h3020 : Nonempty (sp34) := inferInstance
  exact h3020
private theorem fact1462 : ¬(T1Space (sp9)) :=
  have _h3022 : Nonempty (sp34) := condition1461
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3025 : Nonempty (sp34) := condition1461
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1464 : ¬(T2Space (sp9)) :=
  have _h3028 : Nonempty (sp34) := condition1461
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1465 : TopologyByExample.DSpace (sp9) :=
  propLogic36 _ _ fact677 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact678 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1467 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact679 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1468 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic27 _ _ fact680 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1469 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic39 _ _ _ fact681 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ fact682 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ fact683 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic36 _ _ fact684 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1473 : CompactSpace (sp9) :=
  propLogic36 _ _ fact685 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1474 : LocallyCompactSpace (sp9) :=
  propLogic36 _ _ fact686 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1475 : PrespectralSpace (sp9) :=
  propLogic36 _ _ fact687 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1476 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic31 _ _ fact688 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact689 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3057 : Nonempty (sp34) := condition1461
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1479 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact691 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1480 : ¬(Countable (sp9)) :=
  propLogic31 _ _ fact692 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1481 : FirstCountableTopology (sp9) :=
  propLogic36 _ _ fact693 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1482 : ¬(SecondCountableTopology (sp9)) :=
  propLogic31 _ _ fact694 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1483 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1484 : T0Space (sp9) :=
  propLogic36 _ _ fact696 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1485 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic30 _ _ _ Shared03.fact708 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1486 : ¬(T1Space (sp20)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1488 : ¬(T2Space (sp20)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1489 : TopologyByExample.DSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact188 Shared03.fact701 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1490 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact219 Shared03.fact710 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1491 : TopologyByExample.SoberSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact207 Shared03.fact707 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic30 _ _ _ Shared03.fact690 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1493 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic30 _ _ _ Shared03.fact706 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1494 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic30 _ _ _ Shared03.fact691 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1495 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic30 _ _ _ Shared03.fact696 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1496 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact185 Shared03.fact700 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1497 : CompactSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact176 Shared03.fact698 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1498 : LocallyCompactSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact198 Shared03.fact705 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1499 : PrespectralSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact180 Shared03.fact699 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1500 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic30 _ _ _ Shared03.fact697 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1501 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1502 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1503 : ¬(Finite (sp20)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1504 : ¬(Countable (sp20)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1505 : FirstCountableTopology (sp20) :=
  propLogic35 _ _ _ Shared03.fact518 Shared03.fact704 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1506 : ¬(SecondCountableTopology (sp20)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1507 : BaireSpace (sp20) :=
  propLogic35 _ _ _ Shared02.fact170 Shared03.fact695 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1508 : T0Space (sp20) :=
  propLogic35 _ _ _ Shared03.fact555 Shared03.fact709 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1509 : TopologyByExample.TDSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact211 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1510 : ¬(T1Space (sp47)) :=
  have _h3122 : Nonempty (sp67) := condition656
  have _h3123 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1511 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3126 : Nonempty (sp67) := condition656
  have _h3127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic62 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1512 : ¬(T2Space (sp47)) :=
  have _h3130 : Nonempty (sp67) := condition656
  have _h3131 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1513 : TopologyByExample.SoberSpace (sp47) :=
  propLogic41 _ _ _ Shared02.fact207 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1514 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic0 _ _ fact1513 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact1515 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h3138 : Nonempty (sp67) := condition656
  have _h3139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1516 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h3142 : Nonempty (sp67) := condition656
  have _h3143 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic87 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1517 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h3146 : Nonempty (sp67) := condition656
  have _h3147 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1518 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h3150 : Nonempty (sp67) := condition656
  have _h3151 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3154 : Nonempty (sp67) := condition656
  have _h3155 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1520 : ¬(Finite (sp47)) :=
  have _h3158 : Nonempty (sp67) := condition656
  have _h3159 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic29 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1521 : BaireSpace (sp47) :=
  have _h3162 : Nonempty (sp67) := condition656
  have _h3163 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition657
  propLogic64 _ _ _ _ _ _ _ Shared02.fact170 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1522 : ¬(T1Space (sp45)) :=
  have _h3167 : Nonempty (sp67) := condition656
  have _h3168 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1523 : ¬(T1Space (sp14)) :=
  propLogic30 _ _ _ fact1522 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h3173 : Nonempty (sp67) := condition656
  have _h3174 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic99 _ _ _ Shared02.fact197 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic30 _ _ _ fact1524 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1526 : ¬(T2Space (sp45)) :=
  have _h3179 : Nonempty (sp67) := condition656
  have _h3180 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1527 : ¬(T2Space (sp14)) :=
  propLogic30 _ _ _ fact1526 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1528 : TopologyByExample.DSpace (sp14) :=
  propLogic35 _ _ _ Shared01.fact1263 Shared01.fact670 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1529 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic35 _ _ _ Shared02.fact527 Shared01.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1530 : TopologyByExample.SoberSpace (sp14) :=
  propLogic35 _ _ _ Shared02.fact526 Shared01.fact689 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1531 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h3191 : Nonempty (sp67) := condition656
  have _h3192 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1532 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic30 _ _ _ fact1531 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1533 : ¬(Finite (sp45)) :=
  have _h3197 : Nonempty (sp67) := condition656
  have _h3198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition726
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1534 : ¬(Finite (sp14)) :=
  propLogic30 _ _ _ fact1533 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1535 : BaireSpace (sp14) :=
  propLogic35 _ _ _ Shared03.fact1295 Shared01.fact652 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1536 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic29 _ _ _ Shared03.fact1056 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1537 : ¬(T1Space (sp25)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1538 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1539 : ¬(T2Space (sp25)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1540 : TopologyByExample.DSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact188 Shared03.fact1044 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1541 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact219 Shared03.fact1061 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1542 : TopologyByExample.SoberSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact207 Shared03.fact1055 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1543 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic29 _ _ _ Shared03.fact1033 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1544 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic34 _ _ _ Shared03.fact532 Shared03.fact1051 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1545 : TopologyByExample.BSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact165 Shared03.fact1034 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1546 : TopologyByExample.CSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact173 Shared03.fact1037 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1547 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact1042 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1548 : CompactSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact1040 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1549 : LocallyCompactSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact1049 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1550 : PrespectralSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact1041 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1551 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic29 _ _ _ Shared03.fact1038 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1553 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1554 : ¬(Finite (sp25)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1555 : ¬(Countable (sp25)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1556 : FirstCountableTopology (sp25) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact1046 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1557 : ¬(SecondCountableTopology (sp25)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1558 : BaireSpace (sp25) :=
  propLogic34 _ _ _ Shared02.fact170 Shared03.fact1036 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1559 : T0Space (sp25) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact1057 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1560 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact542 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1561 : ¬(T1Space (sp12)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1563 : ¬(T2Space (sp12)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1564 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact537 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1565 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact544 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1566 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact541 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1567 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic30 _ _ _ Shared02.fact519 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1568 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact540 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1569 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact522 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1570 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact529 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1571 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic35 _ _ _ Shared02.fact185 Shared02.fact536 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1572 : CompactSpace (sp12) :=
  propLogic35 _ _ _ Shared02.fact176 Shared02.fact533 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1573 : LocallyCompactSpace (sp12) :=
  propLogic35 _ _ _ Shared02.fact198 Shared02.fact539 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1574 : PrespectralSpace (sp12) :=
  propLogic35 _ _ _ Shared02.fact180 Shared02.fact534 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1575 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic35 _ _ _ Shared03.fact501 Shared02.fact531 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1576 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1578 : ¬(Finite (sp12)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1579 : ¬(Countable (sp12)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1580 : FirstCountableTopology (sp12) :=
  propLogic35 _ _ _ Shared03.fact518 Shared02.fact538 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1581 : ¬(SecondCountableTopology (sp12)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1582 : BaireSpace (sp12) :=
  propLogic35 _ _ _ Shared02.fact170 Shared02.fact528 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1583 : T0Space (sp12) :=
  propLogic35 _ _ _ Shared03.fact555 Shared02.fact543 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1584 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact875 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1585 : Nonempty (sp39) := by
  have h3303 : Nonempty (sp67) := condition656
  let : Nonempty (sp67) := h3303
  have h3302 : Nonempty (sp39) := inferInstance
  exact h3302
private theorem fact1586 : ¬(T1Space (sp13)) :=
  have _h3304 : Nonempty (sp39) := condition1585
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1587 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3307 : Nonempty (sp39) := condition1585
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1588 : ¬(T2Space (sp13)) :=
  have _h3310 : Nonempty (sp39) := condition1585
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1589 : TopologyByExample.DSpace (sp13) :=
  propLogic36 _ _ fact879 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1590 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact880 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1591 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact881 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1592 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ fact882 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1593 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic39 _ _ _ fact883 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1594 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact884 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1595 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact885 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1596 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic36 _ _ fact886 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1597 : CompactSpace (sp13) :=
  propLogic36 _ _ fact887 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1598 : LocallyCompactSpace (sp13) :=
  propLogic36 _ _ fact888 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1599 : PrespectralSpace (sp13) :=
  propLogic36 _ _ fact889 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1600 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic36 _ _ fact890 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1601 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact891 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1602 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3339 : Nonempty (sp39) := condition1585
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1603 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact893 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1604 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact894 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1605 : FirstCountableTopology (sp13) :=
  propLogic36 _ _ fact895 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1606 : ¬(SecondCountableTopology (sp13)) :=
  propLogic31 _ _ fact896 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1607 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1608 : T0Space (sp13) :=
  propLogic36 _ _ fact898 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1609 : TopologyByExample.TDSpace (sp41) :=
  propLogic36 _ _ fact899 («conditional_rule.closed-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1610 : Nonempty (sp61) := by
  have h3357 : Nonempty (sp67) := condition656
  let : Nonempty (sp67) := h3357
  have h3356 : Nonempty (sp61) := inferInstance
  exact h3356
private theorem fact1611 : ¬(T1Space (sp41)) :=
  have _h3358 : Nonempty (sp61) := condition1610
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1612 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3361 : Nonempty (sp61) := condition1610
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1613 : ¬(T2Space (sp41)) :=
  have _h3364 : Nonempty (sp61) := condition1610
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1614 : TopologyByExample.DSpace (sp41) :=
  propLogic36 _ _ fact903 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1615 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic31 _ _ fact904 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1616 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic31 _ _ fact905 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1617 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic27 _ _ fact906 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1618 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic39 _ _ _ fact907 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1619 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic31 _ _ fact908 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1620 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic31 _ _ fact909 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1621 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic36 _ _ fact910 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1622 : CompactSpace (sp41) :=
  propLogic36 _ _ fact911 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1623 : LocallyCompactSpace (sp41) :=
  propLogic36 _ _ fact912 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1624 : PrespectralSpace (sp41) :=
  propLogic36 _ _ fact913 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1625 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic36 _ _ fact914 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic31 _ _ fact915 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3393 : Nonempty (sp61) := condition1610
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1628 : ¬(Finite (sp41)) :=
  propLogic31 _ _ fact917 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1629 : ¬(Countable (sp41)) :=
  propLogic31 _ _ fact918 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1630 : FirstCountableTopology (sp41) :=
  propLogic36 _ _ fact919 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1631 : ¬(SecondCountableTopology (sp41)) :=
  propLogic31 _ _ fact920 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1632 : BaireSpace (sp41) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1633 : T0Space (sp41) :=
  propLogic36 _ _ fact922 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1634 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic29 _ _ _ Shared02.fact1194 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1635 : ¬(T1Space (sp18)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1636 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1637 : ¬(T2Space (sp18)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1638 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact1300 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1639 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact1311 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1640 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact1307 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1641 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic29 _ _ _ Shared02.fact1172 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1642 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic34 _ _ _ Shared03.fact532 Shared03.fact1304 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1643 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic29 _ _ _ Shared02.fact1173 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1644 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic29 _ _ _ Shared02.fact1175 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1645 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic34 _ _ _ Shared02.fact185 Shared02.fact1183 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1646 : CompactSpace (sp18) :=
  propLogic34 _ _ _ Shared02.fact176 Shared02.fact1178 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1647 : LocallyCompactSpace (sp18) :=
  propLogic34 _ _ _ Shared02.fact198 Shared02.fact1190 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1648 : PrespectralSpace (sp18) :=
  propLogic34 _ _ _ Shared02.fact180 Shared02.fact1180 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1649 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic34 _ _ _ Shared03.fact501 Shared03.fact1298 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1650 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1651 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1652 : ¬(Finite (sp18)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1653 : ¬(Countable (sp18)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1654 : FirstCountableTopology (sp18) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact1302 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1655 : ¬(SecondCountableTopology (sp18)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1656 : BaireSpace (sp18) :=
  propLogic34 _ _ _ Shared02.fact170 Shared03.fact1296 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1657 : T0Space (sp18) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact1309 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1658 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact516 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1659 : ¬(T1Space (sp46)) :=
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic28 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1661 : ¬(T2Space (sp46)) :=
  propLogic28 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1662 : TopologyByExample.DSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact188 Shared01.fact1263 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1663 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact219 Shared02.fact527 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1664 : TopologyByExample.SoberSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact207 Shared02.fact526 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1665 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic37 _ _ _ Shared02.fact517 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1666 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic50 _ _ _ Shared03.fact532 Shared03.fact534 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1667 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1668 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact520 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1669 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact185 Shared02.fact535 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1670 : CompactSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact176 Shared02.fact532 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1671 : LocallyCompactSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact198 Shared02.fact525 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1672 : PrespectralSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact180 Shared02.fact524 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic50 _ _ _ Shared03.fact501 Shared03.fact504 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic28 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic28 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1676 : ¬(Finite (sp46)) :=
  propLogic28 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1677 : ¬(Countable (sp46)) :=
  propLogic28 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1678 : FirstCountableTopology (sp46) :=
  propLogic50 _ _ _ Shared03.fact518 Shared03.fact522 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1679 : ¬(SecondCountableTopology (sp46)) :=
  propLogic28 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1680 : BaireSpace (sp46) :=
  propLogic50 _ _ _ Shared02.fact170 Shared03.fact1295 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1681 : T0Space (sp46) :=
  propLogic50 _ _ _ Shared03.fact555 Shared03.fact556 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1682 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic30 _ _ _ Shared02.fact502 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1683 : ¬(T1Space (sp15)) :=
  propLogic26 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1684 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic26 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1685 : ¬(T2Space (sp15)) :=
  propLogic26 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1686 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic30 _ _ _ Shared02.fact486 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1687 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic30 _ _ _ Shared02.fact508 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1688 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic30 _ _ _ Shared02.fact501 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1689 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic30 _ _ _ Shared02.fact464 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1690 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic30 _ _ _ Shared02.fact497 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1691 : TopologyByExample.BSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact165 Shared02.fact467 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1692 : TopologyByExample.CSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact173 Shared02.fact471 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1693 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact185 Shared02.fact481 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1694 : CompactSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact176 Shared02.fact476 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1695 : LocallyCompactSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact198 Shared02.fact496 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1696 : PrespectralSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact180 Shared02.fact478 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1697 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic35 _ _ _ Shared03.fact501 Shared02.fact474 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1698 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic26 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1699 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic26 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1700 : ¬(Finite (sp15)) :=
  propLogic26 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1701 : ¬(Countable (sp15)) :=
  propLogic26 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1702 : FirstCountableTopology (sp15) :=
  propLogic35 _ _ _ Shared03.fact518 Shared02.fact491 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1703 : ¬(SecondCountableTopology (sp15)) :=
  propLogic26 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1704 : BaireSpace (sp15) :=
  propLogic35 _ _ _ Shared02.fact170 Shared02.fact469 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1705 : T0Space (sp15) :=
  propLogic35 _ _ _ Shared03.fact555 Shared02.fact503 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1706 : TopologyByExample.TDSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact211 Shared03.fact792 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1707 : ¬(T1Space (sp43)) :=
  propLogic29 _ _ _ Shared03.fact796 («conditional_rule.sum-t1» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1708 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact784 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1709 : ¬(T2Space (sp43)) :=
  propLogic29 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1710 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact774 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1711 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact783 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1712 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact790 («conditional_rule.sum-sober» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1713 : AlexandrovDiscrete (sp43) :=
  propLogic34 _ _ _ fact774 Shared03.fact748 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1714 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact776 («conditional_rule.sum-scott» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1715 : TopologyByExample.BSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact165 Shared03.fact750 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1716 : TopologyByExample.CSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact173 Shared03.fact756 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1717 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact769 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1718 : CompactSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact762 («conditional_rule.sum-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1719 : LocallyCompactSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact768 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1720 : PrespectralSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact765 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1721 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic34 _ _ _ Shared03.fact501 Shared01.fact190 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1722 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1723 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact806 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1724 : ¬(Finite (sp43)) :=
  propLogic29 _ _ _ Shared03.fact777 («conditional_rule.sum-finite» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1725 : ¬(Countable (sp43)) :=
  propLogic29 _ _ _ Shared03.fact772 («conditional_rule.sum-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1726 : FirstCountableTopology (sp43) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact779 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1727 : ¬(SecondCountableTopology (sp43)) :=
  propLogic29 _ _ _ Shared03.fact788 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1728 : BaireSpace (sp43) :=
  propLogic34 _ _ _ Shared02.fact170 Shared02.fact468 («conditional_rule.sum-baire» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1729 : T0Space (sp43) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact782 («conditional_rule.sum-t0» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1730 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(T1Space (sp51)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : ¬(T2Space (sp51)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : TopologyByExample.DSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact188 Shared03.fact692 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact219 Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : TopologyByExample.SoberSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact207 Shared03.fact693 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1737 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic29 _ _ _ Shared03.fact208 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1738 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic34 _ _ _ Shared03.fact532 Shared02.fact260 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1739 : TopologyByExample.BSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact165 Shared03.fact152 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1740 : TopologyByExample.CSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact173 Shared03.fact153 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1741 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact155 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1742 : CompactSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact145 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1743 : LocallyCompactSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact154 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1744 : PrespectralSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact687 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1745 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic34 _ _ _ Shared03.fact501 Shared03.fact221 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1746 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1747 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1748 : ¬(Finite (sp51)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1749 : ¬(Countable (sp51)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1750 : FirstCountableTopology (sp51) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact703 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1751 : ¬(SecondCountableTopology (sp51)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1752 : BaireSpace (sp51) :=
  propLogic34 _ _ _ Shared02.fact170 Shared02.fact249 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1753 : T0Space (sp51) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact199 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1754 : TopologyByExample.TDSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact211 Shared03.fact473 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1755 : ¬(T1Space (sp48)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1756 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1757 : ¬(T2Space (sp48)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1758 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact464 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1759 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact471 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1760 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact472 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1761 : AlexandrovDiscrete (sp48) :=
  propLogic34 _ _ _ fact774 Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1762 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic34 _ _ _ Shared03.fact532 Shared03.fact468 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1763 : TopologyByExample.BSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact165 Shared03.fact454 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1764 : TopologyByExample.CSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact173 Shared03.fact456 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1765 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact185 Shared03.fact462 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1766 : CompactSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact176 Shared03.fact459 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1767 : LocallyCompactSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact198 Shared03.fact461 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1768 : PrespectralSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact180 Shared03.fact460 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1769 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic34 _ _ _ Shared03.fact501 Shared03.fact458 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1770 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1771 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1772 : ¬(Finite (sp48)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1773 : ¬(Countable (sp48)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1774 : FirstCountableTopology (sp48) :=
  propLogic34 _ _ _ Shared03.fact518 Shared03.fact466 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1775 : ¬(SecondCountableTopology (sp48)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1776 : BaireSpace (sp48) :=
  propLogic34 _ _ _ Shared02.fact170 Shared03.fact455 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1777 : T0Space (sp48) :=
  propLogic34 _ _ _ Shared03.fact555 Shared03.fact470 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1778 : TopologyByExample.DSpace Bool :=
  propLogic1 _ _ Shared03.fact938 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1779 : TopologyByExample.CoherentSpace Bool :=
  propLogic1 _ _ Shared02.fact178 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1780 : Countable Bool :=
  propLogic1 _ _ Shared03.fact530 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
-- 00001100000010000000000: open-extension(sum(free-ultrafilter-topology, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) := ⟨fact0, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4144 : Nat).testBit i.val) :=
  Core.mk_realises 4144 (dec_false fact0) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_true fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact27, realises19⟩
-- 10000000000111100000000: sum(fort-two-to-c, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact46, fact48, fact51, fact52, fact57, fact58, fact59, fact65, fact66, fact69, fact70, fact71, fact77, fact79, fact80, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30721 : Nat).testBit i.val) :=
  Core.mk_realises 30721 (dec_true fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact46) (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact65) (dec_false fact66) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30721 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact83, realises52⟩
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact107, realises64⟩
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact108, fact109, fact112, fact120, fact121, fact122, fact123, fact125, fact127, fact129, fact131, fact132, fact133, fact134, fact136, fact138, fact140, fact147, fact149, fact150, fact151, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact108) (dec_false fact109) (dec_false fact112) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_true fact138) (dec_false fact140) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact154, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact178, realises67⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact202, realises70⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact203, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact227, realises81⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact228, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact228) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact254, realises82⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨fact257, fact258, fact259, fact261, fact263, fact265, fact267, fact274, fact276, fact280, fact281, fact283, fact285, fact286, fact288, fact290, fact292, fact294, fact296, fact298, fact302, fact304, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true fact257) (dec_true fact258) (dec_false fact259) (dec_false fact261) (dec_true fact263) (dec_true fact265) (dec_true fact267) (dec_false fact274) (dec_false fact276) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_true fact285) (dec_false fact286) (dec_false fact288) (dec_true fact290) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_false fact302) (dec_false fact304) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, fact308, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨fact256, fact255, fact299, fact260, fact262, fact264, fact266, fact273, fact275, fact279, fact278, fact282, fact284, fact277, fact287, fact289, fact291, fact293, fact295, fact297, fact301, fact303, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true fact256) (dec_true fact255) (dec_true fact299) (dec_false fact260) (dec_true fact262) (dec_true fact264) (dec_true fact266) (dec_false fact273) (dec_false fact275) (dec_false fact279) (dec_false fact278) (dec_false fact282) (dec_true fact284) (dec_false fact277) (dec_false fact287) (dec_true fact289) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact301) (dec_false fact303) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, fact307, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact332, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact356, realises116⟩
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact380, realises117⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact383, fact382, fact384, fact381, fact385, fact386, fact387, fact390, fact391, fact393, fact392, fact398, fact399, fact397, fact400, fact401, fact402, fact403, fact404, fact407, fact410, fact411, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact383) (dec_true fact382) (dec_true fact384) (dec_true fact381) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_false fact390) (dec_false fact391) (dec_false fact393) (dec_false fact392) (dec_false fact398) (dec_false fact399) (dec_false fact397) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact407) (dec_false fact410) (dec_false fact411) (dec_false fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact412, realises130⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact436, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact460, realises137⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact461, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact461) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact488, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact489, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact489) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact513, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact537, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact561, realises172⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared02.fact984, Shared02.fact930, Shared02.fact959, Shared01.fact253, Shared02.fact966, Shared02.fact960, Shared02.fact989, Shared02.fact933, Shared02.fact985, Shared02.fact937, Shared02.fact936, Shared02.fact961, Shared02.fact944, Shared02.fact935, Shared02.fact956, Shared01.fact234, Shared02.fact982, Shared01.fact255, Shared02.fact975, Shared02.fact940, Shared02.fact979, Shared02.fact987, Shared02.fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared02.fact984) (dec_true Shared02.fact930) (dec_true Shared02.fact959) (dec_false Shared01.fact253) (dec_true Shared02.fact966) (dec_true Shared02.fact960) (dec_false Shared02.fact989) (dec_false Shared02.fact933) (dec_false Shared02.fact985) (dec_false Shared02.fact937) (dec_false Shared02.fact936) (dec_false Shared02.fact961) (dec_false Shared02.fact944) (dec_false Shared02.fact935) (dec_false Shared02.fact956) (dec_true Shared01.fact234) (dec_false Shared02.fact982) (dec_false Shared01.fact255) (dec_false Shared02.fact975) (dec_true Shared02.fact940) (dec_false Shared02.fact979) (dec_false Shared02.fact987) (dec_false Shared02.fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared02.fact994, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact562, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact562) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact586, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared01.fact415, Shared01.fact417, fact111, fact119, Shared01.fact408, Shared01.fact418, Shared01.fact414, fact124, fact126, fact128, fact130, Shared01.fact406, fact113, Shared01.fact410, fact135, fact137, fact139, fact146, fact148, Shared01.fact407, Shared01.fact409, Shared01.fact413, Shared01.fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared01.fact415) (dec_false Shared01.fact417) (dec_false fact111) (dec_false fact119) (dec_true Shared01.fact408) (dec_true Shared01.fact418) (dec_false Shared01.fact414) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false Shared01.fact406) (dec_true fact113) (dec_false Shared01.fact410) (dec_false fact135) (dec_true fact137) (dec_false fact139) (dec_false fact146) (dec_false fact148) (dec_true Shared01.fact407) (dec_false Shared01.fact409) (dec_false Shared01.fact413) (dec_false Shared01.fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared01.fact416, realises188⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_true fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact610, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_true fact623) (dec_true fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact634, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact635, fact636, fact637, fact638, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact648, fact650, fact652, fact654, fact659, fact661, fact662, fact663, fact665, fact667, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact648) (dec_true fact650) (dec_true fact652) (dec_true fact654) (dec_false fact659) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact665) (dec_true fact667) (dec_false fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact672, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact696, realises256⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact706, fact708, fact710, fact712, fact715, fact717, fact720, fact723, fact725, fact729, fact730, fact731, fact734, fact736, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact706) (dec_true fact708) (dec_false fact710) (dec_false fact712) (dec_true fact715) (dec_true fact717) (dec_true fact720) (dec_true fact723) (dec_false fact725) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact734) (dec_true fact736) (dec_false fact738) (dec_false fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact741, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact765, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact776, fact777, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact776) (dec_true fact777) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact793, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact794, fact795, fact796, fact797, Shared03.fact511, Shared03.fact561, Shared03.fact549, fact798, Shared03.fact536, fact799, fact800, fact801, fact802, fact803, fact804, Shared03.fact506, fact805, fact806, fact807, fact808, Shared03.fact524, Shared03.fact543, fact809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false Shared03.fact511) (dec_false Shared03.fact561) (dec_false Shared03.fact549) (dec_false fact798) (dec_true Shared03.fact536) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_true Shared03.fact506) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true Shared03.fact524) (dec_false Shared03.fact543) (dec_false fact809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared03.fact558, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_true fact820) (dec_true fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact833, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact834, fact836, fact837, fact838, Shared03.fact512, Shared03.fact562, Shared03.fact550, fact839, Shared03.fact537, fact840, fact841, fact842, Shared03.fact508, fact843, fact844, Shared03.fact507, fact845, fact846, fact847, fact848, Shared03.fact525, Shared03.fact544, fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact834) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false Shared03.fact512) (dec_false Shared03.fact562) (dec_false Shared03.fact550) (dec_false fact839) (dec_true Shared03.fact537) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_true Shared03.fact508) (dec_true fact843) (dec_false fact844) (dec_true Shared03.fact507) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true Shared03.fact525) (dec_false Shared03.fact544) (dec_false fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared03.fact559, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact850, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact850) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_true fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_false fact873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact874, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_true fact887) (dec_true fact888) (dec_true fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_false fact897)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact898, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact922, realises308⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_true fact935) (dec_true fact936) (dec_true fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact946, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_true fact956) (dec_true fact957) (dec_true fact958) (dec_true fact959) (dec_true fact960) (dec_true fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact970, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979) (dec_true fact980) (dec_true fact981) (dec_true fact982) (dec_true fact983) (dec_true fact984) (dec_true fact985) (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact994, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_true fact1003) (dec_true fact1004) (dec_true fact1005) (dec_true fact1006) (dec_true fact1007) (dec_true fact1008) (dec_true fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1018, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1019, fact1021, fact1022, fact1023, fact1024, fact1026, fact1025, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact1019) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_true fact1026) (dec_true fact1025) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1043, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared03.fact328, Shared03.fact303, Shared03.fact307, Shared03.fact302, Shared03.fact324, Shared03.fact331, Shared03.fact321, Shared03.fact306, Shared03.fact329, Shared03.fact309, Shared03.fact318, Shared03.fact322, Shared03.fact320, Shared03.fact317, Shared03.fact308, Shared03.fact319, Shared03.fact327, Shared03.fact304, Shared03.fact325, Shared03.fact323, Shared03.fact326, Shared03.fact313, Shared03.fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared03.fact328) (dec_true Shared03.fact303) (dec_true Shared03.fact307) (dec_true Shared03.fact302) (dec_true Shared03.fact324) (dec_true Shared03.fact331) (dec_true Shared03.fact321) (dec_false Shared03.fact306) (dec_false Shared03.fact329) (dec_false Shared03.fact309) (dec_false Shared03.fact318) (dec_false Shared03.fact322) (dec_false Shared03.fact320) (dec_false Shared03.fact317) (dec_false Shared03.fact308) (dec_true Shared03.fact319) (dec_false Shared03.fact327) (dec_false Shared03.fact304) (dec_false Shared03.fact325) (dec_false Shared03.fact323) (dec_true Shared03.fact326) (dec_true Shared03.fact313) (dec_false Shared03.fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared03.fact330, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_false fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact1067, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1092, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1093, fact1094, fact1096, fact1097, fact1099, fact1102, fact1101, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact1093) (dec_true fact1094) (dec_false fact1096) (dec_false fact1097) (dec_true fact1099) (dec_true fact1102) (dec_true fact1101) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1119, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1133) (dec_true fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1143, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_true fact1157) (dec_true fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1167, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact32, fact31, fact67, fact30, fact1098, fact1168, fact1100, fact45, fact47, fact50, fact49, fact56, fact40, fact55, fact64, fact1169, fact68, fact63, fact43, fact76, fact78, fact42, fact1090⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact32) (dec_true fact31) (dec_true fact67) (dec_true fact30) (dec_true fact1098) (dec_true fact1168) (dec_true fact1100) (dec_false fact45) (dec_false fact47) (dec_false fact50) (dec_false fact49) (dec_true fact56) (dec_true fact40) (dec_true fact55) (dec_true fact64) (dec_true fact1169) (dec_false fact68) (dec_true fact63) (dec_false fact43) (dec_false fact76) (dec_false fact78) (dec_false fact42) (dec_true fact1090)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact82, realises672⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1193, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1217, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1218, fact1219, fact1221, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1220, fact1237, fact1244, fact1245, fact1246, fact1242, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1218) (dec_false fact1219) (dec_false fact1221) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1220) (dec_false fact1237) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1242) (dec_false fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1249, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1250, fact1259, fact1261, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1260, fact1277, fact1280, fact1281, fact1251, fact1257, fact1282, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1250) (dec_false fact1259) (dec_false fact1261) (dec_false fact1265) (dec_true fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1260) (dec_false fact1277) (dec_false fact1280) (dec_false fact1281) (dec_true fact1251) (dec_false fact1257) (dec_false fact1282) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1284, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1308, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1309, fact1315, fact1317, fact1319, fact1320, fact1321, fact1318, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1334, fact1313, fact1335, fact1336, fact1332, fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1309) (dec_false fact1315) (dec_false fact1317) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_false fact1318) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1334) (dec_false fact1313) (dec_true fact1335) (dec_false fact1336) (dec_false fact1332) (dec_true fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1338, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1339, fact1340, fact1342, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1366, fact1367, fact1368, fact1364, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1339) (dec_false fact1340) (dec_false fact1342) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1364) (dec_false fact1369) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1371, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1372, fact1381, fact1383, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1405, fact1406, fact1373, fact1379, fact1407, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1372) (dec_false fact1381) (dec_false fact1383) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1405) (dec_false fact1406) (dec_true fact1373) (dec_false fact1379) (dec_false fact1407) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1409, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_true fact1432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1433, realises772⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1434, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1434) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1459, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1460, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1460) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1484, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1508, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1509, fact1510, fact1511, fact1512, fact639, fact1514, fact1513, fact1515, fact1516, fact1517, fact1518, fact647, fact649, fact651, fact653, fact658, fact660, fact1519, fact1520, fact664, fact666, fact668, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact639) (dec_true fact1514) (dec_true fact1513) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact647) (dec_true fact649) (dec_true fact651) (dec_true fact653) (dec_false fact658) (dec_false fact660) (dec_false fact1519) (dec_false fact1520) (dec_false fact664) (dec_true fact666) (dec_false fact668) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact671, realises800⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact697, fact1523, fact1525, fact1527, fact1528, fact1529, fact1530, fact705, fact707, fact709, fact711, fact714, fact716, fact719, fact722, fact724, fact728, fact1532, fact1534, fact733, fact735, fact737, fact1535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact697) (dec_false fact1523) (dec_false fact1525) (dec_false fact1527) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530) (dec_false fact705) (dec_true fact707) (dec_false fact709) (dec_false fact711) (dec_true fact714) (dec_true fact716) (dec_true fact719) (dec_true fact722) (dec_false fact724) (dec_false fact728) (dec_false fact1532) (dec_false fact1534) (dec_false fact733) (dec_true fact735) (dec_false fact737) (dec_true fact1535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact740, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_true fact1558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1559, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact766, fact1522, fact1524, fact1526, Shared01.fact670, Shared01.fact696, Shared01.fact689, fact775, Shared01.fact678, fact778, Shared01.fact661, fact713, Shared01.fact668, fact718, fact721, Shared01.fact663, fact727, fact1531, fact1533, fact732, Shared01.fact677, Shared01.fact682, Shared01.fact652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact766) (dec_false fact1522) (dec_false fact1524) (dec_false fact1526) (dec_true Shared01.fact670) (dec_true Shared01.fact696) (dec_true Shared01.fact689) (dec_true fact775) (dec_true Shared01.fact678) (dec_true fact778) (dec_true Shared01.fact661) (dec_true fact713) (dec_true Shared01.fact668) (dec_true fact718) (dec_true fact721) (dec_false Shared01.fact663) (dec_false fact727) (dec_false fact1531) (dec_false fact1533) (dec_false fact732) (dec_true Shared01.fact677) (dec_false Shared01.fact682) (dec_true Shared01.fact652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact695, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_true fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1583, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1584, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1584) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_true fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1608, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1609, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1609) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_true fact1632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1633, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_true fact1656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1657, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_true fact1663) (dec_true fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_true fact1680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1681, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_false fact1703) (dec_true fact1704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1705, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1720) (dec_true fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_false fact1727) (dec_true fact1728)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1729, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740) (dec_true fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_false fact1751) (dec_true fact1752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1753, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761) (dec_true fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765) (dec_true fact1766) (dec_true fact1767) (dec_true fact1768) (dec_true fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_true fact1774) (dec_false fact1775) (dec_true fact1776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1777, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact211, Shared02.fact213, Shared02.fact197, Shared02.fact215, Shared02.fact188, Shared02.fact219, Shared02.fact207, fact774, Shared03.fact532, Shared02.fact165, Shared02.fact173, Shared02.fact185, Shared02.fact176, Shared02.fact198, Shared02.fact180, Shared03.fact501, Shared02.fact189, Shared02.fact226, Shared02.fact190, Shared02.fact187, Shared03.fact518, Shared03.fact542, Shared02.fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared02.fact211) (dec_false Shared02.fact213) (dec_false Shared02.fact197) (dec_false Shared02.fact215) (dec_true Shared02.fact188) (dec_true Shared02.fact219) (dec_true Shared02.fact207) (dec_true fact774) (dec_true Shared03.fact532) (dec_true Shared02.fact165) (dec_true Shared02.fact173) (dec_true Shared02.fact185) (dec_true Shared02.fact176) (dec_true Shared02.fact198) (dec_true Shared02.fact180) (dec_true Shared03.fact501) (dec_false Shared02.fact189) (dec_false Shared02.fact226) (dec_false Shared02.fact190) (dec_false Shared02.fact187) (dec_true Shared03.fact518) (dec_false Shared03.fact542) (dec_true Shared02.fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared03.fact555, realises876⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact210, Shared03.fact938, Shared02.fact217, Shared03.fact937, fact1778, Shared02.fact218, Shared02.fact206, Shared02.fact163, Shared03.fact531, Shared02.fact164, Shared02.fact172, Shared02.fact184, Shared03.fact949, Shared02.fact183, Shared02.fact179, fact1779, Shared02.fact178, Shared03.fact970, Shared03.fact530, fact1780, Shared03.fact517, Shared03.fact516, Shared02.fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact210) (dec_true Shared03.fact938) (dec_true Shared02.fact217) (dec_true Shared03.fact937) (dec_true fact1778) (dec_true Shared02.fact218) (dec_true Shared02.fact206) (dec_true Shared02.fact163) (dec_true Shared03.fact531) (dec_true Shared02.fact164) (dec_true Shared02.fact172) (dec_true Shared02.fact184) (dec_true Shared03.fact949) (dec_true Shared02.fact183) (dec_true Shared02.fact179) (dec_true fact1779) (dec_true Shared02.fact178) (dec_true Shared03.fact970) (dec_true Shared03.fact530) (dec_true fact1780) (dec_true Shared03.fact517) (dec_true Shared03.fact516) (dec_true Shared02.fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact554, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
