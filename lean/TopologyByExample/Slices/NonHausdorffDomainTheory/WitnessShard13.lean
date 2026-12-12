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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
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
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp1 := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp2 := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp3 := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp5 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp6 := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp7 := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp8 := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp10 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp13 := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp15 := ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp26 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp27 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp28 := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp29 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp32 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp34 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp38 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp39 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp43 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp44 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp46 := (TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp47 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp48 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp49 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp50 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp51 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp52 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp54 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp56 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp57 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp59 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp60 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp64 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp65 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp66 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp67 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp68 := TopologyByExample.SmythPowerdomain ℚ
private noncomputable abbrev sp69 := (TopologyByExample.Telophase) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic52 _ _ _ Shared02.fact920 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp61)))
private theorem fact1 : ¬(T1Space (sp52)) :=
  propLogic52 _ _ _ Shared02.fact922 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp61)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic52 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp61)))
private theorem fact3 : ¬(T2Space (sp52)) :=
  propLogic52 _ _ _ Shared02.fact924 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp61)))
private theorem fact4 : TopologyByExample.DSpace (sp52) :=
  propLogic55 _ _ _ Shared03.fact823 Shared02.fact914 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp61)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic55 _ _ _ Shared03.fact859 Shared02.fact925 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp61)))
private theorem fact6 : TopologyByExample.SoberSpace (sp52) :=
  propLogic55 _ _ _ Shared03.fact827 Shared02.fact919 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty TopologyByExample.Telophase := by
  have h17 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.SpecRealSpace := by
  have h19 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h19
private theorem fact9 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared03.fact524 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic52 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp61)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic73 _ _ _ _ _ Shared03.fact646 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic52 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp61)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared03.fact528 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic52 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp61)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared03.fact527 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic52 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp61)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic53 _ _ _ Shared03.fact853 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp61)))
private theorem fact18 : ¬(CompactSpace (sp52)) :=
  propLogic53 _ _ _ Shared03.fact845 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp61)))
private theorem fact19 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic53 _ _ _ Shared03.fact816 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp61)))
private theorem fact20 : ¬(PrespectralSpace (sp61)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic34 _ _ _ Shared02.fact860 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp52)) :=
  propLogic52 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp61)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic52 _ _ _ Shared02.fact911 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp61)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic34 _ _ _ Shared02.fact893 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic52 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp61)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared02.fact940 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic52 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp61)))
private theorem fact27 : ¬(Finite (sp61)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared02.fact915 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp52)) :=
  propLogic52 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp61)))
private theorem fact29 : ¬(Countable (sp52)) :=
  propLogic52 _ _ _ Shared02.fact912 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp61)))
private theorem fact30 : ¬(FirstCountableTopology (sp61)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact523 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp52)) :=
  propLogic52 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp61)))
private theorem fact32 : ¬(SecondCountableTopology (sp61)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact648 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp52)) :=
  propLogic52 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp61)))
private theorem fact34 : ¬(BaireSpace (sp52)) :=
  propLogic53 _ _ _ Shared03.fact817 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp61)))
private theorem fact35 : T0Space (sp52) :=
  propLogic55 _ _ _ Shared03.fact831 Shared02.fact921 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp61)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact920 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact37 : ¬(T1Space (sp37)) :=
  propLogic29 _ _ _ Shared02.fact922 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact39 : ¬(T2Space (sp37)) :=
  propLogic29 _ _ _ Shared02.fact924 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic34 _ _ _ Shared03.fact339 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic34 _ _ _ Shared03.fact376 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic34 _ _ _ Shared03.fact377 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic29 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic29 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic29 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic29 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic10 _ _ _ Shared02.fact877 Shared03.fact542 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact846 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact49 : ¬(CompactSpace (sp37)) :=
  propLogic34 _ _ _ Shared01.fact1233 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact50 : LocallyCompactSpace (sp61) :=
  propLogic10 _ _ _ Shared02.fact876 Shared03.fact532 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact845 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact52 : ¬(PrespectralSpace (sp37)) :=
  propLogic29 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact911 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic29 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact56 : ¬(Finite (sp37)) :=
  propLogic29 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact57 : ¬(Countable (sp37)) :=
  propLogic29 _ _ _ Shared02.fact912 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact58 : ¬(FirstCountableTopology (sp37)) :=
  propLogic29 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact59 : ¬(SecondCountableTopology (sp37)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact60 : ¬(BaireSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact840 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact61 : T0Space (sp37) :=
  propLogic32 _ _ _ Shared03.fact375 Shared02.fact921 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact651 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact63 : ¬(T1Space (sp38)) :=
  propLogic52 _ _ _ Shared03.fact653 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact644 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact65 : ¬(T2Space (sp38)) :=
  propLogic52 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact640 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact656 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact650 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic52 _ _ _ Shared03.fact628 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact647 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact632 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic55 _ _ _ Shared02.fact877 Shared03.fact637 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact74 : CompactSpace (sp38) :=
  propLogic55 _ _ _ Shared02.fact873 Shared03.fact635 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact75 : LocallyCompactSpace (sp38) :=
  propLogic55 _ _ _ Shared02.fact876 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact76 : ¬(PrespectralSpace (sp38)) :=
  propLogic53 _ _ _ Shared02.fact860 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic53 _ _ _ Shared02.fact871 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic53 _ _ _ Shared02.fact893 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact659 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact80 : ¬(Finite (sp38)) :=
  propLogic52 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact81 : ¬(Countable (sp38)) :=
  propLogic52 _ _ _ Shared03.fact639 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact82 : ¬(FirstCountableTopology (sp38)) :=
  propLogic52 _ _ _ Shared03.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact83 : ¬(SecondCountableTopology (sp38)) :=
  propLogic52 _ _ _ Shared03.fact649 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact84 : ¬(BaireSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact631 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact85 : T0Space (sp38) :=
  propLogic55 _ _ _ Shared02.fact900 Shared03.fact652 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact756 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact87 : ¬(T1Space (sp45)) :=
  propLogic52 _ _ _ Shared02.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact747 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact89 : ¬(T2Space (sp45)) :=
  propLogic52 _ _ _ Shared02.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact90 : TopologyByExample.DSpace (sp45) :=
  propLogic55 _ _ _ Shared02.fact913 Shared02.fact739 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact763 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact754 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic52 _ _ _ Shared02.fact704 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact751 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact717 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic55 _ _ _ Shared02.fact877 Shared02.fact732 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact98 : CompactSpace (sp45) :=
  propLogic55 _ _ _ Shared02.fact873 Shared02.fact724 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact99 : LocallyCompactSpace (sp45) :=
  propLogic55 _ _ _ Shared02.fact876 Shared02.fact748 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact100 : ¬(PrespectralSpace (sp45)) :=
  propLogic53 _ _ _ Shared02.fact860 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic53 _ _ _ Shared02.fact871 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic53 _ _ _ Shared02.fact893 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact104 : ¬(Finite (sp45)) :=
  propLogic52 _ _ _ Shared02.fact743 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact105 : ¬(Countable (sp45)) :=
  propLogic52 _ _ _ Shared02.fact734 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact106 : ¬(FirstCountableTopology (sp45)) :=
  propLogic52 _ _ _ Shared02.fact745 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact107 : ¬(SecondCountableTopology (sp45)) :=
  propLogic52 _ _ _ Shared02.fact753 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact108 : ¬(BaireSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact716 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact109 : T0Space (sp45) :=
  propLogic55 _ _ _ Shared02.fact900 Shared02.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp64)))
private theorem fact110 : TopologyByExample.TDSpace (sp50) :=
  propLogic10 _ _ _ Shared02.fact868 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact110 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty (sp50) := by
  have h243 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h243
  have h245 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h245
  have h242 : Nonempty (sp50) := inferInstance
  exact h242
private theorem fact114 : ¬(T1Space (sp31)) :=
  have _h246 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h249 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact116 : ¬(T2Space (sp31)) :=
  have _h252 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact117 : TopologyByExample.DSpace (sp50) :=
  propLogic10 _ _ _ Shared02.fact913 Shared03.fact762 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ fact117 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact119 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition7
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic73 _ _ _ _ _ Shared03.fact474 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic31 _ _ fact119 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have _h266 : Nonempty TopologyByExample.Telophase := condition7
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact482 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ fact121 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact123 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h272 : Nonempty TopologyByExample.Telophase := condition7
  have _h273 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact450 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic31 _ _ fact123 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact125 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition7
  have _h279 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic73 _ _ _ _ _ Shared03.fact478 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic31 _ _ fact125 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact127 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition7
  have _h285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact454 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic31 _ _ fact127 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact129 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition7
  have _h291 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact453 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic31 _ _ fact129 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact131 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic10 _ _ _ Shared02.fact877 Shared03.fact466 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic6 _ _ fact131 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact133 : CompactSpace (sp31) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact134 : LocallyCompactSpace (sp50) :=
  propLogic10 _ _ _ Shared02.fact876 Shared03.fact465 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : LocallyCompactSpace (sp31) :=
  propLogic6 _ _ fact134 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact136 : ¬(PrespectralSpace (sp50)) :=
  have _h306 : Nonempty TopologyByExample.Telophase := condition7
  have _h307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic34 _ _ _ Shared02.fact860 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(PrespectralSpace (sp31)) :=
  propLogic31 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h312 : Nonempty TopologyByExample.Telophase := condition7
  have _h313 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic38 _ _ _ _ _ Shared02.fact871 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic31 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition7
  have _h319 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic34 _ _ _ Shared02.fact893 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ fact140 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h323 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact143 : ¬(Finite (sp50)) :=
  have _h327 : Nonempty TopologyByExample.Telophase := condition7
  have _h328 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact471 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(Finite (sp31)) :=
  propLogic31 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact145 : ¬(Countable (sp50)) :=
  have _h333 : Nonempty TopologyByExample.Telophase := condition7
  have _h334 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic34 _ _ _ Shared02.fact882 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Countable (sp31)) :=
  propLogic31 _ _ fact145 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact147 : ¬(FirstCountableTopology (sp50)) :=
  have _h339 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact449 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp31)) :=
  propLogic31 _ _ fact147 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact149 : ¬(SecondCountableTopology (sp50)) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact480 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(SecondCountableTopology (sp31)) :=
  propLogic31 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact151 : ¬(BaireSpace (sp50)) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition7
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic71 _ _ _ _ _ _ _ Shared03.fact456 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(BaireSpace (sp31)) :=
  propLogic31 _ _ fact151 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact153 : T0Space (sp50) :=
  propLogic10 _ _ _ Shared02.fact900 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : T0Space (sp31) :=
  propLogic6 _ _ fact153 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact155 : T1Space (sp50) :=
  propLogic10 _ _ _ Shared02.fact867 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h360 : Nonempty TopologyByExample.Telophase := condition7
  have _h361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic70 _ _ _ Shared03.fact475 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(T2Space (sp50)) :=
  have _h364 : Nonempty TopologyByExample.Telophase := condition7
  have _h365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact492 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : CompactSpace (sp50) :=
  propLogic10 _ _ _ Shared02.fact873 Shared03.fact462 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h370 : Nonempty TopologyByExample.Telophase := condition7
  have _h371 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact496 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic53 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T1Space (sp29)) :=
  propLogic52 _ _ _ Shared02.fact639 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact624 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(T2Space (sp29)) :=
  propLogic52 _ _ _ Shared02.fact641 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact618 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact642 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact633 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic52 _ _ _ Shared02.fact604 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact628 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact608 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact542 Shared02.fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : CompactSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact539 Shared02.fact612 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : LocallyCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact532 Shared02.fact625 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : PrespectralSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact531 Shared02.fact614 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact609 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact627 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact643 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(Finite (sp29)) :=
  propLogic52 _ _ _ Shared02.fact620 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(Countable (sp29)) :=
  propLogic52 _ _ _ Shared02.fact617 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(FirstCountableTopology (sp29)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(SecondCountableTopology (sp29)) :=
  propLogic53 _ _ _ Shared03.fact648 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(BaireSpace (sp29)) :=
  propLogic52 _ _ _ Shared02.fact607 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : T0Space (sp29) :=
  propLogic55 _ _ _ Shared03.fact555 Shared02.fact637 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic53 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(T1Space (sp39)) :=
  propLogic53 _ _ _ Shared02.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic52 _ _ _ Shared00.fact665 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : ¬(T2Space (sp39)) :=
  propLogic52 _ _ _ Shared00.fact683 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : TopologyByExample.DSpace (sp39) :=
  propLogic55 _ _ _ Shared02.fact738 Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact328 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic52 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact312 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact284 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact293 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact542 Shared00.fact651 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : CompactSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact539 Shared00.fact642 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : LocallyCompactSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact532 Shared00.fact666 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : PrespectralSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact531 Shared00.fact646 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact295 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact310 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic52 _ _ _ Shared00.fact685 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(Finite (sp39)) :=
  propLogic52 _ _ _ Shared03.fact302 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(Countable (sp39)) :=
  propLogic52 _ _ _ Shared03.fact297 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(FirstCountableTopology (sp39)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(SecondCountableTopology (sp39)) :=
  propLogic53 _ _ _ Shared03.fact648 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(BaireSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : T0Space (sp39) :=
  propLogic55 _ _ _ Shared03.fact555 Shared03.fact324 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact209 : ¬(T1Space (sp66)) :=
  propLogic29 _ _ _ Shared02.fact759 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic29 _ _ _ Shared02.fact916 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact211 : ¬(T2Space (sp66)) :=
  propLogic29 _ _ _ Shared02.fact923 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact212 : TopologyByExample.DSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact823 Shared02.fact738 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact859 Shared03.fact534 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact214 : TopologyByExample.SoberSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact827 Shared03.fact533 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic34 _ _ _ Shared03.fact840 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact857 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact842 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact841 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact853 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact220 : ¬(CompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact845 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact221 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact816 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact222 : ¬(PrespectralSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact846 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact844 Shared02.fact937 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact856 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic29 _ _ _ Shared02.fact940 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact226 : ¬(Finite (sp66)) :=
  propLogic34 _ _ _ Shared03.fact854 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact227 : ¬(Countable (sp66)) :=
  propLogic29 _ _ _ Shared03.fact638 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp66)) :=
  propLogic29 _ _ _ Shared03.fact523 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp66)) :=
  propLogic29 _ _ _ Shared03.fact648 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact230 : ¬(BaireSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact817 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact231 : T0Space (sp66) :=
  propLogic32 _ _ _ Shared03.fact831 Shared03.fact555 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact232 : TopologyByExample.TDSpace (sp65) :=
  propLogic10 _ _ _ Shared02.fact404 Shared03.fact872 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h520 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nonempty Prop := by
  have h522 : Nonempty Prop := inferInstance
  exact h522
private theorem fact235 : ¬(T1Space (sp65)) :=
  have _h521 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h523 : Nonempty Prop := condition234
  propLogic29 _ _ _ Shared03.fact869 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact236 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h526 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h527 : Nonempty Prop := condition234
  propLogic70 _ _ _ Shared03.fact871 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact237 : ¬(T2Space (sp65)) :=
  have _h530 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h531 : Nonempty Prop := condition234
  propLogic29 _ _ _ Shared03.fact873 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact238 : TopologyByExample.DSpace (sp65) :=
  propLogic10 _ _ _ Shared02.fact425 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact239 : TopologyByExample.WellFilteredSpace (sp65) :=
  have _h536 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h537 : Nonempty Prop := condition234
  propLogic133 _ _ _ _ _ Shared02.fact435 Shared03.fact861 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact240 : TopologyByExample.SoberSpace (sp65) :=
  propLogic10 _ _ _ Shared02.fact420 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact241 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h542 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h543 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact401 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact242 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h546 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h547 : Nonempty Prop := condition234
  propLogic72 _ _ _ _ _ Shared02.fact430 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact243 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h550 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h551 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact406 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact244 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h554 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h555 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact405 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact245 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h558 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h559 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact421 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact246 : ¬(CompactSpace (sp65)) :=
  have _h562 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h563 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact414 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact247 : ¬(LocallyCompactSpace (sp65)) :=
  have _h566 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h567 : Nonempty Prop := condition234
  propLogic82 _ _ _ Shared02.fact418 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact248 : ¬(PrespectralSpace (sp65)) :=
  have _h570 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h571 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact419 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact249 : TopologyByExample.CoherentSpace (sp65) :=
  have _h574 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h575 : Nonempty Prop := condition234
  propLogic134 _ _ _ _ _ Shared02.fact411 Shared03.fact861 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h578 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h579 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact429 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h582 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h583 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact436 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact252 : ¬(Finite (sp65)) :=
  have _h586 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h587 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact427 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact253 : ¬(Countable (sp65)) :=
  have _h590 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h591 : Nonempty Prop := condition234
  propLogic34 _ _ _ Shared02.fact424 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact254 : ¬(FirstCountableTopology (sp65)) :=
  have _h594 : Nonempty Prop := condition234
  propLogic20 _ _ Shared02.fact428 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact255 : ¬(SecondCountableTopology (sp65)) :=
  have _h597 : Nonempty Prop := condition234
  propLogic20 _ _ Shared02.fact431 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact256 : ¬(BaireSpace (sp65)) :=
  have _h600 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition233
  have _h601 : Nonempty Prop := condition234
  propLogic94 _ _ _ _ _ _ _ Shared02.fact409 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact257 : T0Space (sp65) :=
  propLogic10 _ _ _ Shared02.fact432 Shared03.fact863 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact258 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic34 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact259 : ¬(T1Space (sp32)) :=
  propLogic34 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact260 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic34 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact261 : ¬(T2Space (sp32)) :=
  propLogic34 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact262 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact263 : T1Space TopologyByExample.Tangora :=
  propLogic5 _ _ fact262 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact264 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact263 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact265 : TopologyByExample.DSpace (sp54) :=
  propLogic10 _ _ _ fact264 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact266 : TopologyByExample.DSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact196 fact265 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact267 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact268 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact269 : T25Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact270 : T2Space TopologyByExample.Tangora :=
  propLogic5 _ _ fact269 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact271 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact272 : TopologyByExample.SoberSpace (sp54) :=
  propLogic10 _ _ _ fact271 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact273 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact274 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact198 fact273 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact275 : TopologyByExample.SoberSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact197 fact272 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact276 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic34 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nonempty TopologyByExample.Tangora := by
  have h641 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h643 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h643
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h642 : Nonempty TopologyByExample.Tangora := condition277
  have _h644 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic73 _ _ _ _ _ Shared03.fact51 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact280 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic29 _ _ _ fact279 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact281 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h649 : Nonempty TopologyByExample.Tangora := condition277
  have _h650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact35 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact282 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic29 _ _ _ fact281 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact283 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h655 : Nonempty TopologyByExample.Tangora := condition277
  have _h656 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact34 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic29 _ _ _ fact283 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact285 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact286 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact287 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic36 _ _ _ fact270 fact286 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact288 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic43 _ _ _ fact271 fact288 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact290 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h669 : Nonempty TopologyByExample.Tangora := condition277
  have _h670 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic34 _ _ _ fact289 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic29 _ _ _ fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact292 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact293 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact294 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact295 : ¬(CompactSpace (sp54)) :=
  have _h679 : Nonempty TopologyByExample.Tangora := condition277
  have _h680 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic34 _ _ _ fact294 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact296 : ¬(CompactSpace (sp32)) :=
  propLogic29 _ _ _ fact295 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact297 : ¬(LocallyCompactSpace (sp54)) :=
  have _h685 : Nonempty TopologyByExample.Tangora := condition277
  have _h686 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic82 _ _ _ fact288 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact298 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic29 _ _ _ fact297 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact299 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact300 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact301 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact302 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ _ fact299 fact301 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact303 : ¬(PrespectralSpace (sp54)) :=
  have _h699 : Nonempty TopologyByExample.Tangora := condition277
  have _h700 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic34 _ _ _ fact302 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact304 : ¬(PrespectralSpace (sp32)) :=
  propLogic29 _ _ _ fact303 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact305 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h705 : Nonempty TopologyByExample.Tangora := condition277
  have _h706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic68 _ _ _ _ _ Shared03.fact41 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact306 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic29 _ _ _ fact305 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact307 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h711 : Nonempty TopologyByExample.Tangora := condition277
  have _h712 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact308 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic29 _ _ _ fact307 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact309 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic34 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact310 : ¬(Finite (sp32)) :=
  propLogic34 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact311 : ¬(Countable (sp54)) :=
  have _h721 : Nonempty TopologyByExample.Tangora := condition277
  have _h722 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact44 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact312 : ¬(Countable (sp32)) :=
  propLogic29 _ _ _ fact311 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact313 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact314 : FirstCountableTopology (sp54) :=
  propLogic10 _ _ _ fact313 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact315 : FirstCountableTopology (sp32) :=
  propLogic32 _ _ _ Shared03.fact208 fact314 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact316 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact317 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact316 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact318 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact319 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact320 : ¬(SecondCountableTopology (sp54)) :=
  have _h737 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic20 _ _ fact319 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact321 : ¬(SecondCountableTopology (sp32)) :=
  propLogic29 _ _ _ fact320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact322 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact323 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h743 : Nonempty TopologyByExample.Tangora := condition277
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact324 : ¬(BaireSpace (sp54)) :=
  have _h745 : Nonempty TopologyByExample.Tangora := condition277
  have _h746 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic94 _ _ _ _ _ _ _ fact323 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact325 : ¬(BaireSpace (sp32)) :=
  propLogic29 _ _ _ fact324 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact326 : T0Space TopologyByExample.Tangora :=
  propLogic5 _ _ fact263 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact327 : T0Space (sp54) :=
  propLogic10 _ _ _ fact326 Shared03.fact53 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact328 : T0Space (sp32) :=
  propLogic32 _ _ _ Shared03.fact190 fact327 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact329 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact263 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact330 : TopologyByExample.TDSpace (sp51) :=
  propLogic10 _ _ _ fact329 Shared02.fact448 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h761
private theorem fact332 : ¬(T1Space (sp51)) :=
  have _h760 : Nonempty TopologyByExample.Tangora := condition277
  have _h762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic29 _ _ _ Shared02.fact449 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact333 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h765 : Nonempty TopologyByExample.Tangora := condition277
  have _h766 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic70 _ _ _ Shared02.fact444 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact334 : ¬(T2Space (sp51)) :=
  have _h769 : Nonempty TopologyByExample.Tangora := condition277
  have _h770 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic29 _ _ _ Shared02.fact450 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact335 : TopologyByExample.DSpace (sp51) :=
  propLogic10 _ _ _ fact264 Shared03.fact931 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact336 : TopologyByExample.SoberSpace (sp51) :=
  propLogic10 _ _ _ fact271 Shared03.fact932 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact337 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact338 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact339 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact340 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic3 _ _ fact339 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact341 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h783 : Nonempty TopologyByExample.Tangora := condition277
  have _h784 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact342 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact329 fact340 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact343 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h789 : Nonempty TopologyByExample.Tangora := condition277
  have _h790 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic72 _ _ _ _ _ fact342 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact344 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact329 fact340 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact345 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h797 : Nonempty TopologyByExample.Tangora := condition277
  have _h798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h801 : Nonempty TopologyByExample.Tangora := condition277
  have _h802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact348 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  have _h805 : Nonempty TopologyByExample.Tangora := condition277
  have _h806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact289 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact349 : ¬(CompactSpace (sp51)) :=
  have _h809 : Nonempty TopologyByExample.Tangora := condition277
  have _h810 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact294 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact350 : ¬(LocallyCompactSpace (sp51)) :=
  have _h813 : Nonempty TopologyByExample.Tangora := condition277
  have _h814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic82 _ _ _ fact288 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact351 : ¬(PrespectralSpace (sp51)) :=
  have _h817 : Nonempty TopologyByExample.Tangora := condition277
  have _h818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact302 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact352 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h821 : Nonempty TopologyByExample.Tangora := condition277
  have _h822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic68 _ _ _ _ _ Shared03.fact938 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h825 : Nonempty TopologyByExample.Tangora := condition277
  have _h826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic29 _ _ _ Shared02.fact445 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h829 : Nonempty TopologyByExample.Tangora := condition277
  have _h830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic29 _ _ _ Shared02.fact453 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact355 : ¬(Finite (sp51)) :=
  have _h833 : Nonempty TopologyByExample.Tangora := condition277
  have _h834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic29 _ _ _ Shared02.fact442 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact356 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact357 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic44 _ _ fact356 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact358 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact359 : ¬(Countable (sp51)) :=
  have _h841 : Nonempty TopologyByExample.Tangora := condition277
  have _h842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic34 _ _ _ fact358 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact360 : FirstCountableTopology (sp51) :=
  propLogic10 _ _ _ fact313 Shared03.fact963 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact361 : ¬(SecondCountableTopology (sp51)) :=
  have _h847 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic20 _ _ fact319 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact362 : ¬(BaireSpace (sp51)) :=
  have _h850 : Nonempty TopologyByExample.Tangora := condition277
  have _h851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition331
  propLogic94 _ _ _ _ _ _ _ fact323 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact363 : T0Space (sp51) :=
  propLogic10 _ _ _ fact326 Shared03.fact985 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact364 : TopologyByExample.TDSpace (sp54) :=
  propLogic10 _ _ _ fact329 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact365 : T1Space (sp54) :=
  propLogic10 _ _ _ fact263 Shared03.fact30 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h860 : Nonempty TopologyByExample.Tangora := condition277
  have _h861 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic70 _ _ _ Shared03.fact49 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact367 : ¬(T2Space (sp54)) :=
  have _h864 : Nonempty TopologyByExample.Tangora := condition277
  have _h865 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact54 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact368 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h868 : Nonempty TopologyByExample.Tangora := condition277
  have _h869 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact33 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact369 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h872 : Nonempty TopologyByExample.Tangora := condition277
  have _h873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact370 : ¬(Finite (sp54)) :=
  have _h876 : Nonempty TopologyByExample.Tangora := condition277
  have _h877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact371 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition372 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h883 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h883
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition373 : Nonempty (sp32) := by
  have h884 : Nonempty TopologyByExample.NatTopScottSpace := condition372
  let : Nonempty TopologyByExample.NatTopScottSpace := h884
  have h882 : Nonempty (sp32) := inferInstance
  exact h882
private theorem fact374 : ¬(T1Space (sp16)) :=
  have _h885 : Nonempty (sp32) := condition373
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h888 : Nonempty (sp32) := condition373
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact376 : ¬(T2Space (sp16)) :=
  have _h891 : Nonempty (sp32) := condition373
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact377 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact266 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact378 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic6 _ _ fact274 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact379 : TopologyByExample.SoberSpace (sp16) :=
  propLogic6 _ _ fact275 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic31 _ _ fact276 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact381 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic31 _ _ fact280 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact282 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact383 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact284 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact384 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic31 _ _ fact291 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact385 : CompactSpace (sp16) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact386 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic31 _ _ fact298 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact387 : ¬(PrespectralSpace (sp16)) :=
  propLogic31 _ _ fact304 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact388 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic31 _ _ fact306 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact308 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h920 : Nonempty (sp32) := condition373
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact391 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact310 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact392 : ¬(Countable (sp16)) :=
  propLogic31 _ _ fact312 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact393 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact315 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact394 : ¬(SecondCountableTopology (sp16)) :=
  propLogic31 _ _ fact321 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact395 : ¬(BaireSpace (sp16)) :=
  propLogic31 _ _ fact325 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact396 : T0Space (sp16) :=
  propLogic6 _ _ fact328 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact397 : TopologyByExample.TDSpace (sp36) :=
  propLogic6 _ _ fact364 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition398 : Nonempty (sp54) := by
  have h938 : Nonempty TopologyByExample.Tangora := condition277
  let : Nonempty TopologyByExample.Tangora := h938
  have h939 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition278
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h939
  have h937 : Nonempty (sp54) := inferInstance
  exact h937
private theorem fact399 : ¬(T1Space (sp36)) :=
  have _h940 : Nonempty (sp54) := condition398
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact400 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h943 : Nonempty (sp54) := condition398
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact401 : ¬(T2Space (sp36)) :=
  have _h946 : Nonempty (sp54) := condition398
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact402 : TopologyByExample.DSpace (sp36) :=
  propLogic6 _ _ fact265 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact403 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic6 _ _ fact273 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact404 : TopologyByExample.SoberSpace (sp36) :=
  propLogic6 _ _ fact272 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ fact368 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic31 _ _ fact279 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact281 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ fact283 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact409 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic31 _ _ fact290 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact410 : CompactSpace (sp36) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact411 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic31 _ _ fact297 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact412 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact303 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact413 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic31 _ _ fact305 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact307 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h975 : Nonempty (sp54) := condition398
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact416 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact370 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact417 : ¬(Countable (sp36)) :=
  propLogic31 _ _ fact311 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact418 : FirstCountableTopology (sp36) :=
  propLogic6 _ _ fact314 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact419 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ fact320 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact420 : ¬(BaireSpace (sp36)) :=
  propLogic31 _ _ fact324 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact421 : T0Space (sp36) :=
  propLogic6 _ _ fact327 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact422 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic28 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact423 : ¬(T1Space (sp59)) :=
  propLogic28 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact424 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic28 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact425 : ¬(T2Space (sp59)) :=
  propLogic28 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact426 : TopologyByExample.DSpace (sp59) :=
  propLogic54 _ _ _ Shared03.fact196 fact264 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact427 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact428 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic54 _ _ _ Shared03.fact198 fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact429 : TopologyByExample.SoberSpace (sp59) :=
  propLogic54 _ _ _ Shared03.fact197 fact271 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact430 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic28 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact431 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic37 _ _ _ fact342 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact432 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic37 _ _ _ fact345 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact433 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic37 _ _ _ fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact434 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic37 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact435 : ¬(CompactSpace (sp59)) :=
  propLogic37 _ _ _ fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact436 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic37 _ _ _ fact288 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact437 : ¬(PrespectralSpace (sp59)) :=
  propLogic37 _ _ _ fact302 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact438 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact439 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic54 _ _ _ Shared03.fact201 fact438 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact440 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact441 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic37 _ _ _ fact440 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact442 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic28 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact443 : ¬(Finite (sp59)) :=
  propLogic28 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact444 : ¬(Countable (sp59)) :=
  propLogic37 _ _ _ fact358 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact445 : FirstCountableTopology (sp59) :=
  propLogic54 _ _ _ Shared03.fact208 fact313 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact446 : ¬(SecondCountableTopology (sp59)) :=
  propLogic37 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact447 : ¬(BaireSpace (sp59)) :=
  propLogic37 _ _ _ fact323 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact448 : T0Space (sp59) :=
  propLogic54 _ _ _ Shared03.fact190 fact326 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact449 : TopologyByExample.TDSpace (sp67) :=
  propLogic10 _ _ _ fact329 Shared03.fact872 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact450 : ¬(T1Space (sp67)) :=
  have _h1046 : Nonempty TopologyByExample.Tangora := condition277
  have _h1047 : Nonempty Prop := condition234
  propLogic29 _ _ _ Shared03.fact869 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1050 : Nonempty TopologyByExample.Tangora := condition277
  have _h1051 : Nonempty Prop := condition234
  propLogic70 _ _ _ Shared03.fact871 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact452 : ¬(T2Space (sp67)) :=
  have _h1054 : Nonempty TopologyByExample.Tangora := condition277
  have _h1055 : Nonempty Prop := condition234
  propLogic29 _ _ _ Shared03.fact873 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact453 : TopologyByExample.DSpace (sp67) :=
  propLogic10 _ _ _ fact264 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact454 : TopologyByExample.WellFilteredSpace (sp67) :=
  have _h1060 : Nonempty TopologyByExample.Tangora := condition277
  have _h1061 : Nonempty Prop := condition234
  propLogic133 _ _ _ _ _ fact427 Shared03.fact861 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact455 : TopologyByExample.SoberSpace (sp67) :=
  propLogic10 _ _ _ fact271 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h1066 : Nonempty TopologyByExample.Tangora := condition277
  have _h1067 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h1070 : Nonempty TopologyByExample.Tangora := condition277
  have _h1071 : Nonempty Prop := condition234
  propLogic72 _ _ _ _ _ fact342 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact458 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h1074 : Nonempty TopologyByExample.Tangora := condition277
  have _h1075 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact459 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h1078 : Nonempty TopologyByExample.Tangora := condition277
  have _h1079 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h1082 : Nonempty TopologyByExample.Tangora := condition277
  have _h1083 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact289 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact461 : ¬(CompactSpace (sp67)) :=
  have _h1086 : Nonempty TopologyByExample.Tangora := condition277
  have _h1087 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact294 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact462 : ¬(LocallyCompactSpace (sp67)) :=
  have _h1090 : Nonempty TopologyByExample.Tangora := condition277
  have _h1091 : Nonempty Prop := condition234
  propLogic82 _ _ _ fact288 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact463 : ¬(PrespectralSpace (sp67)) :=
  have _h1094 : Nonempty TopologyByExample.Tangora := condition277
  have _h1095 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact302 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact464 : TopologyByExample.CoherentSpace (sp67) :=
  have _h1098 : Nonempty TopologyByExample.Tangora := condition277
  have _h1099 : Nonempty Prop := condition234
  propLogic134 _ _ _ _ _ fact438 Shared03.fact861 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact465 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h1102 : Nonempty TopologyByExample.Tangora := condition277
  have _h1103 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact440 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact466 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ Shared03.fact873 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact467 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic42 _ _ _ Shared03.fact863 fact466 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact468 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1110 : Nonempty TopologyByExample.Tangora := condition277
  have _h1111 : Nonempty Prop := condition234
  propLogic29 _ _ _ fact467 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact469 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1116 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1115 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic74 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact469 fact338 h1116
  exact h1115
private theorem fact471 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact263 fact470 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact472 : ¬(Finite (sp67)) :=
  have _h1118 : Nonempty TopologyByExample.Tangora := condition277
  have _h1119 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact471 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact473 : ¬(Countable (sp67)) :=
  have _h1122 : Nonempty TopologyByExample.Tangora := condition277
  have _h1123 : Nonempty Prop := condition234
  propLogic34 _ _ _ fact358 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact474 : FirstCountableTopology (sp67) :=
  propLogic10 _ _ _ fact313 Shared03.fact868 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact475 : ¬(SecondCountableTopology (sp67)) :=
  have _h1128 : Nonempty Prop := condition234
  propLogic20 _ _ fact319 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact476 : ¬(BaireSpace (sp67)) :=
  have _h1131 : Nonempty TopologyByExample.Tangora := condition277
  have _h1132 : Nonempty Prop := condition234
  propLogic94 _ _ _ _ _ _ _ fact323 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact477 : T0Space (sp67) :=
  propLogic10 _ _ _ fact326 Shared03.fact863 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact478 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic31 _ _ fact422 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition479 : Nonempty (sp59) := by
  have h1140 : Nonempty TopologyByExample.NatTopScottSpace := condition372
  let : Nonempty TopologyByExample.NatTopScottSpace := h1140
  have h1139 : Nonempty (sp59) := inferInstance
  exact h1139
private theorem fact480 : ¬(T1Space (sp42)) :=
  have _h1141 : Nonempty (sp59) := condition479
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1144 : Nonempty (sp59) := condition479
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact482 : ¬(T2Space (sp42)) :=
  have _h1147 : Nonempty (sp59) := condition479
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact483 : TopologyByExample.DSpace (sp42) :=
  propLogic6 _ _ fact426 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact484 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic6 _ _ fact428 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact485 : TopologyByExample.SoberSpace (sp42) :=
  propLogic6 _ _ fact429 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact486 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic31 _ _ fact430 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact487 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic31 _ _ fact431 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact488 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic31 _ _ fact432 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact489 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic31 _ _ fact433 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact490 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic31 _ _ fact434 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact491 : CompactSpace (sp42) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact492 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic31 _ _ fact436 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact493 : ¬(PrespectralSpace (sp42)) :=
  propLogic31 _ _ fact437 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact494 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic6 _ _ fact439 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic31 _ _ fact441 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1176 : Nonempty (sp59) := condition479
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact497 : ¬(Finite (sp42)) :=
  propLogic31 _ _ fact443 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact498 : ¬(Countable (sp42)) :=
  propLogic31 _ _ fact444 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact499 : FirstCountableTopology (sp42) :=
  propLogic6 _ _ fact445 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact500 : ¬(SecondCountableTopology (sp42)) :=
  propLogic31 _ _ fact446 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact501 : ¬(BaireSpace (sp42)) :=
  propLogic31 _ _ fact447 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact502 : T0Space (sp42) :=
  propLogic6 _ _ fact448 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact503 : TopologyByExample.TDSpace (sp63) :=
  propLogic23 _ _ fact329 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact504 : ¬(T1Space (sp63)) :=
  have _h1193 : Nonempty TopologyByExample.Tangora := condition277
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact505 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1196 : Nonempty TopologyByExample.Tangora := condition277
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact506 : ¬(T2Space (sp63)) :=
  have _h1199 : Nonempty TopologyByExample.Tangora := condition277
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact507 : TopologyByExample.DSpace (sp63) :=
  propLogic23 _ _ fact264 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact508 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic23 _ _ fact427 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact509 : TopologyByExample.SoberSpace (sp63) :=
  propLogic23 _ _ fact271 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact510 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic21 _ _ fact340 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact511 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic21 _ _ fact342 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact512 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic21 _ _ fact345 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact513 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic21 _ _ fact344 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact514 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic21 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact515 : CompactSpace (sp63) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact516 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic21 _ _ fact288 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(PrespectralSpace (sp63)) :=
  propLogic21 _ _ fact302 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact518 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic23 _ _ fact438 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic21 _ _ fact440 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1228 : Nonempty TopologyByExample.Tangora := condition277
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact521 : ¬(Finite (sp63)) :=
  propLogic21 _ _ fact471 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact522 : ¬(Countable (sp63)) :=
  propLogic21 _ _ fact358 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact523 : FirstCountableTopology (sp63) :=
  propLogic23 _ _ fact313 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact524 : ¬(SecondCountableTopology (sp63)) :=
  propLogic21 _ _ fact319 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact525 : ¬(BaireSpace (sp63)) :=
  propLogic21 _ _ fact323 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact526 : T0Space (sp63) :=
  propLogic23 _ _ fact326 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact527 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact762 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(T1Space (sp40)) :=
  propLogic29 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact757 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(T2Space (sp40)) :=
  propLogic29 _ _ _ Shared01.fact766 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : TopologyByExample.DSpace (sp69) :=
  propLogic9 _ _ _ Shared02.fact913 Shared03.fact823 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact532 : TopologyByExample.DSpace (sp40) :=
  propLogic32 _ _ _ fact531 Shared01.fact752 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact767 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact761 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic29 _ _ _ Shared01.fact739 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact759 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact740 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact742 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition539 : Nonempty ℚ := by
  have h1269 : Nonempty ℚ := inferInstance
  exact h1269
private theorem fact540 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h1268 : Nonempty TopologyByExample.Telophase := condition7
  have _h1270 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact853 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact541 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic34 _ _ _ fact540 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(CompactSpace (sp69)) :=
  have _h1275 : Nonempty TopologyByExample.Telophase := condition7
  have _h1276 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact845 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact543 : ¬(CompactSpace (sp40)) :=
  propLogic34 _ _ _ fact542 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(LocallyCompactSpace (sp69)) :=
  have _h1281 : Nonempty TopologyByExample.Telophase := condition7
  have _h1282 : Nonempty ℚ := condition539
  propLogic61 _ _ _ Shared03.fact816 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact545 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic34 _ _ _ fact544 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(PrespectralSpace (sp69)) :=
  have _h1287 : Nonempty TopologyByExample.Telophase := condition7
  have _h1288 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact846 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact547 : ¬(PrespectralSpace (sp40)) :=
  propLogic34 _ _ _ fact546 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h1293 : Nonempty TopologyByExample.Telophase := condition7
  have _h1294 : Nonempty ℚ := condition539
  propLogic75 _ _ _ _ _ Shared02.fact871 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact549 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic34 _ _ _ fact548 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h1299 : Nonempty TopologyByExample.Telophase := condition7
  have _h1300 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact856 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic34 _ _ _ fact550 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact768 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : ¬(Finite (sp40)) :=
  propLogic29 _ _ _ Shared01.fact753 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(Countable (sp69)) :=
  have _h1309 : Nonempty TopologyByExample.Telophase := condition7
  have _h1310 : Nonempty ℚ := condition539
  propLogic28 _ _ _ Shared02.fact882 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact555 : ¬(Countable (sp40)) :=
  propLogic34 _ _ _ fact554 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : FirstCountableTopology (sp69) :=
  propLogic9 _ _ _ Shared02.fact888 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact557 : FirstCountableTopology (sp40) :=
  propLogic32 _ _ _ fact556 Shared01.fact756 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : SecondCountableTopology (sp69) :=
  propLogic9 _ _ _ Shared02.fact887 Shared03.fact858 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact559 : SecondCountableTopology (sp40) :=
  propLogic32 _ _ _ fact558 Shared01.fact760 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : ¬(BaireSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact741 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : T0Space (sp69) :=
  propLogic9 _ _ _ Shared02.fact900 Shared03.fact831 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact562 : T0Space (sp40) :=
  propLogic32 _ _ _ fact561 Shared01.fact763 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : TopologyByExample.TDSpace (sp69) :=
  propLogic9 _ _ _ Shared02.fact868 Shared03.fact829 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact564 : T1Space (sp69) :=
  propLogic9 _ _ _ Shared02.fact867 Shared03.fact822 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact565 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1332 : Nonempty TopologyByExample.Telophase := condition7
  have _h1333 : Nonempty ℚ := condition539
  propLogic58 _ _ _ Shared00.fact1275 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact566 : ¬(T2Space (sp69)) :=
  have _h1336 : Nonempty TopologyByExample.Telophase := condition7
  have _h1337 : Nonempty ℚ := condition539
  propLogic28 _ _ _ Shared00.fact1278 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact567 : TopologyByExample.SoberSpace (sp69) :=
  propLogic9 _ _ _ Shared02.fact918 Shared03.fact827 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact568 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic4 _ _ fact567 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp69)))
private theorem fact569 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h1344 : Nonempty TopologyByExample.Telophase := condition7
  have _h1345 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact840 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact570 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h1348 : Nonempty TopologyByExample.Telophase := condition7
  have _h1349 : Nonempty ℚ := condition539
  propLogic62 _ _ _ _ _ Shared03.fact857 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact571 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h1352 : Nonempty TopologyByExample.Telophase := condition7
  have _h1353 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact842 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact572 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h1356 : Nonempty TopologyByExample.Telophase := condition7
  have _h1357 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact841 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1360 : Nonempty TopologyByExample.Telophase := condition7
  have _h1361 : Nonempty ℚ := condition539
  propLogic28 _ _ _ Shared00.fact1280 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact574 : ¬(Finite (sp69)) :=
  have _h1364 : Nonempty TopologyByExample.Telophase := condition7
  have _h1365 : Nonempty ℚ := condition539
  propLogic37 _ _ _ Shared03.fact854 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact575 : ¬(BaireSpace (sp69)) :=
  have _h1368 : Nonempty TopologyByExample.Telophase := condition7
  have _h1369 : Nonempty ℚ := condition539
  propLogic65 _ _ _ _ _ _ _ Shared03.fact817 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact576 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic31 _ _ fact527 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition577 : Nonempty (sp69) := by
  have h1376 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1376
  have h1377 : Nonempty ℚ := condition539
  let : Nonempty ℚ := h1377
  have h1375 : Nonempty (sp69) := inferInstance
  exact h1375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition578 : Nonempty (sp40) := by
  have h1378 : Nonempty (sp69) := condition577
  let : Nonempty (sp69) := h1378
  have h1374 : Nonempty (sp40) := inferInstance
  exact h1374
private theorem fact579 : ¬(T1Space (sp21)) :=
  have _h1379 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact580 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1382 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact581 : ¬(T2Space (sp21)) :=
  have _h1385 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact582 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact532 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact583 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic31 _ _ fact533 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact584 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic31 _ _ fact534 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact585 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic31 _ _ fact535 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact586 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic31 _ _ fact536 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact587 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact537 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact588 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact538 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact589 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic31 _ _ fact541 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact590 : CompactSpace (sp21) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact591 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic31 _ _ fact545 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact592 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ fact547 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact593 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic31 _ _ fact549 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact594 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact551 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact595 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1414 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact596 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact553 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact597 : ¬(Countable (sp21)) :=
  propLogic31 _ _ fact555 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact598 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact557 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact599 : SecondCountableTopology (sp21) :=
  propLogic6 _ _ fact559 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact600 : ¬(BaireSpace (sp21)) :=
  propLogic31 _ _ fact560 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact601 : T0Space (sp21) :=
  propLogic6 _ _ fact562 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact602 : TopologyByExample.TDSpace (sp58) :=
  propLogic6 _ _ fact563 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact603 : TopologyByExample.TDSpace (sp43) :=
  propLogic54 _ _ _ Shared03.fact320 fact602 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact604 : ¬(T1Space (sp58)) :=
  have _h1434 : Nonempty (sp69) := condition577
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact605 : ¬(T1Space (sp43)) :=
  propLogic37 _ _ _ fact604 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact606 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic28 _ _ _ Shared02.fact746 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact607 : ¬(T2Space (sp43)) :=
  propLogic28 _ _ _ Shared02.fact761 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact608 : TopologyByExample.DSpace (sp58) :=
  propLogic6 _ _ fact531 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact609 : TopologyByExample.DSpace (sp43) :=
  propLogic54 _ _ _ Shared03.fact299 fact608 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact610 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact611 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact317 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact612 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ _ Shared02.fact701 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ _ Shared02.fact750 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ _ Shared02.fact710 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ _ Shared02.fact709 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact616 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic31 _ _ fact540 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact617 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic37 _ _ _ fact616 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact618 : CompactSpace (sp58) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact619 : CompactSpace (sp43) :=
  propLogic54 _ _ _ Shared02.fact722 fact618 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact620 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic31 _ _ fact544 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact621 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic37 _ _ _ fact620 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact622 : ¬(PrespectralSpace (sp58)) :=
  propLogic31 _ _ fact546 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact623 : ¬(PrespectralSpace (sp43)) :=
  propLogic37 _ _ _ fact622 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact624 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic31 _ _ fact548 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact625 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic37 _ _ _ fact624 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic31 _ _ fact550 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic37 _ _ _ fact626 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic28 _ _ _ Shared02.fact766 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact629 : ¬(Finite (sp43)) :=
  propLogic28 _ _ _ Shared02.fact742 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact630 : ¬(Countable (sp58)) :=
  propLogic31 _ _ fact554 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact631 : ¬(Countable (sp43)) :=
  propLogic37 _ _ _ fact630 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact632 : FirstCountableTopology (sp58) :=
  propLogic6 _ _ fact556 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact633 : FirstCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared03.fact305 fact632 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact634 : SecondCountableTopology (sp58) :=
  propLogic6 _ _ fact558 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact635 : SecondCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared03.fact304 fact634 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact636 : ¬(BaireSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact290 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact637 : T0Space (sp58) :=
  propLogic6 _ _ fact561 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact638 : T0Space (sp43) :=
  propLogic54 _ _ _ Shared03.fact323 fact637 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact639 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1504 : Nonempty (sp69) := condition577
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact640 : ¬(T2Space (sp58)) :=
  have _h1507 : Nonempty (sp69) := condition577
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact641 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic6 _ _ fact568 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact642 : TopologyByExample.SoberSpace (sp58) :=
  propLogic6 _ _ fact567 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact643 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic31 _ _ fact569 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic31 _ _ fact570 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic31 _ _ fact571 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic31 _ _ fact572 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1522 : Nonempty (sp69) := condition577
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact648 : ¬(Finite (sp58)) :=
  propLogic31 _ _ fact574 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact649 : ¬(BaireSpace (sp58)) :=
  propLogic31 _ _ fact575 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact650 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(T1Space (sp44)) :=
  propLogic52 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(T2Space (sp44)) :=
  propLogic52 _ _ _ Shared01.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : TopologyByExample.DSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact913 Shared01.fact752 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact767 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact761 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic52 _ _ _ Shared01.fact739 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact759 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact740 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact742 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact877 Shared01.fact749 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : CompactSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact873 Shared01.fact746 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : LocallyCompactSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact876 Shared01.fact758 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(PrespectralSpace (sp44)) :=
  propLogic53 _ _ _ Shared02.fact860 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic53 _ _ _ Shared02.fact871 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic53 _ _ _ Shared02.fact893 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact768 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(Finite (sp44)) :=
  propLogic52 _ _ _ Shared01.fact753 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : ¬(Countable (sp44)) :=
  propLogic53 _ _ _ Shared02.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : FirstCountableTopology (sp44) :=
  propLogic55 _ _ _ Shared02.fact888 Shared01.fact756 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : SecondCountableTopology (sp44) :=
  propLogic55 _ _ _ Shared02.fact887 Shared01.fact760 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(BaireSpace (sp44)) :=
  propLogic52 _ _ _ Shared01.fact741 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : T0Space (sp44) :=
  propLogic55 _ _ _ Shared02.fact900 Shared01.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic31 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty TopologyByExample.RealScottSpace := by
  have h1580 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition676 : Nonempty (sp37) := by
  have h1581 : Nonempty TopologyByExample.RealScottSpace := condition675
  let : Nonempty TopologyByExample.RealScottSpace := h1581
  have h1579 : Nonempty (sp37) := inferInstance
  exact h1579
private theorem fact677 : ¬(T1Space (sp18)) :=
  have _h1582 : Nonempty (sp37) := condition676
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1585 : Nonempty (sp37) := condition676
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact679 : ¬(T2Space (sp18)) :=
  have _h1588 : Nonempty (sp37) := condition676
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact680 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic31 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact682 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact683 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact684 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic35 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact687 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic6 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact688 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact689 : LocallyCompactSpace (sp18) :=
  propLogic6 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact690 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact691 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1617 : Nonempty (sp37) := condition676
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact694 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact695 : ¬(Countable (sp18)) :=
  propLogic31 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact696 : ¬(FirstCountableTopology (sp18)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact697 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact698 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact699 : T0Space (sp18) :=
  propLogic6 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact554 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact701 : ¬(T1Space (sp26)) :=
  propLogic52 _ _ _ Shared03.fact557 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact548 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact703 : ¬(T2Space (sp26)) :=
  propLogic52 _ _ _ Shared03.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact704 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact545 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact559 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact707 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic52 _ _ _ Shared03.fact526 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact550 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact536 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact711 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact877 Shared03.fact543 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact712 : CompactSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact873 Shared03.fact540 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact713 : LocallyCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact876 Shared03.fact549 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact714 : ¬(PrespectralSpace (sp26)) :=
  propLogic53 _ _ _ Shared02.fact860 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact715 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic53 _ _ _ Shared02.fact871 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic53 _ _ _ Shared02.fact893 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic52 _ _ _ Shared03.fact560 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact718 : ¬(Finite (sp26)) :=
  propLogic52 _ _ _ Shared03.fact546 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact719 : ¬(Countable (sp26)) :=
  propLogic52 _ _ _ Shared03.fact544 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact720 : ¬(FirstCountableTopology (sp26)) :=
  propLogic52 _ _ _ Shared03.fact547 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact721 : ¬(SecondCountableTopology (sp26)) :=
  propLogic52 _ _ _ Shared03.fact551 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact722 : BaireSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact909 Shared03.fact535 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact723 : T0Space (sp26) :=
  propLogic55 _ _ _ Shared02.fact900 Shared03.fact556 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp47)))
private theorem fact724 : TopologyByExample.TDSpace (sp30) :=
  propLogic6 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact725 : ¬(T1Space (sp30)) :=
  have _h1682 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1685 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact727 : ¬(T2Space (sp30)) :=
  have _h1688 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact728 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ fact117 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic31 _ _ fact119 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact121 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic30 _ _ fact123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic35 _ _ _ fact125 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact127 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ fact129 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ fact131 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact736 : CompactSpace (sp30) :=
  propLogic6 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact737 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ fact134 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact738 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact739 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic31 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact140 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1717 : Nonempty (sp50) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact742 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact743 : ¬(Countable (sp30)) :=
  propLogic31 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact744 : ¬(FirstCountableTopology (sp30)) :=
  propLogic31 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact745 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact746 : BaireSpace (sp30) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact747 : T0Space (sp30) :=
  propLogic6 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact748 : CompactSpace (sp61) :=
  propLogic10 _ _ _ Shared02.fact873 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact749 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic53 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : ¬(T1Space (sp22)) :=
  propLogic52 _ _ _ Shared03.fact519 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(T2Space (sp22)) :=
  propLogic52 _ _ _ Shared03.fact520 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact508 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact521 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact516 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic52 _ _ _ Shared03.fact499 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact500 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact502 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact542 Shared03.fact506 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : CompactSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact539 Shared03.fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : LocallyCompactSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact532 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : PrespectralSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact531 Shared03.fact505 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact513 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact522 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(Finite (sp22)) :=
  propLogic52 _ _ _ Shared03.fact509 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(Countable (sp22)) :=
  propLogic52 _ _ _ Shared03.fact507 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(FirstCountableTopology (sp22)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(SecondCountableTopology (sp22)) :=
  propLogic52 _ _ _ Shared03.fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : BaireSpace (sp22) :=
  propLogic55 _ _ _ Shared02.fact936 Shared03.fact501 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : T0Space (sp22) :=
  propLogic55 _ _ _ Shared03.fact555 Shared03.fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition773 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1782 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1782
private theorem fact774 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h1783 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1784 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact524 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact775 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h1787 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1788 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic62 _ _ _ _ _ Shared03.fact646 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact776 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h1791 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1792 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact528 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact777 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h1795 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1796 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact527 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact778 : CompactSpace (sp57) :=
  propLogic9 _ _ _ Shared03.fact399 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact779 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1801 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1802 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic28 _ _ _ Shared03.fact411 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact780 : ¬(Finite (sp57)) :=
  have _h1805 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1806 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic28 _ _ _ Shared03.fact406 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact781 : ¬(Countable (sp57)) :=
  have _h1809 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  have _h1810 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact638 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact782 : ¬(SecondCountableTopology (sp57)) :=
  have _h1813 : Nonempty TopologyByExample.PosetTwoZeros := condition773
  propLogic20 _ _ Shared03.fact648 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact783 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact527 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact784 : ¬(T1Space (sp20)) :=
  have _h1818 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1821 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact786 : ¬(T2Space (sp20)) :=
  have _h1824 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact787 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact532 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact533 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact534 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic30 _ _ fact535 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic35 _ _ _ fact536 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact537 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact538 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact794 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact541 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact795 : ¬(CompactSpace (sp20)) :=
  propLogic31 _ _ fact543 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact796 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact545 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact797 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact547 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact798 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic31 _ _ fact549 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact551 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1853 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact801 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact553 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact802 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact555 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact803 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact557 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact804 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact559 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact805 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact806 : T0Space (sp20) :=
  propLogic6 _ _ fact562 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact807 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic21 _ _ fact576 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact808 : ¬(T1Space (sp14)) :=
  propLogic1 _ _ fact807 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp14)))
private theorem fact809 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic21 _ _ fact593 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic1 _ _ fact809 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp14)))
private theorem fact811 : TopologyByExample.PathPreconnectedSpace (sp14) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact812 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h1880 : Nonempty (sp40) := condition578
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact813 : ¬(TopologyByExample.ArcConnectedSpace (sp14)) :=
  propLogic20 _ _ fact812 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact814 : ¬(T2Space (sp14)) :=
  propLogic27 _ _ _ fact811 fact813 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp14)))
private theorem fact815 : TopologyByExample.DSpace (sp14) :=
  propLogic23 _ _ fact582 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact816 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic21 _ _ fact583 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact817 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic21 _ _ fact584 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact818 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic20 _ _ fact585 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact819 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic98 _ _ _ fact586 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic21 _ _ fact587 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic21 _ _ fact588 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact822 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic21 _ _ fact589 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact823 : CompactSpace (sp14) :=
  propLogic23 _ _ fact590 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact824 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic21 _ _ fact591 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact825 : ¬(PrespectralSpace (sp14)) :=
  propLogic21 _ _ fact592 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact826 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic21 _ _ fact594 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact827 : PreconnectedSpace (sp14) :=
  propLogic5 _ _ fact811 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp14)))
private theorem fact828 : ¬(IndiscreteTopology (sp14)) :=
  propLogic3 _ _ fact826 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp14)))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic45 _ _ _ fact827 fact828 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp14)))
private theorem fact830 : ¬(Finite (sp14)) :=
  propLogic21 _ _ fact596 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact831 : ¬(Countable (sp14)) :=
  propLogic21 _ _ fact597 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact832 : FirstCountableTopology (sp14) :=
  propLogic23 _ _ fact598 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact833 : SecondCountableTopology (sp14) :=
  propLogic23 _ _ fact599 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact834 : BaireSpace (sp14) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact835 : T0Space (sp14) :=
  propLogic23 _ _ fact601 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact836 : TopologyByExample.TDSpace (sp23) :=
  propLogic6 _ _ fact603 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition837 : Nonempty (CofiniteTopology ℕ) := by
  have h1931 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1931
  have h1930 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1931
    exact (inferInstance))
  exact h1930
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition838 : Nonempty (sp43) := by
  have h1932 : Nonempty (CofiniteTopology ℕ) := condition837
  let : Nonempty (CofiniteTopology ℕ) := h1932
  have h1929 : Nonempty (sp43) := inferInstance
  exact h1929
private theorem fact839 : ¬(T1Space (sp23)) :=
  have _h1933 : Nonempty (sp43) := condition838
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact840 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1936 : Nonempty (sp43) := condition838
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact841 : ¬(T2Space (sp23)) :=
  have _h1939 : Nonempty (sp43) := condition838
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact842 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact609 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact843 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ fact610 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact844 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ fact611 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact845 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ fact612 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact846 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic35 _ _ _ fact613 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact847 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ fact614 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact848 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ fact615 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact849 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic31 _ _ fact617 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact850 : CompactSpace (sp23) :=
  propLogic6 _ _ fact619 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact851 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic31 _ _ fact621 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact852 : ¬(PrespectralSpace (sp23)) :=
  propLogic31 _ _ fact623 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact853 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic31 _ _ fact625 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact854 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic31 _ _ fact627 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact855 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1968 : Nonempty (sp43) := condition838
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact856 : ¬(Finite (sp23)) :=
  propLogic31 _ _ fact629 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact857 : ¬(Countable (sp23)) :=
  propLogic31 _ _ fact631 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact858 : FirstCountableTopology (sp23) :=
  propLogic6 _ _ fact633 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact859 : SecondCountableTopology (sp23) :=
  propLogic6 _ _ fact635 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact860 : BaireSpace (sp23) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact861 : T0Space (sp23) :=
  propLogic6 _ _ fact638 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact862 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ Shared02.fact899 («conditional_rule.closed-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition863 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1987 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1987
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition864 : Nonempty (sp60) := by
  have h1986 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1986
  have h1988 : Nonempty TopologyByExample.NatUpperSpace := condition863
  let : Nonempty TopologyByExample.NatUpperSpace := h1988
  have h1985 : Nonempty (sp60) := inferInstance
  exact h1985
private theorem fact865 : ¬(T1Space (sp41)) :=
  have _h1989 : Nonempty (sp60) := condition864
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact866 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1992 : Nonempty (sp60) := condition864
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact867 : ¬(T2Space (sp41)) :=
  have _h1995 : Nonempty (sp60) := condition864
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact868 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact884 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact869 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact905 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact870 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact898 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact871 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic30 _ _ Shared02.fact864 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact872 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic35 _ _ _ Shared02.fact896 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact873 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact865 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact874 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact870 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact875 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic6 _ _ Shared02.fact878 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact876 : CompactSpace (sp41) :=
  propLogic6 _ _ Shared02.fact874 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact877 : LocallyCompactSpace (sp41) :=
  propLogic6 _ _ Shared02.fact892 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact878 : ¬(PrespectralSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact875 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact879 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact872 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact880 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic31 _ _ Shared02.fact894 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact881 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2024 : Nonempty (sp60) := condition864
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact882 : ¬(Finite (sp41)) :=
  propLogic31 _ _ Shared02.fact886 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact883 : ¬(Countable (sp41)) :=
  propLogic31 _ _ Shared02.fact883 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact884 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ Shared02.fact889 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact885 : SecondCountableTopology (sp41) :=
  propLogic6 _ _ Shared02.fact897 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact886 : BaireSpace (sp41) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact887 : T0Space (sp41) :=
  propLogic6 _ _ Shared02.fact901 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact888 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic31 _ _ fact650 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition889 : Nonempty (sp44) := by
  have h2042 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2042
  have h2041 : Nonempty (sp44) := inferInstance
  exact h2041
private theorem fact890 : ¬(T1Space (sp24)) :=
  have _h2043 : Nonempty (sp44) := condition889
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact891 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2046 : Nonempty (sp44) := condition889
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact892 : ¬(T2Space (sp24)) :=
  have _h2049 : Nonempty (sp44) := condition889
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact893 : TopologyByExample.DSpace (sp24) :=
  propLogic6 _ _ fact654 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact894 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact655 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact895 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact656 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact896 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic30 _ _ fact657 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact897 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic35 _ _ _ fact658 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact898 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact659 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact899 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic31 _ _ fact660 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact900 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic6 _ _ fact661 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact901 : CompactSpace (sp24) :=
  propLogic6 _ _ fact662 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact902 : LocallyCompactSpace (sp24) :=
  propLogic6 _ _ fact663 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact903 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact664 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact904 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic31 _ _ fact665 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact905 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact666 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact906 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2078 : Nonempty (sp44) := condition889
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact907 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact668 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact908 : ¬(Countable (sp24)) :=
  propLogic31 _ _ fact669 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact909 : FirstCountableTopology (sp24) :=
  propLogic6 _ _ fact670 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact910 : SecondCountableTopology (sp24) :=
  propLogic6 _ _ fact671 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact911 : BaireSpace (sp24) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact912 : T0Space (sp24) :=
  propLogic6 _ _ fact673 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact913 : TopologyByExample.TDSpace (sp62) :=
  propLogic23 _ _ Shared02.fact868 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact914 : ¬(T1Space (sp62)) :=
  have _h2095 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact915 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2098 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact916 : ¬(T2Space (sp62)) :=
  have _h2101 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact917 : TopologyByExample.DSpace (sp62) :=
  propLogic23 _ _ Shared02.fact913 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact918 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic23 _ _ Shared00.fact1279 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact919 : TopologyByExample.SoberSpace (sp62) :=
  propLogic23 _ _ Shared02.fact918 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact920 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ Shared02.fact862 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact921 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic21 _ _ Shared02.fact895 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact922 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic21 _ _ Shared02.fact861 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact923 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic21 _ _ Shared02.fact869 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact924 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic23 _ _ Shared02.fact877 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact925 : CompactSpace (sp62) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact926 : LocallyCompactSpace (sp62) :=
  propLogic23 _ _ Shared02.fact876 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact927 : ¬(PrespectralSpace (sp62)) :=
  propLogic21 _ _ Shared02.fact860 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact928 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic21 _ _ Shared02.fact871 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact929 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic21 _ _ Shared02.fact893 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2130 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact931 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic63 _ _ _ Shared02.fact879 Shared02.fact881 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact932 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic12 _ _ _ Shared02.fact900 fact931 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact933 : ¬(Finite (sp62)) :=
  propLogic21 _ _ fact932 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact934 : ¬(Countable (sp62)) :=
  propLogic21 _ _ Shared02.fact882 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact935 : FirstCountableTopology (sp62) :=
  propLogic23 _ _ Shared02.fact888 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact936 : SecondCountableTopology (sp62) :=
  propLogic23 _ _ Shared02.fact887 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact937 : BaireSpace (sp62) :=
  propLogic23 _ _ Shared02.fact909 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact938 : T0Space (sp62) :=
  propLogic23 _ _ Shared02.fact900 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact939 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic23 _ _ Shared02.fact91 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact940 : FirstCountableTopology (sp53) :=
  propLogic23 _ _ Shared02.fact115 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact941 : SecondCountableTopology (sp53) :=
  propLogic23 _ _ Shared02.fact73 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact942 : SecondCountableTopology (sp55) :=
  propLogic23 _ _ Shared02.fact73 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact943 : SecondCountableTopology (sp35) :=
  propLogic23 _ _ fact942 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact944 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact945 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact946 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact966 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact947 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact948 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact958 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact949 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact982 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact950 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact983 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact951 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic37 _ _ _ Shared02.fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact952 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic54 _ _ _ Shared03.fact972 Shared02.fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact84 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact954 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact83 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact955 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact956 : ¬(CompactSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact957 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact958 : ¬(PrespectralSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact959 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic54 _ _ _ Shared03.fact1073 Shared02.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact960 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact961 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact962 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared03.fact960 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact963 : ¬(Countable (sp49)) :=
  propLogic37 _ _ _ Shared02.fact74 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact964 : FirstCountableTopology (sp49) :=
  propLogic54 _ _ _ Shared03.fact962 Shared02.fact115 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact965 : SecondCountableTopology (sp49) :=
  propLogic54 _ _ _ Shared03.fact977 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact966 : ¬(BaireSpace (sp49)) :=
  propLogic37 _ _ _ Shared02.fact926 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact967 : T0Space (sp49) :=
  propLogic54 _ _ _ Shared03.fact981 Shared02.fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact968 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact969 : ¬(T1Space (sp46)) :=
  propLogic28 _ _ _ Shared02.fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact970 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic28 _ _ _ Shared02.fact444 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact971 : ¬(T2Space (sp46)) :=
  propLogic28 _ _ _ Shared02.fact450 («conditional_rule.sum-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact972 : TopologyByExample.DSpace (sp46) :=
  propLogic54 _ _ _ Shared03.fact931 Shared02.fact108 («conditional_rule.sum-d-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact973 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic54 _ _ _ Shared03.fact933 Shared02.fact107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact974 : TopologyByExample.SoberSpace (sp46) :=
  propLogic54 _ _ _ Shared03.fact932 Shared02.fact106 («conditional_rule.sum-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact975 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic37 _ _ _ Shared02.fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact976 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic18 _ _ _ Shared03.fact930 Shared03.fact931 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact977 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic54 _ _ _ fact976 Shared02.fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact978 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact84 («conditional_rule.sum-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact979 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact83 («conditional_rule.sum-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact980 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact981 : ¬(CompactSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact982 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact983 : ¬(PrespectralSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact984 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact938 («conditional_rule.sum-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic28 _ _ _ Shared02.fact445 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact986 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic28 _ _ _ Shared02.fact453 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact987 : ¬(Finite (sp46)) :=
  propLogic28 _ _ _ Shared02.fact442 («conditional_rule.sum-finite» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact988 : ¬(Countable (sp46)) :=
  propLogic37 _ _ _ Shared02.fact74 («conditional_rule.sum-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact989 : FirstCountableTopology (sp46) :=
  propLogic54 _ _ _ Shared03.fact963 Shared02.fact115 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact990 : SecondCountableTopology (sp46) :=
  propLogic54 _ _ _ Shared03.fact978 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact991 : ¬(BaireSpace (sp46)) :=
  propLogic37 _ _ _ Shared02.fact926 («conditional_rule.sum-baire» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact992 : T0Space (sp46) :=
  propLogic54 _ _ _ Shared03.fact985 Shared02.fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact993 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact274 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact994 : ¬(T1Space (sp48)) :=
  propLogic28 _ _ _ Shared03.fact276 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact996 : ¬(T2Space (sp48)) :=
  propLogic28 _ _ _ Shared03.fact277 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact997 : TopologyByExample.DSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact263 Shared02.fact108 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact998 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact265 Shared02.fact107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact999 : TopologyByExample.SoberSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact264 Shared02.fact106 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic28 _ _ _ Shared03.fact259 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1001 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact272 Shared02.fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact84 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact83 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1005 : ¬(CompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1006 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1007 : ¬(PrespectralSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1008 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact268 Shared02.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact279 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1011 : ¬(Finite (sp48)) :=
  propLogic28 _ _ _ Shared03.fact270 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1012 : ¬(Countable (sp48)) :=
  propLogic28 _ _ _ Shared03.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1013 : ¬(FirstCountableTopology (sp48)) :=
  propLogic28 _ _ _ Shared03.fact258 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1014 : ¬(SecondCountableTopology (sp48)) :=
  propLogic28 _ _ _ Shared03.fact273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1015 : ¬(BaireSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact926 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1016 : T0Space (sp48) :=
  propLogic54 _ _ _ Shared03.fact275 Shared02.fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1017 : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact1018 : TopologyByExample.TDSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic5 _ _ fact1017 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1019 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic54 _ _ _ Shared01.fact339 fact1018 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1020 : TopologyByExample.TDSpace (sp13) :=
  propLogic9 _ _ _ fact1019 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1021 : T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic54 _ _ _ Shared02.fact811 fact1017 («conditional_rule.sum-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1022 : T1Space (sp13) :=
  propLogic9 _ _ _ fact1021 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1023 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h2317 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2317
  have h2318 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2317
    exact (inferInstance))
  let : Nonempty Bool := h2318
  have h2316 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h2317
    let h_nonempty := h2318
    exact (inferInstance))
  exact h2316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1024 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := by
  have h2319 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1023
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h2319
  have h2315 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := inferInstance
  exact h2315
private theorem fact1025 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2320 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2321 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared03.fact475 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1026 : ¬(T2Space (sp13)) :=
  have _h2324 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2325 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact492 («conditional_rule.product-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1027 : TopologyByExample.DSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic5 _ _ fact1017 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1028 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic54 _ _ _ Shared02.fact812 fact1027 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1029 : TopologyByExample.DSpace (sp13) :=
  propLogic9 _ _ _ fact1028 Shared03.fact762 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1030 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  have _h2334 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2335 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic62 _ _ _ _ _ Shared03.fact474 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1031 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  have _h2338 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2339 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact482 («conditional_rule.product-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1032 : ¬(AlexandrovDiscrete (sp13)) :=
  have _h2342 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2343 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact450 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1033 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  have _h2346 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2347 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic62 _ _ _ _ _ Shared03.fact478 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1034 : ¬(TopologyByExample.BSpace (sp13)) :=
  have _h2350 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2351 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact454 («conditional_rule.product-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1035 : ¬(TopologyByExample.CSpace (sp13)) :=
  have _h2354 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2355 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact453 («conditional_rule.product-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1036 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact1037 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic54 _ _ _ Shared02.fact809 fact1036 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1038 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic9 _ _ _ fact1037 Shared03.fact466 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1039 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1040 : ¬(CompactSpace (sp13)) :=
  have _h2364 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1039 («conditional_rule.product-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1041 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) := TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
private theorem fact1042 : ¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic37 _ _ _ fact1041 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp13)) :=
  have _h2370 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2371 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic58 _ _ _ fact1042 («conditional_rule.product-locally-compact-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1044 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact333 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1045 : ¬(PrespectralSpace (sp13)) :=
  have _h2376 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2377 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1044 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1046 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact341 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1047 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  have _h2382 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2383 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic75 _ _ _ _ _ fact1046 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1048 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact352 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  have _h2388 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2389 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1048 («conditional_rule.product-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2392 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2393 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact496 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1051 : ¬(Finite (sp13)) :=
  have _h2396 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2397 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact471 («conditional_rule.product-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1052 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact350 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1053 : ¬(Countable (sp13)) :=
  have _h2402 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2403 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1052 («conditional_rule.product-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1054 : ¬(FirstCountableTopology (sp13)) :=
  have _h2406 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  propLogic20 _ _ Shared03.fact449 («conditional_rule.product-first-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1055 : ¬(SecondCountableTopology (sp13)) :=
  have _h2409 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  propLogic20 _ _ Shared03.fact480 («conditional_rule.product-second-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1056 : ¬(BaireSpace (sp13)) :=
  have _h2412 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1024
  have _h2413 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic65 _ _ _ _ _ _ _ Shared03.fact456 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1057 : T0Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic5 _ _ fact1017 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1058 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic54 _ _ _ Shared02.fact814 fact1057 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1059 : T0Space (sp13) :=
  propLogic9 _ _ _ fact1058 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1060 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1061 : ¬(T1Space (sp3)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1062 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1063 : ¬(T2Space (sp3)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1064 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1057 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1068 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1066 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1065 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1068 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact1062 Shared00.fact111 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1070 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1071 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1072 : ¬(CompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1073 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1074 : ¬(PrespectralSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1075 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1056 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1078 : ¬(Finite (sp3)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1079 : ¬(Countable (sp3)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1080 : FirstCountableTopology (sp3) :=
  propLogic54 _ _ _ Shared03.fact1059 fact940 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1081 : ¬(SecondCountableTopology (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1064 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1082 : BaireSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact1055 Shared00.fact89 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1083 : T0Space (sp3) :=
  propLogic54 _ _ _ Shared03.fact1067 Shared00.fact115 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1084 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic28 _ _ _ fact944 («conditional_rule.sum-t-d» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1085 : ¬(T1Space (sp28)) :=
  propLogic37 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1087 : ¬(T2Space (sp28)) :=
  propLogic37 _ _ _ Shared03.fact420 («conditional_rule.sum-t2» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1088 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic28 _ _ _ fact948 («conditional_rule.sum-d-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic28 _ _ _ fact949 («conditional_rule.sum-well-filtered» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic28 _ _ _ fact950 («conditional_rule.sum-sober» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic28 _ _ _ fact951 («conditional_rule.sum-alexandrov» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1092 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic54 _ _ _ fact952 Shared03.fact414 («conditional_rule.sum-scott» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic28 _ _ _ fact953 («conditional_rule.sum-b-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic28 _ _ _ fact954 («conditional_rule.sum-c-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1095 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic28 _ _ _ fact955 («conditional_rule.sum-core-compact» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1096 : ¬(CompactSpace (sp28)) :=
  propLogic28 _ _ _ fact956 («conditional_rule.sum-compact» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1097 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic28 _ _ _ fact957 («conditional_rule.sum-locally-compact» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1098 : ¬(PrespectralSpace (sp28)) :=
  propLogic28 _ _ _ fact958 («conditional_rule.sum-compact-open-basis» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1099 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact398 («conditional_rule.sum-coherent» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1102 : ¬(Finite (sp28)) :=
  propLogic37 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1103 : ¬(Countable (sp28)) :=
  propLogic28 _ _ _ fact963 («conditional_rule.sum-countable» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1104 : FirstCountableTopology (sp28) :=
  propLogic54 _ _ _ fact964 Shared03.fact407 («conditional_rule.sum-first-countable» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1105 : SecondCountableTopology (sp28) :=
  propLogic54 _ _ _ fact965 Shared03.fact415 («conditional_rule.sum-second-countable» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1106 : ¬(BaireSpace (sp28)) :=
  propLogic28 _ _ _ fact966 («conditional_rule.sum-baire» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1107 : T0Space (sp28) :=
  propLogic54 _ _ _ fact967 Shared03.fact417 («conditional_rule.sum-t0» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1108 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1109 : ¬(T1Space (sp1)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1111 : ¬(T2Space (sp1)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1112 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1266 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1113 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1299 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1114 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1293 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1115 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1116 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact1281 Shared00.fact111 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1119 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1120 : ¬(CompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1121 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1122 : ¬(PrespectralSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1123 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1263 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1126 : ¬(Finite (sp1)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1127 : ¬(Countable (sp1)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1128 : FirstCountableTopology (sp1) :=
  propLogic54 _ _ _ Shared01.fact1272 fact940 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1129 : SecondCountableTopology (sp1) :=
  propLogic54 _ _ _ Shared01.fact1288 fact941 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1130 : BaireSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact1260 Shared00.fact89 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1131 : T0Space (sp1) :=
  propLogic54 _ _ _ Shared01.fact1297 Shared00.fact115 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp53)))
private theorem fact1132 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1133 : ¬(T1Space (sp8)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1134 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1135 : ¬(T2Space (sp8)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1136 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1209 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1229 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1223 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1140 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic54 _ _ _ Shared00.fact1219 Shared00.fact111 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1143 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1144 : ¬(CompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1145 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1146 : ¬(PrespectralSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic54 _ _ _ Shared00.fact1207 fact939 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1150 : ¬(Finite (sp8)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1151 : ¬(Countable (sp8)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1152 : FirstCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared00.fact1215 fact940 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1153 : ¬(SecondCountableTopology (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1221 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1154 : BaireSpace (sp8) :=
  propLogic54 _ _ _ Shared00.fact1199 Shared00.fact89 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1155 : T0Space (sp8) :=
  propLogic54 _ _ _ Shared00.fact1227 Shared00.fact115 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1156 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1157 : ¬(T1Space (sp6)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1158 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1159 : ¬(T2Space (sp6)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1160 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic28 _ _ _ Shared02.fact1161 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1161 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic28 _ _ _ Shared02.fact1174 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1162 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic28 _ _ _ Shared02.fact1170 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1164 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact1166 Shared00.fact111 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1167 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1168 : ¬(CompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1169 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1170 : ¬(PrespectralSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1171 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact1159 fact939 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1174 : ¬(Finite (sp6)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1175 : ¬(Countable (sp6)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1176 : FirstCountableTopology (sp6) :=
  propLogic54 _ _ _ Shared02.fact1163 fact940 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1177 : SecondCountableTopology (sp6) :=
  propLogic54 _ _ _ Shared02.fact1168 fact941 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1178 : BaireSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact1155 Shared00.fact89 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1179 : T0Space (sp6) :=
  propLogic54 _ _ _ Shared02.fact1172 Shared00.fact115 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp53)))
private theorem fact1180 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1181 : ¬(T1Space (sp5)) :=
  propLogic37 _ _ _ Shared00.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic37 _ _ _ Shared00.fact508 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1183 : ¬(T2Space (sp5)) :=
  propLogic37 _ _ _ Shared00.fact516 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1184 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact474 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1185 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1186 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact518 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1187 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic37 _ _ _ Shared02.fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1188 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic54 _ _ _ Shared01.fact506 Shared02.fact131 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact85 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1191 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact101 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1192 : CompactSpace (sp5) :=
  propLogic54 _ _ _ Shared01.fact471 Shared02.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1193 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1194 : ¬(PrespectralSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1195 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact470 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1196 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic37 _ _ _ Shared00.fact519 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1198 : ¬(Finite (sp5)) :=
  propLogic37 _ _ _ Shared02.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1199 : ¬(Countable (sp5)) :=
  propLogic37 _ _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1200 : FirstCountableTopology (sp5) :=
  propLogic54 _ _ _ Shared01.fact487 Shared02.fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1201 : ¬(SecondCountableTopology (sp5)) :=
  propLogic28 _ _ _ Shared01.fact513 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1202 : ¬(BaireSpace (sp5)) :=
  propLogic37 _ _ _ Shared00.fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1203 : T0Space (sp5) :=
  propLogic54 _ _ _ Shared01.fact526 Shared02.fact135 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp55)))
private theorem fact1204 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1205 : ¬(T1Space (sp9)) :=
  propLogic37 _ _ _ Shared00.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact508 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1207 : ¬(T2Space (sp9)) :=
  propLogic37 _ _ _ Shared00.fact516 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1208 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact526 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1209 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact558 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1210 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic37 _ _ _ Shared02.fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1212 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic54 _ _ _ Shared00.fact543 Shared02.fact131 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact85 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1215 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact101 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1216 : CompactSpace (sp9) :=
  propLogic54 _ _ _ Shared00.fact523 Shared02.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1217 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1218 : ¬(PrespectralSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1219 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact522 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1220 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1221 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact519 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1222 : ¬(Finite (sp9)) :=
  propLogic37 _ _ _ Shared02.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1223 : ¬(Countable (sp9)) :=
  propLogic37 _ _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1224 : FirstCountableTopology (sp9) :=
  propLogic54 _ _ _ Shared00.fact534 Shared02.fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1225 : SecondCountableTopology (sp9) :=
  propLogic54 _ _ _ Shared00.fact547 fact942 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1226 : ¬(BaireSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1227 : T0Space (sp9) :=
  propLogic54 _ _ _ Shared00.fact556 Shared02.fact135 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1228 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact125 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1229 : ¬(T1Space (sp2)) :=
  propLogic37 _ _ _ Shared02.fact126 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact128 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1231 : ¬(T2Space (sp2)) :=
  propLogic37 _ _ _ Shared02.fact137 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1232 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact1243 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1233 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact1261 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1234 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact1256 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1235 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic37 _ _ _ Shared02.fact77 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1236 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic54 _ _ _ Shared00.fact1251 Shared02.fact132 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1237 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact86 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1238 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact89 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1239 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact102 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1240 : CompactSpace (sp2) :=
  propLogic54 _ _ _ Shared00.fact1241 Shared02.fact95 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1241 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact130 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1242 : ¬(PrespectralSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact98 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1243 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact1236 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1244 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact120 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1245 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact140 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1246 : ¬(Finite (sp2)) :=
  propLogic37 _ _ _ Shared02.fact114 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1247 : ¬(Countable (sp2)) :=
  propLogic37 _ _ _ Shared02.fact104 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1248 : FirstCountableTopology (sp2) :=
  propLogic54 _ _ _ Shared00.fact1246 Shared02.fact117 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1249 : SecondCountableTopology (sp2) :=
  propLogic54 _ _ _ Shared00.fact1254 fact943 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1250 : BaireSpace (sp2) :=
  propLogic54 _ _ _ Shared00.fact1233 Shared02.fact87 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1251 : T0Space (sp2) :=
  propLogic54 _ _ _ Shared00.fact1259 Shared02.fact136 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp35)))
private theorem fact1252 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1253 : ¬(T1Space (sp4)) :=
  propLogic37 _ _ _ Shared00.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1254 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact508 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1255 : ¬(T2Space (sp4)) :=
  propLogic37 _ _ _ Shared00.fact516 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1256 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact342 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1257 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact392 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1258 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic37 _ _ _ Shared02.fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1260 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact367 Shared02.fact131 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1261 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact85 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1262 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1263 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact101 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1264 : CompactSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact338 Shared02.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1265 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1266 : ¬(PrespectralSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1267 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic54 _ _ _ Shared03.fact337 Shared02.fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1268 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1269 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact519 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1270 : ¬(Finite (sp4)) :=
  propLogic37 _ _ _ Shared02.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1271 : ¬(Countable (sp4)) :=
  propLogic37 _ _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1272 : FirstCountableTopology (sp4) :=
  propLogic54 _ _ _ Shared03.fact355 Shared02.fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1273 : ¬(SecondCountableTopology (sp4)) :=
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1274 : ¬(BaireSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1275 : T0Space (sp4) :=
  propLogic54 _ _ _ Shared03.fact389 Shared02.fact135 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp55)))
private theorem fact1276 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1277 : ¬(T1Space (sp12)) :=
  propLogic37 _ _ _ Shared00.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1278 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic37 _ _ _ Shared00.fact508 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1279 : ¬(T2Space (sp12)) :=
  propLogic37 _ _ _ Shared00.fact516 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1280 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact537 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1281 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact559 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1282 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact554 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic37 _ _ _ Shared02.fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1284 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact547 Shared02.fact131 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1285 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact85 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1286 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1287 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact101 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1288 : CompactSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact534 Shared02.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1289 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1290 : ¬(PrespectralSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1291 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic54 _ _ _ Shared02.fact533 Shared02.fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic37 _ _ _ Shared00.fact519 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1294 : ¬(Finite (sp12)) :=
  propLogic37 _ _ _ Shared02.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1295 : ¬(Countable (sp12)) :=
  propLogic37 _ _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1296 : FirstCountableTopology (sp12) :=
  propLogic54 _ _ _ Shared02.fact543 Shared02.fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1297 : SecondCountableTopology (sp12) :=
  propLogic54 _ _ _ Shared02.fact549 fact942 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1298 : ¬(BaireSpace (sp12)) :=
  propLogic37 _ _ _ Shared00.fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1299 : T0Space (sp12) :=
  propLogic54 _ _ _ Shared02.fact557 Shared02.fact135 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp55)))
private theorem fact1300 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact125 («conditional_rule.sum-t-d» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1301 : ¬(T1Space (sp7)) :=
  propLogic37 _ _ _ Shared02.fact126 («conditional_rule.sum-t1» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact128 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1303 : ¬(T2Space (sp7)) :=
  propLogic37 _ _ _ Shared02.fact137 («conditional_rule.sum-t2» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1304 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact1312 («conditional_rule.sum-d-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1305 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact1324 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1306 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact1320 («conditional_rule.sum-sober» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1307 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic37 _ _ _ Shared02.fact77 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1308 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact1316 Shared02.fact132 («conditional_rule.sum-scott» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1309 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact86 («conditional_rule.sum-b-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1310 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact89 («conditional_rule.sum-c-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1311 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact102 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1312 : CompactSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact1310 Shared02.fact95 («conditional_rule.sum-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1313 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact130 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1314 : ¬(PrespectralSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact98 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1315 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact1305 Shared02.fact93 («conditional_rule.sum-coherent» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1316 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact120 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact140 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1318 : ¬(Finite (sp7)) :=
  propLogic37 _ _ _ Shared02.fact114 («conditional_rule.sum-finite» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1319 : ¬(Countable (sp7)) :=
  propLogic37 _ _ _ Shared02.fact104 («conditional_rule.sum-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1320 : FirstCountableTopology (sp7) :=
  propLogic54 _ _ _ Shared01.fact1314 Shared02.fact117 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1321 : SecondCountableTopology (sp7) :=
  propLogic54 _ _ _ Shared01.fact1318 fact943 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1322 : BaireSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact1301 Shared02.fact87 («conditional_rule.sum-baire» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1323 : T0Space (sp7) :=
  propLogic54 _ _ _ Shared01.fact1322 Shared02.fact136 («conditional_rule.sum-t0» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp35)))
private theorem fact1324 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact1184 («conditional_rule.sum-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1325 : ¬(T1Space (sp0)) :=
  propLogic53 _ _ _ Shared00.fact1189 («conditional_rule.sum-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1326 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic52 _ _ _ fact1025 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1327 : ¬(T2Space (sp0)) :=
  propLogic52 _ _ _ fact1026 («conditional_rule.sum-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1328 : TopologyByExample.DSpace (sp0) :=
  propLogic55 _ _ _ Shared00.fact1183 fact1029 («conditional_rule.sum-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1329 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic52 _ _ _ fact1030 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1330 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic52 _ _ _ fact1031 («conditional_rule.sum-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1331 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic52 _ _ _ fact1032 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1332 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic52 _ _ _ fact1033 («conditional_rule.sum-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1333 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic52 _ _ _ fact1034 («conditional_rule.sum-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1334 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic52 _ _ _ fact1035 («conditional_rule.sum-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1335 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic55 _ _ _ Shared00.fact1179 fact1038 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1336 : ¬(CompactSpace (sp0)) :=
  propLogic52 _ _ _ fact1040 («conditional_rule.sum-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1337 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic52 _ _ _ fact1043 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1338 : ¬(PrespectralSpace (sp0)) :=
  propLogic52 _ _ _ fact1045 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic52 _ _ _ fact1047 («conditional_rule.sum-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic52 _ _ _ fact1049 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1341 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic52 _ _ _ fact1050 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1342 : ¬(Finite (sp0)) :=
  propLogic52 _ _ _ fact1051 («conditional_rule.sum-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1343 : ¬(Countable (sp0)) :=
  propLogic52 _ _ _ fact1053 («conditional_rule.sum-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1344 : ¬(FirstCountableTopology (sp0)) :=
  propLogic52 _ _ _ fact1054 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1345 : ¬(SecondCountableTopology (sp0)) :=
  propLogic52 _ _ _ fact1055 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1346 : ¬(BaireSpace (sp0)) :=
  propLogic52 _ _ _ fact1056 («conditional_rule.sum-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1347 : T0Space (sp0) :=
  propLogic55 _ _ _ Shared00.fact1187 fact1059 («conditional_rule.sum-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1348 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic28 _ _ _ fact993 («conditional_rule.sum-t-d» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1349 : ¬(T1Space (sp25)) :=
  propLogic37 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1350 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1351 : ¬(T2Space (sp25)) :=
  propLogic37 _ _ _ Shared03.fact420 («conditional_rule.sum-t2» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1352 : TopologyByExample.DSpace (sp25) :=
  propLogic54 _ _ _ fact997 Shared03.fact405 («conditional_rule.sum-d-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1353 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic54 _ _ _ fact998 Shared03.fact421 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1354 : TopologyByExample.SoberSpace (sp25) :=
  propLogic54 _ _ _ fact999 Shared03.fact416 («conditional_rule.sum-sober» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic28 _ _ _ fact1000 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1356 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic54 _ _ _ fact1001 Shared03.fact414 («conditional_rule.sum-scott» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1357 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic28 _ _ _ fact1002 («conditional_rule.sum-b-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1358 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic28 _ _ _ fact1003 («conditional_rule.sum-c-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1359 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1004 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1360 : ¬(CompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1005 («conditional_rule.sum-compact» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1361 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1006 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1362 : ¬(PrespectralSpace (sp25)) :=
  propLogic28 _ _ _ fact1007 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1363 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact398 («conditional_rule.sum-coherent» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1366 : ¬(Finite (sp25)) :=
  propLogic37 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1367 : ¬(Countable (sp25)) :=
  propLogic28 _ _ _ fact1012 («conditional_rule.sum-countable» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1368 : ¬(FirstCountableTopology (sp25)) :=
  propLogic28 _ _ _ fact1013 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1369 : ¬(SecondCountableTopology (sp25)) :=
  propLogic28 _ _ _ fact1014 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1370 : ¬(BaireSpace (sp25)) :=
  propLogic28 _ _ _ fact1015 («conditional_rule.sum-baire» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1371 : T0Space (sp25) :=
  propLogic54 _ _ _ fact1016 Shared03.fact417 («conditional_rule.sum-t0» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1372 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ _ fact968 («conditional_rule.sum-t-d» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1373 : ¬(T1Space (sp15)) :=
  propLogic37 _ _ _ Shared01.fact263 («conditional_rule.sum-t1» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1374 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic37 _ _ _ Shared01.fact243 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1375 : ¬(T2Space (sp15)) :=
  propLogic37 _ _ _ Shared01.fact265 («conditional_rule.sum-t2» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1376 : TopologyByExample.DSpace (sp15) :=
  propLogic54 _ _ _ fact972 Shared01.fact231 («conditional_rule.sum-d-space» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1377 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic54 _ _ _ fact973 Shared01.fact269 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1378 : TopologyByExample.SoberSpace (sp15) :=
  propLogic54 _ _ _ fact974 Shared01.fact255 («conditional_rule.sum-sober» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1379 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ _ fact975 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1380 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic54 _ _ _ fact977 Shared03.fact362 («conditional_rule.sum-scott» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ _ fact978 («conditional_rule.sum-b-space» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1382 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ fact979 («conditional_rule.sum-c-space» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1383 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic28 _ _ _ fact980 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1384 : ¬(CompactSpace (sp15)) :=
  propLogic28 _ _ _ fact981 («conditional_rule.sum-compact» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1385 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic28 _ _ _ fact982 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1386 : ¬(PrespectralSpace (sp15)) :=
  propLogic28 _ _ _ fact983 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1387 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ _ fact984 («conditional_rule.sum-coherent» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1388 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic37 _ _ _ Shared01.fact232 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1389 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic37 _ _ _ Shared01.fact276 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1390 : ¬(Finite (sp15)) :=
  propLogic37 _ _ _ Shared01.fact233 («conditional_rule.sum-finite» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1391 : ¬(Countable (sp15)) :=
  propLogic37 _ _ _ Shared01.fact230 («conditional_rule.sum-countable» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1392 : FirstCountableTopology (sp15) :=
  propLogic54 _ _ _ fact989 Shared03.fact348 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1393 : ¬(SecondCountableTopology (sp15)) :=
  propLogic37 _ _ _ Shared03.fact372 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1394 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ _ fact991 («conditional_rule.sum-baire» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1395 : T0Space (sp15) :=
  propLogic54 _ _ _ fact992 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp46)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1396 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1397 : ¬(T1Space (sp19)) :=
  propLogic34 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1398 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1399 : ¬(T2Space (sp19)) :=
  propLogic34 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1400 : TopologyByExample.DSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact102 Shared03.fact690 («conditional_rule.sum-d-space» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1401 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact118 Shared03.fact708 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1402 : TopologyByExample.SoberSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact112 Shared03.fact703 («conditional_rule.sum-sober» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1403 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic34 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1404 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact111 Shared03.fact698 («conditional_rule.sum-scott» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1405 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1406 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1407 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1408 : ¬(CompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1409 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1410 : ¬(PrespectralSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1411 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic29 _ _ _ Shared03.fact678 («conditional_rule.sum-coherent» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1412 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1413 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1414 : ¬(Finite (sp19)) :=
  propLogic34 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1415 : ¬(Countable (sp19)) :=
  propLogic34 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1416 : FirstCountableTopology (sp19) :=
  propLogic32 _ _ _ fact940 Shared03.fact693 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1417 : ¬(SecondCountableTopology (sp19)) :=
  propLogic29 _ _ _ Shared03.fact701 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1418 : BaireSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact89 Shared03.fact675 («conditional_rule.sum-baire» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1419 : T0Space (sp19) :=
  propLogic32 _ _ _ Shared00.fact115 Shared03.fact705 («conditional_rule.sum-t0» (X := (sp53)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1420 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1421 : ¬(T1Space (sp33)) :=
  propLogic28 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1422 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1423 : ¬(T2Space (sp33)) :=
  propLogic28 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1424 : TopologyByExample.DSpace (sp33) :=
  propLogic54 _ _ _ Shared00.fact102 Shared03.fact405 («conditional_rule.sum-d-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1425 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic54 _ _ _ Shared00.fact118 Shared03.fact421 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1426 : TopologyByExample.SoberSpace (sp33) :=
  propLogic54 _ _ _ Shared00.fact112 Shared03.fact416 («conditional_rule.sum-sober» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1427 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic28 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1428 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic54 _ _ _ Shared00.fact111 Shared03.fact414 («conditional_rule.sum-scott» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1429 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1430 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1431 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1432 : ¬(CompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1433 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1434 : ¬(PrespectralSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1435 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact398 («conditional_rule.sum-coherent» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1436 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1437 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1438 : ¬(Finite (sp33)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1439 : ¬(Countable (sp33)) :=
  propLogic28 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1440 : FirstCountableTopology (sp33) :=
  propLogic54 _ _ _ fact940 Shared03.fact407 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1441 : SecondCountableTopology (sp33) :=
  propLogic54 _ _ _ fact941 Shared03.fact415 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1442 : BaireSpace (sp33) :=
  propLogic54 _ _ _ Shared00.fact89 Shared03.fact396 («conditional_rule.sum-baire» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1443 : T0Space (sp33) :=
  propLogic54 _ _ _ Shared00.fact115 Shared03.fact417 («conditional_rule.sum-t0» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1444 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1445 : ¬(T1Space (sp27)) :=
  propLogic28 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1447 : ¬(T2Space (sp27)) :=
  propLogic28 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1448 : TopologyByExample.DSpace (sp27) :=
  propLogic54 _ _ _ Shared00.fact102 Shared03.fact263 («conditional_rule.sum-d-space» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1449 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic54 _ _ _ Shared00.fact118 Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1450 : TopologyByExample.SoberSpace (sp27) :=
  propLogic54 _ _ _ Shared00.fact112 Shared03.fact264 («conditional_rule.sum-sober» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1452 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic54 _ _ _ Shared00.fact111 Shared03.fact272 («conditional_rule.sum-scott» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1455 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1456 : ¬(CompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1457 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1458 : ¬(PrespectralSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1459 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic54 _ _ _ fact939 Shared03.fact268 («conditional_rule.sum-coherent» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1462 : ¬(Finite (sp27)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1463 : ¬(Countable (sp27)) :=
  propLogic28 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1464 : ¬(FirstCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared03.fact258 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1465 : ¬(SecondCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared03.fact273 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1466 : BaireSpace (sp27) :=
  propLogic54 _ _ _ Shared00.fact89 Shared03.fact266 («conditional_rule.sum-baire» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1467 : T0Space (sp27) :=
  propLogic54 _ _ _ Shared00.fact115 Shared03.fact275 («conditional_rule.sum-t0» (X := (sp53)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1468 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1469 : ¬(T1Space (sp17)) :=
  propLogic28 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1470 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1471 : ¬(T2Space (sp17)) :=
  propLogic28 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1472 : TopologyByExample.DSpace (sp17) :=
  propLogic54 _ _ _ Shared00.fact102 Shared01.fact231 («conditional_rule.sum-d-space» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1473 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic54 _ _ _ Shared00.fact118 Shared01.fact269 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1474 : TopologyByExample.SoberSpace (sp17) :=
  propLogic54 _ _ _ Shared00.fact112 Shared01.fact255 («conditional_rule.sum-sober» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1475 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic28 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1476 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic54 _ _ _ Shared00.fact111 Shared03.fact362 («conditional_rule.sum-scott» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1477 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1478 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1479 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1480 : ¬(CompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1481 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1482 : ¬(PrespectralSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1483 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic54 _ _ _ fact939 Shared03.fact331 («conditional_rule.sum-coherent» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1486 : ¬(Finite (sp17)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1487 : ¬(Countable (sp17)) :=
  propLogic28 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1488 : FirstCountableTopology (sp17) :=
  propLogic54 _ _ _ fact940 Shared03.fact348 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1489 : ¬(SecondCountableTopology (sp17)) :=
  propLogic37 _ _ _ Shared03.fact372 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1490 : BaireSpace (sp17) :=
  propLogic54 _ _ _ Shared00.fact89 Shared01.fact212 («conditional_rule.sum-baire» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1491 : T0Space (sp17) :=
  propLogic54 _ _ _ Shared00.fact115 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp53)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1492 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact124 («conditional_rule.sum-t-d» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1493 : ¬(T1Space (sp11)) :=
  propLogic34 _ _ _ Shared00.fact515 («conditional_rule.sum-t1» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1494 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact508 («conditional_rule.sum-kc-space» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1495 : ¬(T2Space (sp11)) :=
  propLogic34 _ _ _ Shared00.fact516 («conditional_rule.sum-t2» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1496 : TopologyByExample.DSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact109 Shared00.fact868 («conditional_rule.sum-d-space» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1497 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact138 Shared00.fact879 («conditional_rule.sum-well-filtered» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1498 : TopologyByExample.SoberSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact133 Shared00.fact876 («conditional_rule.sum-sober» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1499 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic34 _ _ _ Shared02.fact76 («conditional_rule.sum-alexandrov» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1500 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact131 Shared00.fact871 («conditional_rule.sum-scott» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1501 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact85 («conditional_rule.sum-b-space» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1502 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact88 («conditional_rule.sum-c-space» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1503 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact101 («conditional_rule.sum-core-compact» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1504 : CompactSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact94 Shared00.fact866 («conditional_rule.sum-compact» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1505 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1506 : ¬(PrespectralSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact97 («conditional_rule.sum-compact-open-basis» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1507 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic29 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1508 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact119 («conditional_rule.sum-noetherian» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1509 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact519 («conditional_rule.sum-zero-dimensional» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1510 : ¬(Finite (sp11)) :=
  propLogic34 _ _ _ Shared02.fact113 («conditional_rule.sum-finite» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1511 : ¬(Countable (sp11)) :=
  propLogic34 _ _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1512 : FirstCountableTopology (sp11) :=
  propLogic32 _ _ _ Shared02.fact116 Shared00.fact870 («conditional_rule.sum-first-countable» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1513 : ¬(SecondCountableTopology (sp11)) :=
  propLogic29 _ _ _ Shared00.fact873 («conditional_rule.sum-second-countable» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1514 : ¬(BaireSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact496 («conditional_rule.sum-baire» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1515 : T0Space (sp11) :=
  propLogic32 _ _ _ Shared02.fact135 Shared00.fact878 («conditional_rule.sum-t0» (X := (sp55)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1516 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact125 («conditional_rule.sum-t-d» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1517 : ¬(T1Space (sp10)) :=
  propLogic34 _ _ _ Shared02.fact126 («conditional_rule.sum-t1» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1518 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact128 («conditional_rule.sum-kc-space» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1519 : ¬(T2Space (sp10)) :=
  propLogic34 _ _ _ Shared02.fact137 («conditional_rule.sum-t2» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1520 : TopologyByExample.DSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact110 Shared00.fact868 («conditional_rule.sum-d-space» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1521 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact139 Shared00.fact879 («conditional_rule.sum-well-filtered» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1522 : TopologyByExample.SoberSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact134 Shared00.fact876 («conditional_rule.sum-sober» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1523 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic34 _ _ _ Shared02.fact77 («conditional_rule.sum-alexandrov» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1524 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact132 Shared00.fact871 («conditional_rule.sum-scott» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1525 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact86 («conditional_rule.sum-b-space» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1526 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact89 («conditional_rule.sum-c-space» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1527 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact102 («conditional_rule.sum-core-compact» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1528 : CompactSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact95 Shared00.fact866 («conditional_rule.sum-compact» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1529 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact130 («conditional_rule.sum-locally-compact» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1530 : ¬(PrespectralSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact98 («conditional_rule.sum-compact-open-basis» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1531 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic29 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1532 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact120 («conditional_rule.sum-noetherian» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact140 («conditional_rule.sum-zero-dimensional» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1534 : ¬(Finite (sp10)) :=
  propLogic34 _ _ _ Shared02.fact114 («conditional_rule.sum-finite» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1535 : ¬(Countable (sp10)) :=
  propLogic34 _ _ _ Shared02.fact104 («conditional_rule.sum-countable» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1536 : FirstCountableTopology (sp10) :=
  propLogic32 _ _ _ Shared02.fact117 Shared00.fact870 («conditional_rule.sum-first-countable» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1537 : ¬(SecondCountableTopology (sp10)) :=
  propLogic29 _ _ _ Shared00.fact873 («conditional_rule.sum-second-countable» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1538 : BaireSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact87 Shared00.fact858 («conditional_rule.sum-baire» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1539 : T0Space (sp10) :=
  propLogic32 _ _ _ Shared02.fact136 Shared00.fact878 («conditional_rule.sum-t0» (X := (sp35)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1540 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact124 («conditional_rule.sum-t-d» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1541 : ¬(T1Space (sp34)) :=
  propLogic28 _ _ _ Shared00.fact515 («conditional_rule.sum-t1» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic28 _ _ _ Shared00.fact508 («conditional_rule.sum-kc-space» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1543 : ¬(T2Space (sp34)) :=
  propLogic28 _ _ _ Shared00.fact516 («conditional_rule.sum-t2» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1544 : TopologyByExample.DSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact109 Shared03.fact405 («conditional_rule.sum-d-space» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1545 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact138 Shared03.fact421 («conditional_rule.sum-well-filtered» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1546 : TopologyByExample.SoberSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact133 Shared03.fact416 («conditional_rule.sum-sober» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic28 _ _ _ Shared02.fact76 («conditional_rule.sum-alexandrov» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1548 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact131 Shared03.fact414 («conditional_rule.sum-scott» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact85 («conditional_rule.sum-b-space» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact88 («conditional_rule.sum-c-space» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1551 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact101 («conditional_rule.sum-core-compact» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1552 : CompactSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact94 Shared03.fact399 («conditional_rule.sum-compact» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1553 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1554 : ¬(PrespectralSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact97 («conditional_rule.sum-compact-open-basis» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1555 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact398 («conditional_rule.sum-coherent» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact119 («conditional_rule.sum-noetherian» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic28 _ _ _ Shared00.fact519 («conditional_rule.sum-zero-dimensional» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1558 : ¬(Finite (sp34)) :=
  propLogic28 _ _ _ Shared02.fact113 («conditional_rule.sum-finite» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1559 : ¬(Countable (sp34)) :=
  propLogic28 _ _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1560 : FirstCountableTopology (sp34) :=
  propLogic54 _ _ _ Shared02.fact116 Shared03.fact407 («conditional_rule.sum-first-countable» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1561 : SecondCountableTopology (sp34) :=
  propLogic54 _ _ _ fact942 Shared03.fact415 («conditional_rule.sum-second-countable» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1562 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ _ Shared00.fact496 («conditional_rule.sum-baire» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1563 : T0Space (sp34) :=
  propLogic54 _ _ _ Shared02.fact135 Shared03.fact417 («conditional_rule.sum-t0» (X := (sp55)) (Y := (TopologyByExample.PosetTwoZeros)))
-- 00001110000000000000000: sum(rationals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact10, fact12, fact14, fact16, fact17, fact18, fact19, fact21, fact22, fact24, fact26, fact28, fact29, fact31, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (112 : Nat).testBit i.val) :=
  Core.mk_realises 112 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (112 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact35, realises8⟩
-- 00000000000101000000000: sum(real-scott, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (10240 : Nat).testBit i.val) :=
  Core.mk_realises 10240 (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact48) (dec_false fact49) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact61, realises27⟩
-- 00000000000111000000000: sum(telophase, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact85, realises35⟩
-- 00001000000111000000000: sum(telophase, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14352 : Nat).testBit i.val) :=
  Core.mk_realises 14352 (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact109, realises37⟩
-- 10001000000111000000000: open-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact111, fact114, fact115, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact132, fact133, fact135, fact137, fact139, fact141, fact142, fact144, fact146, fact148, fact150, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (14353 : Nat).testBit i.val) :=
  Core.mk_realises 14353 (dec_true fact111) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_true fact132) (dec_true fact133) (dec_true fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact154, realises38⟩
-- 11001000000111000000000: product(telophase, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact110, fact155, fact156, fact157, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact158, fact134, fact136, fact138, fact140, fact159, fact143, fact145, fact147, fact149, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (14355 : Nat).testBit i.val) :=
  Core.mk_realises 14355 (dec_true fact110) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_true fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_true fact131) (dec_true fact158) (dec_true fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact159) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact153, realises39⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact183, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact207, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact231, realises68⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact232, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact232) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact257, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared03.fact651, Shared03.fact653, Shared03.fact644, Shared03.fact655, Shared03.fact640, Shared03.fact656, Shared03.fact650, Shared03.fact628, Shared03.fact647, Shared03.fact629, Shared03.fact632, Shared03.fact637, Shared03.fact635, Shared03.fact645, Shared03.fact636, Shared03.fact634, Shared03.fact633, Shared03.fact659, Shared03.fact641, Shared03.fact639, Shared03.fact642, Shared03.fact649, Shared03.fact631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared03.fact651) (dec_false Shared03.fact653) (dec_false Shared03.fact644) (dec_false Shared03.fact655) (dec_false Shared03.fact640) (dec_false Shared03.fact656) (dec_false Shared03.fact650) (dec_false Shared03.fact628) (dec_false Shared03.fact647) (dec_false Shared03.fact629) (dec_false Shared03.fact632) (dec_true Shared03.fact637) (dec_true Shared03.fact635) (dec_true Shared03.fact645) (dec_true Shared03.fact636) (dec_true Shared03.fact634) (dec_true Shared03.fact633) (dec_false Shared03.fact659) (dec_false Shared03.fact641) (dec_false Shared03.fact639) (dec_false Shared03.fact642) (dec_false Shared03.fact649) (dec_false Shared03.fact631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact652, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact756, Shared02.fact760, Shared02.fact747, Shared02.fact762, Shared02.fact739, Shared02.fact763, Shared02.fact754, Shared02.fact704, Shared02.fact751, Shared02.fact711, Shared02.fact717, Shared02.fact732, Shared02.fact724, Shared02.fact748, Shared02.fact727, Shared02.fact721, Shared02.fact720, Shared02.fact767, Shared02.fact743, Shared02.fact734, Shared02.fact745, Shared02.fact753, Shared02.fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared02.fact756) (dec_false Shared02.fact760) (dec_false Shared02.fact747) (dec_false Shared02.fact762) (dec_true Shared02.fact739) (dec_false Shared02.fact763) (dec_false Shared02.fact754) (dec_false Shared02.fact704) (dec_false Shared02.fact751) (dec_false Shared02.fact711) (dec_false Shared02.fact717) (dec_true Shared02.fact732) (dec_true Shared02.fact724) (dec_true Shared02.fact748) (dec_true Shared02.fact727) (dec_true Shared02.fact721) (dec_true Shared02.fact720) (dec_false Shared02.fact767) (dec_false Shared02.fact743) (dec_false Shared02.fact734) (dec_false Shared02.fact745) (dec_false Shared02.fact753) (dec_false Shared02.fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact758, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact258, fact259, fact260, fact261, fact266, fact274, fact275, fact276, fact280, fact282, fact284, fact291, fact296, fact298, fact304, fact306, fact308, fact309, fact310, fact312, fact315, fact321, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact266) (dec_true fact274) (dec_true fact275) (dec_false fact276) (dec_false fact280) (dec_false fact282) (dec_false fact284) (dec_false fact291) (dec_false fact296) (dec_false fact298) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_true fact315) (dec_false fact321) (dec_false fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact328, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact330, fact332, fact333, fact334, fact335, fact337, fact336, fact341, fact343, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact359, fact360, fact361, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact330) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_true fact337) (dec_true fact336) (dec_false fact341) (dec_false fact343) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact363, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact364, fact365, fact366, fact367, fact265, fact273, fact272, fact368, fact279, fact281, fact283, fact290, fact295, fact297, fact303, fact305, fact307, fact369, fact370, fact311, fact314, fact320, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_true fact265) (dec_true fact273) (dec_true fact272) (dec_false fact368) (dec_false fact279) (dec_false fact281) (dec_false fact283) (dec_false fact290) (dec_false fact295) (dec_false fact297) (dec_false fact303) (dec_false fact305) (dec_false fact307) (dec_false fact369) (dec_false fact370) (dec_false fact311) (dec_true fact314) (dec_false fact320) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact327, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact371, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact371) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact396, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact397, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact397) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact421, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact422, fact423, fact424, fact425, fact426, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact439, fact441, fact442, fact443, fact444, fact445, fact446, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_true fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact439) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact448, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact468, fact472, fact473, fact474, fact475, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact468) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact477, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact329, fact263, fact299, fact270, fact264, fact427, fact271, fact340, fact342, fact345, fact344, fact289, fact294, fact288, fact302, fact438, fact440, fact301, fact471, fact358, fact313, fact319, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact329) (dec_true fact263) (dec_true fact299) (dec_true fact270) (dec_true fact264) (dec_true fact427) (dec_true fact271) (dec_false fact340) (dec_false fact342) (dec_false fact345) (dec_false fact344) (dec_false fact289) (dec_false fact294) (dec_false fact288) (dec_false fact302) (dec_true fact438) (dec_false fact440) (dec_false fact301) (dec_false fact471) (dec_false fact358) (dec_true fact313) (dec_false fact319) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact326, realises270⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact478, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_true fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact502, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact526, realises277⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact527, fact528, fact529, fact530, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact541, fact543, fact545, fact547, fact549, fact551, fact552, fact553, fact555, fact557, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact541) (dec_false fact543) (dec_false fact545) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact555) (dec_true fact557) (dec_true fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact562, realises325⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact563, fact564, fact565, fact566, fact531, fact568, fact567, fact569, fact570, fact571, fact572, fact540, fact542, fact544, fact546, fact548, fact550, fact573, fact574, fact554, fact556, fact558, fact575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_true fact531) (dec_true fact568) (dec_true fact567) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact540) (dec_false fact542) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_false fact550) (dec_false fact573) (dec_false fact574) (dec_false fact554) (dec_true fact556) (dec_true fact558) (dec_false fact575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact561, realises330⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact576, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact576) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_true fact599) (dec_false fact600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact601, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact603, fact605, fact606, fact607, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact628, fact629, fact631, fact633, fact635, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact603) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact617) (dec_true fact619) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact631) (dec_true fact633) (dec_true fact635) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact638, realises335⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact602, fact604, fact639, fact640, fact608, fact641, fact642, fact643, fact644, fact645, fact646, fact616, fact618, fact620, fact622, fact624, fact626, fact647, fact648, fact630, fact632, fact634, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact602) (dec_false fact604) (dec_false fact639) (dec_false fact640) (dec_true fact608) (dec_true fact641) (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact616) (dec_true fact618) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact647) (dec_false fact648) (dec_false fact630) (dec_true fact632) (dec_true fact634) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact637, realises337⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact899, Shared02.fact902, Shared02.fact891, Shared02.fact904, Shared02.fact884, Shared02.fact905, Shared02.fact898, Shared02.fact864, Shared02.fact896, Shared02.fact865, Shared02.fact870, Shared02.fact878, Shared02.fact874, Shared02.fact892, Shared02.fact875, Shared02.fact872, Shared02.fact894, Shared02.fact908, Shared02.fact886, Shared02.fact883, Shared02.fact889, Shared02.fact897, Shared02.fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared02.fact899) (dec_false Shared02.fact902) (dec_false Shared02.fact891) (dec_false Shared02.fact904) (dec_false Shared02.fact884) (dec_false Shared02.fact905) (dec_false Shared02.fact898) (dec_false Shared02.fact864) (dec_false Shared02.fact896) (dec_false Shared02.fact865) (dec_false Shared02.fact870) (dec_true Shared02.fact878) (dec_true Shared02.fact874) (dec_true Shared02.fact892) (dec_false Shared02.fact875) (dec_false Shared02.fact872) (dec_false Shared02.fact894) (dec_false Shared02.fact908) (dec_false Shared02.fact886) (dec_false Shared02.fact883) (dec_true Shared02.fact889) (dec_true Shared02.fact897) (dec_false Shared02.fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact901, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_true fact671) (dec_false fact672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact673, realises349⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact674, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact674) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact699, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact723, realises539⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact747, realises542⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact920, Shared02.fact922, Shared02.fact917, Shared02.fact924, Shared02.fact914, Shared02.fact925, Shared02.fact919, fact9, fact11, fact13, fact15, fact47, fact748, fact50, fact20, Shared02.fact911, fact23, fact25, fact27, Shared02.fact912, fact30, fact32, Shared02.fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared02.fact920) (dec_false Shared02.fact922) (dec_false Shared02.fact917) (dec_false Shared02.fact924) (dec_true Shared02.fact914) (dec_true Shared02.fact925) (dec_true Shared02.fact919) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact748) (dec_true fact50) (dec_false fact20) (dec_false Shared02.fact911) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared02.fact912) (dec_false fact30) (dec_false fact32) (dec_true Shared02.fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact921, realises544⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact772, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared01.fact929, Shared01.fact931, Shared01.fact925, Shared01.fact933, Shared01.fact921, Shared01.fact934, Shared01.fact928, fact774, fact775, fact776, fact777, Shared01.fact920, fact778, Shared01.fact926, Shared01.fact919, Shared01.fact918, fact779, Shared01.fact938, fact780, fact781, Shared01.fact923, fact782, Shared01.fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared01.fact929) (dec_false Shared01.fact931) (dec_false Shared01.fact925) (dec_false Shared01.fact933) (dec_true Shared01.fact921) (dec_true Shared01.fact934) (dec_true Shared01.fact928) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true Shared01.fact920) (dec_true fact778) (dec_true Shared01.fact926) (dec_true Shared01.fact919) (dec_false Shared01.fact918) (dec_false fact779) (dec_false Shared01.fact938) (dec_false fact780) (dec_false fact781) (dec_false Shared01.fact923) (dec_false fact782) (dec_true Shared01.fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared01.fact930, realises570⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact554, Shared03.fact557, Shared03.fact548, Shared03.fact558, Shared03.fact545, Shared03.fact559, Shared03.fact552, Shared03.fact526, Shared03.fact550, Shared03.fact529, Shared03.fact536, Shared03.fact543, Shared03.fact540, Shared03.fact549, Shared03.fact541, Shared03.fact538, Shared03.fact537, Shared03.fact560, Shared03.fact546, Shared03.fact544, Shared03.fact547, Shared03.fact551, Shared03.fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared03.fact554) (dec_false Shared03.fact557) (dec_false Shared03.fact548) (dec_false Shared03.fact558) (dec_false Shared03.fact545) (dec_false Shared03.fact559) (dec_false Shared03.fact552) (dec_false Shared03.fact526) (dec_false Shared03.fact550) (dec_false Shared03.fact529) (dec_false Shared03.fact536) (dec_true Shared03.fact543) (dec_true Shared03.fact540) (dec_true Shared03.fact549) (dec_true Shared03.fact541) (dec_true Shared03.fact538) (dec_true Shared03.fact537) (dec_false Shared03.fact560) (dec_false Shared03.fact546) (dec_false Shared03.fact544) (dec_false Shared03.fact547) (dec_false Shared03.fact551) (dec_true Shared03.fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact556, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact553, Shared02.fact759, Shared02.fact916, Shared02.fact923, Shared02.fact738, Shared03.fact534, Shared03.fact533, Shared03.fact524, Shared03.fact646, Shared03.fact528, Shared03.fact527, Shared03.fact542, Shared03.fact539, Shared03.fact532, Shared03.fact531, Shared02.fact937, Shared03.fact530, Shared02.fact940, Shared02.fact915, Shared03.fact638, Shared03.fact523, Shared03.fact648, Shared02.fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact553) (dec_false Shared02.fact759) (dec_false Shared02.fact916) (dec_false Shared02.fact923) (dec_true Shared02.fact738) (dec_true Shared03.fact534) (dec_true Shared03.fact533) (dec_false Shared03.fact524) (dec_false Shared03.fact646) (dec_false Shared03.fact528) (dec_false Shared03.fact527) (dec_true Shared03.fact542) (dec_true Shared03.fact539) (dec_true Shared03.fact532) (dec_true Shared03.fact531) (dec_true Shared02.fact937) (dec_true Shared03.fact530) (dec_false Shared02.fact940) (dec_false Shared02.fact915) (dec_false Shared03.fact638) (dec_false Shared03.fact523) (dec_false Shared03.fact648) (dec_true Shared02.fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact555, realises664⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact806, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact807, fact808, fact810, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact809, fact826, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact807) (dec_false fact808) (dec_false fact810) (dec_false fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact809) (dec_false fact826) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_true fact833) (dec_true fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact835, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact836, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact836) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact861, realises899⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact862, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact862) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_true fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact887, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact888, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact888) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_true fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact912, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.fact982, Shared01.fact985, Shared01.fact973, Shared01.fact987, Shared01.fact967, Shared01.fact988, Shared01.fact981, Shared01.fact940, Shared01.fact978, Shared01.fact943, Shared01.fact952, Shared01.fact960, Shared01.fact956, Shared01.fact974, Shared01.fact957, Shared01.fact954, Shared01.fact976, Shared01.fact991, Shared01.fact968, Shared01.fact965, Shared01.fact971, Shared01.fact979, Shared01.fact947⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared01.fact982) (dec_false Shared01.fact985) (dec_false Shared01.fact973) (dec_false Shared01.fact987) (dec_true Shared01.fact967) (dec_true Shared01.fact988) (dec_true Shared01.fact981) (dec_false Shared01.fact940) (dec_false Shared01.fact978) (dec_false Shared01.fact943) (dec_false Shared01.fact952) (dec_true Shared01.fact960) (dec_true Shared01.fact956) (dec_true Shared01.fact974) (dec_false Shared01.fact957) (dec_false Shared01.fact954) (dec_false Shared01.fact976) (dec_false Shared01.fact991) (dec_false Shared01.fact968) (dec_false Shared01.fact965) (dec_true Shared01.fact971) (dec_true Shared01.fact979) (dec_true Shared01.fact947)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact984, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact933, fact934, fact935, fact936, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924) (dec_true fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_true fact936) (dec_true fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact938, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared02.fact868, Shared02.fact867, Shared00.fact1275, Shared00.fact1278, Shared02.fact913, Shared00.fact1279, Shared02.fact918, Shared02.fact862, Shared02.fact895, Shared02.fact861, Shared02.fact869, Shared02.fact877, Shared02.fact873, Shared02.fact876, Shared02.fact860, Shared02.fact871, Shared02.fact893, Shared00.fact1280, fact932, Shared02.fact882, Shared02.fact888, Shared02.fact887, Shared02.fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared02.fact868) (dec_true Shared02.fact867) (dec_false Shared00.fact1275) (dec_false Shared00.fact1278) (dec_true Shared02.fact913) (dec_true Shared00.fact1279) (dec_true Shared02.fact918) (dec_false Shared02.fact862) (dec_false Shared02.fact895) (dec_false Shared02.fact861) (dec_false Shared02.fact869) (dec_true Shared02.fact877) (dec_true Shared02.fact873) (dec_true Shared02.fact876) (dec_false Shared02.fact860) (dec_false Shared02.fact871) (dec_false Shared02.fact893) (dec_false Shared00.fact1280) (dec_false fact932) (dec_false Shared02.fact882) (dec_true Shared02.fact888) (dec_true Shared02.fact887) (dec_true Shared02.fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared02.fact900, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared02.fact123, Shared02.fact927, Shared02.fact929, Shared02.fact930, Shared02.fact108, Shared02.fact107, Shared02.fact106, Shared02.fact75, Shared02.fact122, Shared02.fact84, Shared02.fact83, Shared02.fact81, Shared02.fact111, Shared02.fact82, Shared02.fact96, Shared02.fact91, Shared02.fact118, Shared02.fact932, Shared02.fact112, Shared02.fact74, Shared02.fact115, Shared02.fact73, Shared02.fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false Shared02.fact123) (dec_false Shared02.fact927) (dec_false Shared02.fact929) (dec_false Shared02.fact930) (dec_true Shared02.fact108) (dec_true Shared02.fact107) (dec_true Shared02.fact106) (dec_false Shared02.fact75) (dec_true Shared02.fact122) (dec_false Shared02.fact84) (dec_false Shared02.fact83) (dec_false Shared02.fact81) (dec_false Shared02.fact111) (dec_false Shared02.fact82) (dec_false Shared02.fact96) (dec_true Shared02.fact91) (dec_false Shared02.fact118) (dec_false Shared02.fact932) (dec_false Shared02.fact112) (dec_false Shared02.fact74) (dec_true Shared02.fact115) (dec_true Shared02.fact73) (dec_false Shared02.fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, Shared02.fact68, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared00.fact114, Shared00.fact116, Shared00.fact106, Shared00.fact117, Shared00.fact102, Shared00.fact118, Shared00.fact112, Shared00.fact83, Shared00.fact111, Shared00.fact88, Shared00.fact90, Shared00.fact95, Shared00.fact92, Shared00.fact107, Shared00.fact94, fact939, Shared00.fact109, Shared00.fact119, Shared00.fact104, Shared00.fact96, fact940, fact941, Shared00.fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false Shared00.fact114) (dec_false Shared00.fact116) (dec_false Shared00.fact106) (dec_false Shared00.fact117) (dec_true Shared00.fact102) (dec_true Shared00.fact118) (dec_true Shared00.fact112) (dec_false Shared00.fact83) (dec_true Shared00.fact111) (dec_false Shared00.fact88) (dec_false Shared00.fact90) (dec_false Shared00.fact95) (dec_false Shared00.fact92) (dec_false Shared00.fact107) (dec_false Shared00.fact94) (dec_true fact939) (dec_false Shared00.fact109) (dec_false Shared00.fact119) (dec_false Shared00.fact104) (dec_false Shared00.fact96) (dec_true fact940) (dec_true fact941) (dec_true Shared00.fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared00.fact115, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact124, Shared00.fact515, Shared00.fact508, Shared00.fact516, Shared02.fact109, Shared02.fact138, Shared02.fact133, Shared02.fact76, Shared02.fact131, Shared02.fact85, Shared02.fact88, Shared02.fact101, Shared02.fact94, Shared02.fact129, Shared02.fact97, Shared02.fact92, Shared02.fact119, Shared00.fact519, Shared02.fact113, Shared02.fact103, Shared02.fact116, fact942, Shared00.fact496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false Shared02.fact124) (dec_false Shared00.fact515) (dec_false Shared00.fact508) (dec_false Shared00.fact516) (dec_true Shared02.fact109) (dec_true Shared02.fact138) (dec_true Shared02.fact133) (dec_false Shared02.fact76) (dec_true Shared02.fact131) (dec_false Shared02.fact85) (dec_false Shared02.fact88) (dec_false Shared02.fact101) (dec_true Shared02.fact94) (dec_false Shared02.fact129) (dec_false Shared02.fact97) (dec_true Shared02.fact92) (dec_false Shared02.fact119) (dec_false Shared00.fact519) (dec_false Shared02.fact113) (dec_false Shared02.fact103) (dec_true Shared02.fact116) (dec_true fact942) (dec_false Shared00.fact496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared02.fact135, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact125, Shared02.fact126, Shared02.fact128, Shared02.fact137, Shared02.fact110, Shared02.fact139, Shared02.fact134, Shared02.fact77, Shared02.fact132, Shared02.fact86, Shared02.fact89, Shared02.fact102, Shared02.fact95, Shared02.fact130, Shared02.fact98, Shared02.fact93, Shared02.fact120, Shared02.fact140, Shared02.fact114, Shared02.fact104, Shared02.fact117, fact943, Shared02.fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false Shared02.fact125) (dec_false Shared02.fact126) (dec_false Shared02.fact128) (dec_false Shared02.fact137) (dec_true Shared02.fact110) (dec_true Shared02.fact139) (dec_true Shared02.fact134) (dec_false Shared02.fact77) (dec_true Shared02.fact132) (dec_false Shared02.fact86) (dec_false Shared02.fact89) (dec_false Shared02.fact102) (dec_true Shared02.fact95) (dec_false Shared02.fact130) (dec_false Shared02.fact98) (dec_true Shared02.fact93) (dec_false Shared02.fact120) (dec_false Shared02.fact140) (dec_false Shared02.fact114) (dec_false Shared02.fact104) (dec_true Shared02.fact117) (dec_true fact943) (dec_true Shared02.fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, Shared02.fact136, realises1122⟩
-- 00000000100000010000110: sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1136 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  Core.mk_realises 3178752 (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_true fact965) (dec_false fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact967, realises1136⟩
-- 00001110100000000000110: sum(non-coherent-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1138 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1138 : Core.studyRow ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  Core.mk_realises 3146096 (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_true fact973) (dec_true fact974) (dec_false fact975) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_true fact990) (dec_false fact991)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact992, realises1138⟩
-- 00001110100000010000000: sum(omega-one-succ-scott, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1139 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1139 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (33136 : Nat).testBit i.val) :=
  Core.mk_realises 33136 (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_true fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1016, realises1139⟩
-- 11001000000100000000000: product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1141 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1020, fact1022, fact1025, fact1026, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1038, fact1040, fact1043, fact1045, fact1047, fact1049, fact1050, fact1051, fact1053, fact1054, fact1055, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1141 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (2067 : Nat).testBit i.val) :=
  Core.mk_realises 2067 (dec_true fact1020) (dec_true fact1022) (dec_false fact1025) (dec_false fact1026) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1038) (dec_false fact1040) (dec_false fact1043) (dec_false fact1045) (dec_false fact1047) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1059, realises1141⟩
-- 00000000100000000000101: sum(sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1155 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1155 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  Core.mk_realises 5243136 (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1083, realises1155⟩
-- 00000000100000000000110: sum(sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1156 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1156 : Core.studyRow (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  Core.mk_realises 3145984 (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_true fact1105) (dec_false fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1107, realises1156⟩
-- 00000000100000000000111: sum(sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1157 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1157 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  Core.mk_realises 7340288 (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_true fact1129) (dec_true fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1131, realises1157⟩
-- 00000000100000010000101: sum(sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1158 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1158 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  Core.mk_realises 5275904 (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_true fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1155, realises1158⟩
-- 00000000100000010000111: sum(sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1159 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1159 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  Core.mk_realises 7373056 (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1179, realises1159⟩
-- 00000000100010000000100: sum(open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1160 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1160 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  Core.mk_realises 1052928 (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1203, realises1160⟩
-- 00000000100010000000110: sum(open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1162 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1162 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  Core.mk_realises 3150080 (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_false fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1227, realises1162⟩
-- 00000000100010000000111: sum(sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1163 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1163 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  Core.mk_realises 7344384 (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1251, realises1163⟩
-- 00000000100010010000100: sum(open-extension(sum(either-or, sum(real-scott, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1164 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1164 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  Core.mk_realises 1085696 (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1275, realises1164⟩
-- 00000000100010010000110: sum(open-extension(sum(real-scott, two-chains-top-scott)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1166 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  Core.mk_realises 3182848 (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1299, realises1166⟩
-- 00000000100010010000111: sum(sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1167 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1167 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  Core.mk_realises 7377152 (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1323, realises1167⟩
-- 00001000000100000000000: sum(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1168 : (¬(TopologyByExample.TDSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1168 : Core.studyRow (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2064 : Nat).testBit i.val) :=
  Core.mk_realises 2064 (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2064 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1347, realises1168⟩
-- 00001110100000000000000: sum(sum(omega-one-succ-scott, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1170 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1170 : Core.studyRow (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (368 : Nat).testBit i.val) :=
  Core.mk_realises 368 (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354) (dec_false fact1355) (dec_true fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (368 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1371, realises1170⟩
-- 00001110100000000000100: sum(sum(non-coherent-alexandrov, smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1172 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1172 : Core.studyRow (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  Core.mk_realises 1048944 (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_true fact1377) (dec_true fact1378) (dec_false fact1379) (dec_true fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1395, realises1172⟩
-- 00001110100000000000101: sum(closed-extension(smyth-powerdomain-rationals), product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1173 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1173 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  Core.mk_realises 5243248 (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_false fact1403) (dec_true fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_true fact1418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1419, realises1173⟩
-- 00001110100000000000111: sum(closed-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1174 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1174 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  Core.mk_realises 7340400 (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1443, realises1174⟩
-- 00001110100000010000001: sum(closed-extension(smyth-powerdomain-rationals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1175 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  Core.mk_realises 4227440 (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1467, realises1175⟩
-- 00001110100000010000101: sum(closed-extension(smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1176 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1176 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  Core.mk_realises 5276016 (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1491, realises1176⟩
-- 00001110100010000000100: sum(open-extension(smyth-powerdomain-rationals), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1179 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1179 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  Core.mk_realises 1053040 (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_false fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1515, realises1179⟩
-- 00001110100010000000101: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1180 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  Core.mk_realises 5247344 (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1539, realises1180⟩
-- 00001110100010000000110: sum(open-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1181 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1181 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3150192 : Nat).testBit i.val) :=
  Core.mk_realises 3150192 (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_false fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1563, realises1181⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
