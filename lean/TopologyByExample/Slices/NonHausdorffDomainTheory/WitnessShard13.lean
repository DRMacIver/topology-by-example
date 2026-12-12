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
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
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
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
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
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp37 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp38 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp42 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp43 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp45 := (TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp46 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp48 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp49 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp50 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp53 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp55 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp56 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp58 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp59 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp64 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp65 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp66 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp67 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp68 := TopologyByExample.SmythPowerdomain ℚ
private noncomputable abbrev sp69 := (TopologyByExample.Telophase) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic51 _ _ _ Shared01.fact1015 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp60)))
private theorem fact1 : ¬(T1Space (sp51)) :=
  propLogic51 _ _ _ Shared01.fact1017 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp60)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic51 _ _ _ Shared01.fact1013 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact3 : ¬(T2Space (sp51)) :=
  propLogic51 _ _ _ Shared01.fact1019 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp60)))
private theorem fact4 : TopologyByExample.DSpace (sp51) :=
  propLogic54 _ _ _ Shared03.fact758 Shared01.fact1010 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic54 _ _ _ Shared03.fact766 Shared01.fact1020 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp60)))
private theorem fact6 : TopologyByExample.SoberSpace (sp51) :=
  propLogic54 _ _ _ Shared03.fact755 Shared01.fact1014 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp60)))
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
private theorem fact9 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared03.fact509 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic51 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp60)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic71 _ _ _ _ _ Shared03.fact603 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic51 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp60)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared03.fact513 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic51 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared03.fact512 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic51 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact18 : ¬(CompactSpace (sp51)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact19 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact20 : ¬(PrespectralSpace (sp60)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic34 _ _ _ Shared02.fact852 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp51)) :=
  propLogic51 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp60)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic51 _ _ _ Shared01.fact1007 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp60)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic34 _ _ _ Shared02.fact885 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic51 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp60)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared02.fact918 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic51 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp60)))
private theorem fact27 : ¬(Finite (sp60)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic29 _ _ _ Shared02.fact913 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp51)) :=
  propLogic51 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp60)))
private theorem fact29 : ¬(Countable (sp51)) :=
  propLogic51 _ _ _ Shared01.fact1009 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact30 : ¬(FirstCountableTopology (sp60)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact508 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp51)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact32 : ¬(SecondCountableTopology (sp60)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact605 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp51)) :=
  propLogic51 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact34 : ¬(BaireSpace (sp51)) :=
  propLogic52 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp60)))
private theorem fact35 : T0Space (sp51) :=
  propLogic54 _ _ _ Shared03.fact765 Shared01.fact1016 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp60)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic29 _ _ _ Shared01.fact1015 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact37 : ¬(T1Space (sp36)) :=
  propLogic29 _ _ _ Shared01.fact1017 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic29 _ _ _ Shared01.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact39 : ¬(T2Space (sp36)) :=
  propLogic29 _ _ _ Shared01.fact1019 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic34 _ _ _ Shared03.fact675 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic34 _ _ _ Shared03.fact683 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic34 _ _ _ Shared03.fact684 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic29 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic29 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic29 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic29 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic10 _ _ _ Shared02.fact869 Shared03.fact527 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact673 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact49 : ¬(CompactSpace (sp36)) :=
  propLogic34 _ _ _ Shared02.fact1095 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact50 : LocallyCompactSpace (sp60) :=
  propLogic10 _ _ _ Shared02.fact868 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact672 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact52 : ¬(PrespectralSpace (sp36)) :=
  propLogic29 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic29 _ _ _ Shared01.fact1007 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic29 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact56 : ¬(Finite (sp36)) :=
  propLogic29 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact57 : ¬(Countable (sp36)) :=
  propLogic29 _ _ _ Shared01.fact1009 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact58 : ¬(FirstCountableTopology (sp36)) :=
  propLogic29 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact59 : ¬(SecondCountableTopology (sp36)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact60 : ¬(BaireSpace (sp36)) :=
  propLogic34 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact61 : T0Space (sp36) :=
  propLogic32 _ _ _ Shared03.fact682 Shared01.fact1016 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact608 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact63 : ¬(T1Space (sp37)) :=
  propLogic51 _ _ _ Shared03.fact610 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact601 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact65 : ¬(T2Space (sp37)) :=
  propLogic51 _ _ _ Shared03.fact612 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact613 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic51 _ _ _ Shared03.fact585 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact604 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact586 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact589 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic54 _ _ _ Shared02.fact869 Shared03.fact594 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact74 : CompactSpace (sp37) :=
  propLogic54 _ _ _ Shared02.fact865 Shared03.fact592 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact75 : LocallyCompactSpace (sp37) :=
  propLogic54 _ _ _ Shared02.fact868 Shared03.fact602 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact76 : ¬(PrespectralSpace (sp37)) :=
  propLogic52 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic52 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic52 _ _ _ Shared02.fact885 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact80 : ¬(Finite (sp37)) :=
  propLogic51 _ _ _ Shared03.fact598 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact81 : ¬(Countable (sp37)) :=
  propLogic51 _ _ _ Shared03.fact596 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact82 : ¬(FirstCountableTopology (sp37)) :=
  propLogic51 _ _ _ Shared03.fact599 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact83 : ¬(SecondCountableTopology (sp37)) :=
  propLogic51 _ _ _ Shared03.fact606 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact84 : ¬(BaireSpace (sp37)) :=
  propLogic51 _ _ _ Shared03.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact85 : T0Space (sp37) :=
  propLogic54 _ _ _ Shared02.fact892 Shared03.fact609 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact87 : ¬(T1Space (sp44)) :=
  propLogic51 _ _ _ Shared02.fact732 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact719 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact89 : ¬(T2Space (sp44)) :=
  propLogic51 _ _ _ Shared02.fact734 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact90 : TopologyByExample.DSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact980 Shared02.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact735 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic51 _ _ _ Shared02.fact676 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact723 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact683 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic54 _ _ _ Shared02.fact869 Shared02.fact704 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact98 : CompactSpace (sp44) :=
  propLogic54 _ _ _ Shared02.fact865 Shared02.fact696 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact99 : LocallyCompactSpace (sp44) :=
  propLogic54 _ _ _ Shared02.fact868 Shared02.fact720 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact100 : ¬(PrespectralSpace (sp44)) :=
  propLogic52 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic52 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic52 _ _ _ Shared02.fact885 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact739 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact104 : ¬(Finite (sp44)) :=
  propLogic51 _ _ _ Shared02.fact715 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact105 : ¬(Countable (sp44)) :=
  propLogic51 _ _ _ Shared02.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact106 : ¬(FirstCountableTopology (sp44)) :=
  propLogic51 _ _ _ Shared02.fact717 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact107 : ¬(SecondCountableTopology (sp44)) :=
  propLogic51 _ _ _ Shared02.fact725 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact108 : ¬(BaireSpace (sp44)) :=
  propLogic51 _ _ _ Shared02.fact688 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact109 : T0Space (sp44) :=
  propLogic54 _ _ _ Shared02.fact892 Shared02.fact730 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp63)))
private theorem fact110 : TopologyByExample.TDSpace (sp49) :=
  propLogic10 _ _ _ Shared02.fact860 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact110 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty (sp49) := by
  have h243 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h243
  have h245 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h245
  have h242 : Nonempty (sp49) := inferInstance
  exact h242
private theorem fact114 : ¬(T1Space (sp31)) :=
  have _h246 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h249 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact116 : ¬(T2Space (sp31)) :=
  have _h252 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact117 : TopologyByExample.DSpace (sp49) :=
  propLogic10 _ _ _ Shared01.fact980 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ fact117 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact119 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition7
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic71 _ _ _ _ _ Shared03.fact442 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic31 _ _ fact119 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  have _h266 : Nonempty TopologyByExample.Telophase := condition7
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact450 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ fact121 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact123 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h272 : Nonempty TopologyByExample.Telophase := condition7
  have _h273 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact418 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic31 _ _ fact123 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact125 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition7
  have _h279 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic71 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic31 _ _ fact125 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact127 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition7
  have _h285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact422 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic31 _ _ fact127 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact129 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition7
  have _h291 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact421 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic31 _ _ fact129 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact131 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic10 _ _ _ Shared02.fact869 Shared03.fact434 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic6 _ _ fact131 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact133 : CompactSpace (sp31) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact134 : LocallyCompactSpace (sp49) :=
  propLogic10 _ _ _ Shared02.fact868 Shared03.fact433 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : LocallyCompactSpace (sp31) :=
  propLogic6 _ _ fact134 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact136 : ¬(PrespectralSpace (sp49)) :=
  have _h306 : Nonempty TopologyByExample.Telophase := condition7
  have _h307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic34 _ _ _ Shared02.fact852 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(PrespectralSpace (sp31)) :=
  propLogic31 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h312 : Nonempty TopologyByExample.Telophase := condition7
  have _h313 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic38 _ _ _ _ _ Shared02.fact863 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic31 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition7
  have _h319 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic34 _ _ _ Shared02.fact885 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ fact140 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h323 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact143 : ¬(Finite (sp49)) :=
  have _h327 : Nonempty TopologyByExample.Telophase := condition7
  have _h328 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact439 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(Finite (sp31)) :=
  propLogic31 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact145 : ¬(Countable (sp49)) :=
  have _h333 : Nonempty TopologyByExample.Telophase := condition7
  have _h334 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic34 _ _ _ Shared02.fact874 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Countable (sp31)) :=
  propLogic31 _ _ fact145 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact147 : ¬(FirstCountableTopology (sp49)) :=
  have _h339 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact417 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp31)) :=
  propLogic31 _ _ fact147 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact149 : ¬(SecondCountableTopology (sp49)) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition7
  propLogic20 _ _ Shared03.fact448 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(SecondCountableTopology (sp31)) :=
  propLogic31 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact151 : ¬(BaireSpace (sp49)) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition7
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic70 _ _ _ _ _ _ _ Shared03.fact424 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(BaireSpace (sp31)) :=
  propLogic31 _ _ fact151 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact153 : T0Space (sp49) :=
  propLogic10 _ _ _ Shared02.fact892 Shared03.fact455 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : T0Space (sp31) :=
  propLogic6 _ _ fact153 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact155 : T1Space (sp49) :=
  propLogic10 _ _ _ Shared02.fact859 Shared03.fact452 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h360 : Nonempty TopologyByExample.Telophase := condition7
  have _h361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic67 _ _ _ Shared03.fact443 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(T2Space (sp49)) :=
  have _h364 : Nonempty TopologyByExample.Telophase := condition7
  have _h365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact460 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : CompactSpace (sp49) :=
  propLogic10 _ _ _ Shared02.fact865 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h370 : Nonempty TopologyByExample.Telophase := condition7
  have _h371 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic29 _ _ _ Shared03.fact464 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic52 _ _ _ Shared03.fact538 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T1Space (sp29)) :=
  propLogic51 _ _ _ Shared02.fact611 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact596 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(T2Space (sp29)) :=
  propLogic51 _ _ _ Shared02.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact588 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact614 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact606 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic51 _ _ _ Shared02.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact577 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact527 Shared02.fact585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : CompactSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact524 Shared02.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : LocallyCompactSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact517 Shared02.fact597 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : PrespectralSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact516 Shared02.fact584 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact599 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact615 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(Finite (sp29)) :=
  propLogic51 _ _ _ Shared02.fact590 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(Countable (sp29)) :=
  propLogic51 _ _ _ Shared02.fact587 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(FirstCountableTopology (sp29)) :=
  propLogic52 _ _ _ Shared03.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(SecondCountableTopology (sp29)) :=
  propLogic52 _ _ _ Shared03.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(BaireSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact576 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : T0Space (sp29) :=
  propLogic54 _ _ _ Shared03.fact540 Shared02.fact609 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact538 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(T1Space (sp38)) :=
  propLogic52 _ _ _ Shared02.fact731 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact677 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : ¬(T2Space (sp38)) :=
  propLogic51 _ _ _ Shared00.fact695 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : TopologyByExample.DSpace (sp38) :=
  propLogic54 _ _ _ Shared02.fact710 Shared03.fact330 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact358 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic51 _ _ _ Shared03.fact312 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact342 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact323 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact527 Shared00.fact663 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : CompactSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact524 Shared00.fact654 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : LocallyCompactSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact517 Shared00.fact678 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : PrespectralSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact516 Shared00.fact658 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact325 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact340 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact697 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(Finite (sp38)) :=
  propLogic51 _ _ _ Shared03.fact332 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(Countable (sp38)) :=
  propLogic51 _ _ _ Shared03.fact327 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(FirstCountableTopology (sp38)) :=
  propLogic52 _ _ _ Shared03.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(SecondCountableTopology (sp38)) :=
  propLogic52 _ _ _ Shared03.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(BaireSpace (sp38)) :=
  propLogic51 _ _ _ Shared03.fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : T0Space (sp38) :=
  propLogic54 _ _ _ Shared03.fact540 Shared03.fact354 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact538 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact209 : ¬(T1Space (sp66)) :=
  propLogic29 _ _ _ Shared02.fact731 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic29 _ _ _ Shared02.fact914 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact211 : ¬(T2Space (sp66)) :=
  propLogic29 _ _ _ Shared02.fact916 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact212 : TopologyByExample.DSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact758 Shared02.fact710 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact766 Shared03.fact519 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact214 : TopologyByExample.SoberSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact755 Shared03.fact518 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic34 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact220 : ¬(CompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact221 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact222 : ¬(PrespectralSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact746 Shared02.fact912 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic29 _ _ _ Shared02.fact918 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact226 : ¬(Finite (sp66)) :=
  propLogic34 _ _ _ Shared03.fact759 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact227 : ¬(Countable (sp66)) :=
  propLogic29 _ _ _ Shared03.fact595 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp66)) :=
  propLogic29 _ _ _ Shared03.fact508 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp66)) :=
  propLogic29 _ _ _ Shared03.fact605 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact230 : ¬(BaireSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact231 : T0Space (sp66) :=
  propLogic32 _ _ _ Shared03.fact765 Shared03.fact540 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact232 : T0Space Prop := inferInstance
private theorem fact233 : Finite Prop := inferInstance
private theorem fact234 : AlexandrovDiscrete Prop :=
  propLogic5 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact235 : TopologyByExample.TDSpace Prop :=
  propLogic46 _ _ _ fact232 fact234 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact236 : TopologyByExample.TDSpace (sp64) :=
  propLogic10 _ _ _ Shared02.fact418 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact237 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition238 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h524 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition239 : Nonempty Prop := by
  have h526 : Nonempty Prop := inferInstance
  exact h526
private theorem fact240 : ¬(T1Space (sp64)) :=
  have _h525 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h527 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact241 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact242 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h534 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h535 : Nonempty Prop := condition239
  propLogic67 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact244 : ¬(T2Space Prop) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact245 : ¬(T2Space (sp64)) :=
  have _h540 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h541 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact246 : TopologyByExample.SoberSpace Prop :=
  propLogic16 _ _ _ fact233 fact232 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact247 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact248 : TopologyByExample.DSpace Prop :=
  propLogic9 _ _ _ fact232 fact247 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact249 : TopologyByExample.DSpace (sp64) :=
  propLogic10 _ _ _ Shared02.fact439 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact250 : TopologyByExample.WellFilteredSpace (sp64) :=
  have _h552 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h553 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ Shared02.fact449 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact251 : TopologyByExample.SoberSpace (sp64) :=
  propLogic10 _ _ _ Shared02.fact434 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h558 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h559 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact415 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h562 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h563 : Nonempty Prop := condition239
  propLogic68 _ _ _ _ _ Shared02.fact444 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h566 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h567 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact420 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h570 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h571 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact419 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h574 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h575 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact435 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact257 : ¬(CompactSpace (sp64)) :=
  have _h578 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h579 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact428 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact258 : ¬(LocallyCompactSpace (sp64)) :=
  have _h582 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h583 : Nonempty Prop := condition239
  propLogic99 _ _ _ Shared02.fact432 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact259 : ¬(PrespectralSpace (sp64)) :=
  have _h586 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h587 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact433 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact260 : TopologyByExample.CoherentSpace (sp64) :=
  have _h590 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h591 : Nonempty Prop := condition239
  propLogic134 _ _ _ _ _ Shared02.fact425 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h594 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h595 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact443 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h598 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h599 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact450 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact263 : ¬(Finite (sp64)) :=
  have _h602 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h603 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact441 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact264 : ¬(Countable (sp64)) :=
  have _h606 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h607 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared02.fact438 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact265 : ¬(FirstCountableTopology (sp64)) :=
  have _h610 : Nonempty Prop := condition239
  propLogic20 _ _ Shared02.fact442 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact266 : ¬(SecondCountableTopology (sp64)) :=
  have _h613 : Nonempty Prop := condition239
  propLogic20 _ _ Shared02.fact445 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact267 : ¬(BaireSpace (sp64)) :=
  have _h616 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h617 : Nonempty Prop := condition239
  propLogic96 _ _ _ _ _ _ _ Shared02.fact423 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact268 : T0Space (sp64) :=
  propLogic10 _ _ _ Shared02.fact446 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic34 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact270 : ¬(T1Space (sp32)) :=
  propLogic34 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic34 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact272 : ¬(T2Space (sp32)) :=
  propLogic34 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact273 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact274 : T1Space TopologyByExample.Tangora :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact275 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact276 : TopologyByExample.DSpace (sp53) :=
  propLogic10 _ _ _ fact275 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact277 : TopologyByExample.DSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact196 fact276 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact278 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact279 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact280 : T25Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact281 : T2Space TopologyByExample.Tangora :=
  propLogic5 _ _ fact280 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact282 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact283 : TopologyByExample.SoberSpace (sp53) :=
  propLogic10 _ _ _ fact282 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact284 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact285 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact198 fact284 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact286 : TopologyByExample.SoberSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact197 fact283 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic34 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition288 : Nonempty TopologyByExample.Tangora := by
  have h657 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h659 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h659
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h658 : Nonempty TopologyByExample.Tangora := condition288
  have _h660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic71 _ _ _ _ _ Shared03.fact51 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic29 _ _ _ fact290 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h665 : Nonempty TopologyByExample.Tangora := condition288
  have _h666 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact35 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact293 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic29 _ _ _ fact292 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact294 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h671 : Nonempty TopologyByExample.Tangora := condition288
  have _h672 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact34 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic29 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact296 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact297 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact298 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic36 _ _ _ fact281 fact297 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact299 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact300 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic43 _ _ _ fact282 fact299 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact301 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  have _h685 : Nonempty TopologyByExample.Tangora := condition288
  have _h686 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic34 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact302 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic29 _ _ _ fact301 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact303 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact304 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact305 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact306 : ¬(CompactSpace (sp53)) :=
  have _h695 : Nonempty TopologyByExample.Tangora := condition288
  have _h696 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic34 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact307 : ¬(CompactSpace (sp32)) :=
  propLogic29 _ _ _ fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact308 : ¬(LocallyCompactSpace (sp53)) :=
  have _h701 : Nonempty TopologyByExample.Tangora := condition288
  have _h702 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic99 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact309 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic29 _ _ _ fact308 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact310 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact311 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact297 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact312 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact313 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact314 : ¬(PrespectralSpace (sp53)) :=
  have _h715 : Nonempty TopologyByExample.Tangora := condition288
  have _h716 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic34 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact315 : ¬(PrespectralSpace (sp32)) :=
  propLogic29 _ _ _ fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h721 : Nonempty TopologyByExample.Tangora := condition288
  have _h722 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic66 _ _ _ _ _ Shared03.fact41 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact317 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic29 _ _ _ fact316 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h727 : Nonempty TopologyByExample.Tangora := condition288
  have _h728 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic29 _ _ _ fact318 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic34 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact321 : ¬(Finite (sp32)) :=
  propLogic34 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact322 : ¬(Countable (sp53)) :=
  have _h737 : Nonempty TopologyByExample.Tangora := condition288
  have _h738 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact44 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact323 : ¬(Countable (sp32)) :=
  propLogic29 _ _ _ fact322 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact324 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact325 : FirstCountableTopology (sp53) :=
  propLogic10 _ _ _ fact324 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : FirstCountableTopology (sp32) :=
  propLogic32 _ _ _ Shared03.fact208 fact325 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact327 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact328 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact327 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact329 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact330 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact331 : ¬(SecondCountableTopology (sp53)) :=
  have _h753 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic20 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact332 : ¬(SecondCountableTopology (sp32)) :=
  propLogic29 _ _ _ fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact333 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact334 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h759 : Nonempty TopologyByExample.Tangora := condition288
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact335 : ¬(BaireSpace (sp53)) :=
  have _h761 : Nonempty TopologyByExample.Tangora := condition288
  have _h762 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic96 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact336 : ¬(BaireSpace (sp32)) :=
  propLogic29 _ _ _ fact335 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact337 : T0Space TopologyByExample.Tangora :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact338 : T0Space (sp53) :=
  propLogic10 _ _ _ fact337 Shared03.fact53 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact339 : T0Space (sp32) :=
  propLogic32 _ _ _ Shared03.fact190 fact338 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact340 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact341 : TopologyByExample.TDSpace (sp50) :=
  propLogic10 _ _ _ fact340 Shared02.fact462 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition342 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h777
private theorem fact343 : ¬(T1Space (sp50)) :=
  have _h776 : Nonempty TopologyByExample.Tangora := condition288
  have _h778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic29 _ _ _ Shared02.fact463 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact344 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h781 : Nonempty TopologyByExample.Tangora := condition288
  have _h782 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic67 _ _ _ Shared02.fact458 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact345 : ¬(T2Space (sp50)) :=
  have _h785 : Nonempty TopologyByExample.Tangora := condition288
  have _h786 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic29 _ _ _ Shared02.fact464 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact346 : TopologyByExample.DSpace (sp50) :=
  propLogic10 _ _ _ fact275 Shared02.fact455 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : TopologyByExample.SoberSpace (sp50) :=
  propLogic10 _ _ _ fact282 Shared02.fact461 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact348 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact349 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact350 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact351 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h799 : Nonempty TopologyByExample.Tangora := condition288
  have _h800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact351 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact340 fact351 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h805 : Nonempty TopologyByExample.Tangora := condition288
  have _h806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic68 _ _ _ _ _ fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact355 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact340 fact351 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact356 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h813 : Nonempty TopologyByExample.Tangora := condition288
  have _h814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h817 : Nonempty TopologyByExample.Tangora := condition288
  have _h818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact355 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact359 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h821 : Nonempty TopologyByExample.Tangora := condition288
  have _h822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact360 : ¬(CompactSpace (sp50)) :=
  have _h825 : Nonempty TopologyByExample.Tangora := condition288
  have _h826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact361 : ¬(LocallyCompactSpace (sp50)) :=
  have _h829 : Nonempty TopologyByExample.Tangora := condition288
  have _h830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic99 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact362 : ¬(PrespectralSpace (sp50)) :=
  have _h833 : Nonempty TopologyByExample.Tangora := condition288
  have _h834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h837 : Nonempty TopologyByExample.Tangora := condition288
  have _h838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic66 _ _ _ _ _ Shared02.fact171 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h841 : Nonempty TopologyByExample.Tangora := condition288
  have _h842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic29 _ _ _ Shared02.fact459 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h845 : Nonempty TopologyByExample.Tangora := condition288
  have _h846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic29 _ _ _ Shared02.fact467 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact366 : ¬(Finite (sp50)) :=
  have _h849 : Nonempty TopologyByExample.Tangora := condition288
  have _h850 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic29 _ _ _ Shared02.fact456 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact367 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact368 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic44 _ _ fact367 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact369 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic1 _ _ fact368 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact370 : ¬(Countable (sp50)) :=
  have _h857 : Nonempty TopologyByExample.Tangora := condition288
  have _h858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic34 _ _ _ fact369 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact371 : FirstCountableTopology (sp50) :=
  propLogic10 _ _ _ fact324 Shared02.fact457 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact372 : ¬(SecondCountableTopology (sp50)) :=
  have _h863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic20 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact373 : ¬(BaireSpace (sp50)) :=
  have _h866 : Nonempty TopologyByExample.Tangora := condition288
  have _h867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic96 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact374 : T0Space (sp50) :=
  propLogic10 _ _ _ fact337 Shared02.fact253 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact375 : TopologyByExample.TDSpace (sp53) :=
  propLogic10 _ _ _ fact340 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact376 : T1Space (sp53) :=
  propLogic10 _ _ _ fact274 Shared03.fact30 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h876 : Nonempty TopologyByExample.Tangora := condition288
  have _h877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic67 _ _ _ Shared03.fact49 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : ¬(T2Space (sp53)) :=
  have _h880 : Nonempty TopologyByExample.Tangora := condition288
  have _h881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact54 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h884 : Nonempty TopologyByExample.Tangora := condition288
  have _h885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact33 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h888 : Nonempty TopologyByExample.Tangora := condition288
  have _h889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact381 : ¬(Finite (sp53)) :=
  have _h892 : Nonempty TopologyByExample.Tangora := condition288
  have _h893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact382 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h899 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h899
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition384 : Nonempty (sp32) := by
  have h900 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  let : Nonempty TopologyByExample.NatTopScottSpace := h900
  have h898 : Nonempty (sp32) := inferInstance
  exact h898
private theorem fact385 : ¬(T1Space (sp16)) :=
  have _h901 : Nonempty (sp32) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h904 : Nonempty (sp32) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact387 : ¬(T2Space (sp16)) :=
  have _h907 : Nonempty (sp32) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact388 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact277 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact389 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic6 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact390 : TopologyByExample.SoberSpace (sp16) :=
  propLogic6 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact391 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic31 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact392 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic31 _ _ fact291 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact293 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact394 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact395 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic31 _ _ fact302 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact396 : CompactSpace (sp16) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact397 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic31 _ _ fact309 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact398 : ¬(PrespectralSpace (sp16)) :=
  propLogic31 _ _ fact315 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact399 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic31 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h936 : Nonempty (sp32) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact402 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact403 : ¬(Countable (sp16)) :=
  propLogic31 _ _ fact323 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact404 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact326 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact405 : ¬(SecondCountableTopology (sp16)) :=
  propLogic31 _ _ fact332 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact406 : ¬(BaireSpace (sp16)) :=
  propLogic31 _ _ fact336 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact407 : T0Space (sp16) :=
  propLogic6 _ _ fact339 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact408 : TopologyByExample.TDSpace (sp35) :=
  propLogic6 _ _ fact375 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition409 : Nonempty (sp53) := by
  have h954 : Nonempty TopologyByExample.Tangora := condition288
  let : Nonempty TopologyByExample.Tangora := h954
  have h955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h955
  have h953 : Nonempty (sp53) := inferInstance
  exact h953
private theorem fact410 : ¬(T1Space (sp35)) :=
  have _h956 : Nonempty (sp53) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact411 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h959 : Nonempty (sp53) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact412 : ¬(T2Space (sp35)) :=
  have _h962 : Nonempty (sp53) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact413 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ fact276 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact414 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic6 _ _ fact284 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact415 : TopologyByExample.SoberSpace (sp35) :=
  propLogic6 _ _ fact283 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact416 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic31 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact417 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic31 _ _ fact290 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact418 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ fact292 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact419 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ fact294 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact420 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic31 _ _ fact301 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact421 : CompactSpace (sp35) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact422 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic31 _ _ fact308 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact423 : ¬(PrespectralSpace (sp35)) :=
  propLogic31 _ _ fact314 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact424 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic31 _ _ fact316 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact425 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic31 _ _ fact318 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact426 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h991 : Nonempty (sp53) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact427 : ¬(Finite (sp35)) :=
  propLogic31 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact428 : ¬(Countable (sp35)) :=
  propLogic31 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact429 : FirstCountableTopology (sp35) :=
  propLogic6 _ _ fact325 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact430 : ¬(SecondCountableTopology (sp35)) :=
  propLogic31 _ _ fact331 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact431 : ¬(BaireSpace (sp35)) :=
  propLogic31 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact432 : T0Space (sp35) :=
  propLogic6 _ _ fact338 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact433 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact434 : ¬(T1Space (sp58)) :=
  propLogic28 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact436 : ¬(T2Space (sp58)) :=
  propLogic28 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact437 : TopologyByExample.DSpace (sp58) :=
  propLogic53 _ _ _ Shared03.fact196 fact275 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact438 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact439 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic53 _ _ _ Shared03.fact198 fact438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact440 : TopologyByExample.SoberSpace (sp58) :=
  propLogic53 _ _ _ Shared03.fact197 fact282 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic28 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic37 _ _ _ fact353 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic37 _ _ _ fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic37 _ _ _ fact355 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic37 _ _ _ fact300 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact446 : ¬(CompactSpace (sp58)) :=
  propLogic37 _ _ _ fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact447 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic37 _ _ _ fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact448 : ¬(PrespectralSpace (sp58)) :=
  propLogic37 _ _ _ fact313 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact449 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic5 _ _ fact310 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact450 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic53 _ _ _ Shared03.fact201 fact449 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic37 _ _ _ fact451 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact454 : ¬(Finite (sp58)) :=
  propLogic28 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact455 : ¬(Countable (sp58)) :=
  propLogic37 _ _ _ fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact456 : FirstCountableTopology (sp58) :=
  propLogic53 _ _ _ Shared03.fact208 fact324 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact457 : ¬(SecondCountableTopology (sp58)) :=
  propLogic37 _ _ _ fact330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact458 : ¬(BaireSpace (sp58)) :=
  propLogic37 _ _ _ fact334 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact459 : T0Space (sp58) :=
  propLogic53 _ _ _ Shared03.fact190 fact337 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact460 : TopologyByExample.TDSpace (sp67) :=
  propLogic10 _ _ _ fact340 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact461 : ¬(T1Space (sp67)) :=
  have _h1062 : Nonempty TopologyByExample.Tangora := condition288
  have _h1063 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1066 : Nonempty TopologyByExample.Tangora := condition288
  have _h1067 : Nonempty Prop := condition239
  propLogic67 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact463 : ¬(T2Space (sp67)) :=
  have _h1070 : Nonempty TopologyByExample.Tangora := condition288
  have _h1071 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact464 : TopologyByExample.DSpace (sp67) :=
  propLogic10 _ _ _ fact275 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact465 : TopologyByExample.WellFilteredSpace (sp67) :=
  have _h1076 : Nonempty TopologyByExample.Tangora := condition288
  have _h1077 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ fact438 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact466 : TopologyByExample.SoberSpace (sp67) :=
  propLogic10 _ _ _ fact282 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h1082 : Nonempty TopologyByExample.Tangora := condition288
  have _h1083 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact351 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h1086 : Nonempty TopologyByExample.Tangora := condition288
  have _h1087 : Nonempty Prop := condition239
  propLogic68 _ _ _ _ _ fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h1090 : Nonempty TopologyByExample.Tangora := condition288
  have _h1091 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h1094 : Nonempty TopologyByExample.Tangora := condition288
  have _h1095 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact355 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact471 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h1098 : Nonempty TopologyByExample.Tangora := condition288
  have _h1099 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact472 : ¬(CompactSpace (sp67)) :=
  have _h1102 : Nonempty TopologyByExample.Tangora := condition288
  have _h1103 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact473 : ¬(LocallyCompactSpace (sp67)) :=
  have _h1106 : Nonempty TopologyByExample.Tangora := condition288
  have _h1107 : Nonempty Prop := condition239
  propLogic99 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact474 : ¬(PrespectralSpace (sp67)) :=
  have _h1110 : Nonempty TopologyByExample.Tangora := condition288
  have _h1111 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp67) :=
  have _h1114 : Nonempty TopologyByExample.Tangora := condition288
  have _h1115 : Nonempty Prop := condition239
  propLogic134 _ _ _ _ _ fact449 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h1118 : Nonempty TopologyByExample.Tangora := condition288
  have _h1119 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact451 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact477 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact478 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic42 _ _ _ fact232 fact477 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1126 : Nonempty TopologyByExample.Tangora := condition288
  have _h1127 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact478 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact480 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1132 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1131 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic73 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact480 fact349 h1132
  exact h1131
private theorem fact482 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact274 fact481 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact483 : ¬(Finite (sp67)) :=
  have _h1134 : Nonempty TopologyByExample.Tangora := condition288
  have _h1135 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact482 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact484 : ¬(Countable (sp67)) :=
  have _h1138 : Nonempty TopologyByExample.Tangora := condition288
  have _h1139 : Nonempty Prop := condition239
  propLogic34 _ _ _ fact369 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact485 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact486 : FirstCountableTopology Prop :=
  propLogic5 _ _ fact485 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact487 : FirstCountableTopology (sp67) :=
  propLogic10 _ _ _ fact324 fact486 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact488 : ¬(SecondCountableTopology (sp67)) :=
  have _h1148 : Nonempty Prop := condition239
  propLogic20 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact489 : ¬(BaireSpace (sp67)) :=
  have _h1151 : Nonempty TopologyByExample.Tangora := condition288
  have _h1152 : Nonempty Prop := condition239
  propLogic96 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact490 : T0Space (sp67) :=
  propLogic10 _ _ _ fact337 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact491 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic31 _ _ fact433 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition492 : Nonempty (sp58) := by
  have h1160 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  let : Nonempty TopologyByExample.NatTopScottSpace := h1160
  have h1159 : Nonempty (sp58) := inferInstance
  exact h1159
private theorem fact493 : ¬(T1Space (sp41)) :=
  have _h1161 : Nonempty (sp58) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1164 : Nonempty (sp58) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact495 : ¬(T2Space (sp41)) :=
  have _h1167 : Nonempty (sp58) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact496 : TopologyByExample.DSpace (sp41) :=
  propLogic6 _ _ fact437 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact497 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic6 _ _ fact439 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact498 : TopologyByExample.SoberSpace (sp41) :=
  propLogic6 _ _ fact440 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic31 _ _ fact441 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic31 _ _ fact442 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic31 _ _ fact443 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact502 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic31 _ _ fact444 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact503 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic31 _ _ fact445 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact504 : CompactSpace (sp41) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact505 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic31 _ _ fact447 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact506 : ¬(PrespectralSpace (sp41)) :=
  propLogic31 _ _ fact448 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact507 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact450 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic31 _ _ fact452 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1196 : Nonempty (sp58) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact510 : ¬(Finite (sp41)) :=
  propLogic31 _ _ fact454 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact511 : ¬(Countable (sp41)) :=
  propLogic31 _ _ fact455 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact512 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact456 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact513 : ¬(SecondCountableTopology (sp41)) :=
  propLogic31 _ _ fact457 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact514 : ¬(BaireSpace (sp41)) :=
  propLogic31 _ _ fact458 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact515 : T0Space (sp41) :=
  propLogic6 _ _ fact459 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact516 : TopologyByExample.TDSpace (sp62) :=
  propLogic23 _ _ fact340 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(T1Space (sp62)) :=
  have _h1213 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1216 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact519 : ¬(T2Space (sp62)) :=
  have _h1219 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact520 : TopologyByExample.DSpace (sp62) :=
  propLogic23 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact521 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic23 _ _ fact438 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact522 : TopologyByExample.SoberSpace (sp62) :=
  propLogic23 _ _ fact282 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ fact351 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic21 _ _ fact353 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic21 _ _ fact356 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic21 _ _ fact355 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic21 _ _ fact300 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact528 : CompactSpace (sp62) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact529 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic21 _ _ fact299 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact530 : ¬(PrespectralSpace (sp62)) :=
  propLogic21 _ _ fact313 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic23 _ _ fact449 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic21 _ _ fact451 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1248 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact534 : ¬(Finite (sp62)) :=
  propLogic21 _ _ fact482 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact535 : ¬(Countable (sp62)) :=
  propLogic21 _ _ fact369 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact536 : FirstCountableTopology (sp62) :=
  propLogic23 _ _ fact324 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact537 : ¬(SecondCountableTopology (sp62)) :=
  propLogic21 _ _ fact330 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact538 : ¬(BaireSpace (sp62)) :=
  propLogic21 _ _ fact334 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact539 : T0Space (sp62) :=
  propLogic23 _ _ fact337 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact540 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(T1Space (sp39)) :=
  propLogic29 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(T2Space (sp39)) :=
  propLogic29 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : TopologyByExample.DSpace (sp69) :=
  propLogic9 _ _ _ Shared01.fact980 Shared03.fact758 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact545 : TopologyByExample.DSpace (sp39) :=
  propLogic32 _ _ _ fact544 Shared01.fact795 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic29 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition552 : Nonempty ℚ := by
  have h1289 : Nonempty ℚ := inferInstance
  exact h1289
private theorem fact553 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h1288 : Nonempty TopologyByExample.Telophase := condition7
  have _h1290 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact756 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact554 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic34 _ _ _ fact553 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : ¬(CompactSpace (sp69)) :=
  have _h1295 : Nonempty TopologyByExample.Telophase := condition7
  have _h1296 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact747 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact556 : ¬(CompactSpace (sp39)) :=
  propLogic34 _ _ _ fact555 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : ¬(LocallyCompactSpace (sp69)) :=
  have _h1301 : Nonempty TopologyByExample.Telophase := condition7
  have _h1302 : Nonempty ℚ := condition552
  propLogic60 _ _ _ Shared03.fact734 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact558 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic34 _ _ _ fact557 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : ¬(PrespectralSpace (sp69)) :=
  have _h1307 : Nonempty TopologyByExample.Telophase := condition7
  have _h1308 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact748 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact560 : ¬(PrespectralSpace (sp39)) :=
  propLogic34 _ _ _ fact559 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h1313 : Nonempty TopologyByExample.Telophase := condition7
  have _h1314 : Nonempty ℚ := condition552
  propLogic69 _ _ _ _ _ Shared02.fact863 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact562 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic34 _ _ _ fact561 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h1319 : Nonempty TopologyByExample.Telophase := condition7
  have _h1320 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact761 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact564 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic34 _ _ _ fact563 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : ¬(Finite (sp39)) :=
  propLogic29 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(Countable (sp69)) :=
  have _h1329 : Nonempty TopologyByExample.Telophase := condition7
  have _h1330 : Nonempty ℚ := condition552
  propLogic28 _ _ _ Shared02.fact874 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact568 : ¬(Countable (sp39)) :=
  propLogic34 _ _ _ fact567 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : FirstCountableTopology (sp69) :=
  propLogic9 _ _ _ Shared02.fact880 Shared03.fact760 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact570 : FirstCountableTopology (sp39) :=
  propLogic32 _ _ _ fact569 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : SecondCountableTopology (sp69) :=
  propLogic9 _ _ _ Shared02.fact879 Shared03.fact764 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact572 : SecondCountableTopology (sp39) :=
  propLogic32 _ _ _ fact571 Shared01.fact803 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(BaireSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : T0Space (sp69) :=
  propLogic9 _ _ _ Shared02.fact892 Shared03.fact765 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact575 : T0Space (sp39) :=
  propLogic32 _ _ _ fact574 Shared01.fact806 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : TopologyByExample.TDSpace (sp69) :=
  propLogic9 _ _ _ Shared02.fact860 Shared03.fact762 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact577 : T1Space (sp69) :=
  propLogic9 _ _ _ Shared02.fact859 Shared03.fact757 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1352 : Nonempty TopologyByExample.Telophase := condition7
  have _h1353 : Nonempty ℚ := condition552
  propLogic56 _ _ _ Shared00.fact1302 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact579 : ¬(T2Space (sp69)) :=
  have _h1356 : Nonempty TopologyByExample.Telophase := condition7
  have _h1357 : Nonempty ℚ := condition552
  propLogic28 _ _ _ Shared00.fact1307 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact580 : TopologyByExample.SoberSpace (sp69) :=
  propLogic9 _ _ _ Shared01.fact994 Shared03.fact755 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact581 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp69)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h1364 : Nonempty TopologyByExample.Telophase := condition7
  have _h1365 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact735 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact583 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h1368 : Nonempty TopologyByExample.Telophase := condition7
  have _h1369 : Nonempty ℚ := condition552
  propLogic61 _ _ _ _ _ Shared03.fact763 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h1372 : Nonempty TopologyByExample.Telophase := condition7
  have _h1373 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact737 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h1376 : Nonempty TopologyByExample.Telophase := condition7
  have _h1377 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact736 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1380 : Nonempty TopologyByExample.Telophase := condition7
  have _h1381 : Nonempty ℚ := condition552
  propLogic28 _ _ _ Shared00.fact1309 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact587 : ¬(Finite (sp69)) :=
  have _h1384 : Nonempty TopologyByExample.Telophase := condition7
  have _h1385 : Nonempty ℚ := condition552
  propLogic37 _ _ _ Shared03.fact759 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact588 : ¬(BaireSpace (sp69)) :=
  have _h1388 : Nonempty TopologyByExample.Telophase := condition7
  have _h1389 : Nonempty ℚ := condition552
  propLogic64 _ _ _ _ _ _ _ Shared03.fact744 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact589 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic31 _ _ fact540 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition590 : Nonempty (sp69) := by
  have h1396 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1396
  have h1397 : Nonempty ℚ := condition552
  let : Nonempty ℚ := h1397
  have h1395 : Nonempty (sp69) := inferInstance
  exact h1395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition591 : Nonempty (sp39) := by
  have h1398 : Nonempty (sp69) := condition590
  let : Nonempty (sp69) := h1398
  have h1394 : Nonempty (sp39) := inferInstance
  exact h1394
private theorem fact592 : ¬(T1Space (sp21)) :=
  have _h1399 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1402 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact594 : ¬(T2Space (sp21)) :=
  have _h1405 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact595 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact545 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact596 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic31 _ _ fact546 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact597 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic31 _ _ fact547 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact598 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic31 _ _ fact548 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact599 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic31 _ _ fact549 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact550 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact551 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact602 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic31 _ _ fact554 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact603 : CompactSpace (sp21) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact604 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic31 _ _ fact558 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact605 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ fact560 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact606 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic31 _ _ fact562 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact564 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1434 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact609 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact566 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact610 : ¬(Countable (sp21)) :=
  propLogic31 _ _ fact568 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact611 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact570 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact612 : SecondCountableTopology (sp21) :=
  propLogic6 _ _ fact572 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact613 : ¬(BaireSpace (sp21)) :=
  propLogic31 _ _ fact573 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact614 : T0Space (sp21) :=
  propLogic6 _ _ fact575 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact615 : TopologyByExample.TDSpace (sp57) :=
  propLogic6 _ _ fact576 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact616 : TopologyByExample.TDSpace (sp42) :=
  propLogic53 _ _ _ Shared03.fact350 fact615 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact617 : ¬(T1Space (sp57)) :=
  have _h1454 : Nonempty (sp69) := condition590
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact618 : ¬(T1Space (sp42)) :=
  propLogic37 _ _ _ fact617 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact619 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact620 : ¬(T2Space (sp42)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact621 : TopologyByExample.DSpace (sp57) :=
  propLogic6 _ _ fact544 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact622 : TopologyByExample.DSpace (sp42) :=
  propLogic53 _ _ _ Shared03.fact329 fact621 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact623 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact346 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact624 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact347 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic28 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact626 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact627 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact628 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact629 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic31 _ _ fact553 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact630 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic37 _ _ _ fact629 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact631 : CompactSpace (sp57) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact632 : CompactSpace (sp42) :=
  propLogic53 _ _ _ Shared02.fact694 fact631 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact633 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic31 _ _ fact557 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact634 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic37 _ _ _ fact633 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact635 : ¬(PrespectralSpace (sp57)) :=
  propLogic31 _ _ fact559 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact636 : ¬(PrespectralSpace (sp42)) :=
  propLogic37 _ _ _ fact635 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact637 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic31 _ _ fact561 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact638 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic37 _ _ _ fact637 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact639 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic31 _ _ fact563 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic37 _ _ _ fact639 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact642 : ¬(Finite (sp42)) :=
  propLogic28 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact643 : ¬(Countable (sp57)) :=
  propLogic31 _ _ fact567 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact644 : ¬(Countable (sp42)) :=
  propLogic37 _ _ _ fact643 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact645 : FirstCountableTopology (sp57) :=
  propLogic6 _ _ fact569 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact646 : FirstCountableTopology (sp42) :=
  propLogic53 _ _ _ Shared03.fact335 fact645 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact647 : SecondCountableTopology (sp57) :=
  propLogic6 _ _ fact571 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact648 : SecondCountableTopology (sp42) :=
  propLogic53 _ _ _ Shared03.fact334 fact647 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact649 : ¬(BaireSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact320 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact650 : T0Space (sp57) :=
  propLogic6 _ _ fact574 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact651 : T0Space (sp42) :=
  propLogic53 _ _ _ Shared03.fact353 fact650 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1524 : Nonempty (sp69) := condition590
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact653 : ¬(T2Space (sp57)) :=
  have _h1527 : Nonempty (sp69) := condition590
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact654 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic6 _ _ fact581 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact655 : TopologyByExample.SoberSpace (sp57) :=
  propLogic6 _ _ fact580 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact656 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ fact582 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic31 _ _ fact583 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ fact584 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ fact585 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact660 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1542 : Nonempty (sp69) := condition590
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact661 : ¬(Finite (sp57)) :=
  propLogic31 _ _ fact587 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact662 : ¬(BaireSpace (sp57)) :=
  propLogic31 _ _ fact588 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact663 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(T1Space (sp43)) :=
  propLogic51 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(T2Space (sp43)) :=
  propLogic51 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : TopologyByExample.DSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact980 Shared01.fact795 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic51 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic54 _ _ _ Shared02.fact869 Shared01.fact792 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact675 : CompactSpace (sp43) :=
  propLogic54 _ _ _ Shared02.fact865 Shared01.fact790 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact676 : LocallyCompactSpace (sp43) :=
  propLogic54 _ _ _ Shared02.fact868 Shared01.fact801 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : ¬(PrespectralSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact678 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact885 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(Finite (sp43)) :=
  propLogic51 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(Countable (sp43)) :=
  propLogic52 _ _ _ Shared02.fact874 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : FirstCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared02.fact880 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : SecondCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared02.fact879 Shared01.fact803 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : ¬(BaireSpace (sp43)) :=
  propLogic51 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : T0Space (sp43) :=
  propLogic54 _ _ _ Shared02.fact892 Shared01.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : TopologyByExample.TDSpace (sp65) :=
  propLogic10 _ _ _ Shared01.fact290 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition688 : Nonempty TopologyByExample.ErdosSpace := by
  have h1599 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1599
private theorem fact689 : ¬(T1Space (sp65)) :=
  have _h1600 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1601 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1604 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1605 : Nonempty Prop := condition239
  propLogic67 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact691 : ¬(T2Space (sp65)) :=
  have _h1608 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1609 : Nonempty Prop := condition239
  propLogic29 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact692 : TopologyByExample.DSpace (sp65) :=
  propLogic10 _ _ _ Shared01.fact286 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact693 : TopologyByExample.WellFilteredSpace (sp65) :=
  have _h1614 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1615 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ Shared01.fact293 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact694 : TopologyByExample.SoberSpace (sp65) :=
  propLogic10 _ _ _ Shared01.fact283 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact695 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1620 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1621 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact268 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact696 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1624 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1625 : Nonempty Prop := condition239
  propLogic68 _ _ _ _ _ Shared01.fact291 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact697 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1628 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1629 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact271 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact698 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1632 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1633 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact280 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact699 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1636 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1637 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact284 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact700 : ¬(CompactSpace (sp65)) :=
  have _h1640 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1641 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact282 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact701 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1644 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1645 : Nonempty Prop := condition239
  propLogic99 _ _ _ Shared01.fact279 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact702 : ¬(PrespectralSpace (sp65)) :=
  have _h1648 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1649 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact270 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact703 : TopologyByExample.CoherentSpace (sp65) :=
  have _h1652 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1653 : Nonempty Prop := condition239
  propLogic134 _ _ _ _ _ Shared01.fact281 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1656 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1657 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact289 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1660 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1661 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact266 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact706 : ¬(Finite (sp65)) :=
  have _h1664 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1665 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact287 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact707 : ¬(Countable (sp65)) :=
  have _h1668 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1669 : Nonempty Prop := condition239
  propLogic34 _ _ _ Shared01.fact285 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact708 : FirstCountableTopology (sp65) :=
  propLogic10 _ _ _ Shared01.fact288 fact486 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact709 : SecondCountableTopology (sp65) :=
  propLogic10 _ _ _ Shared01.fact275 fact485 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact710 : ¬(BaireSpace (sp65)) :=
  have _h1676 : Nonempty TopologyByExample.ErdosSpace := condition688
  have _h1677 : Nonempty Prop := condition239
  propLogic96 _ _ _ _ _ _ _ Shared01.fact274 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact711 : T0Space (sp65) :=
  propLogic10 _ _ _ Shared01.fact292 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact712 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic31 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition713 : Nonempty TopologyByExample.RealScottSpace := by
  have h1685 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition714 : Nonempty (sp36) := by
  have h1686 : Nonempty TopologyByExample.RealScottSpace := condition713
  let : Nonempty TopologyByExample.RealScottSpace := h1686
  have h1684 : Nonempty (sp36) := inferInstance
  exact h1684
private theorem fact715 : ¬(T1Space (sp18)) :=
  have _h1687 : Nonempty (sp36) := condition714
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1690 : Nonempty (sp36) := condition714
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact717 : ¬(T2Space (sp18)) :=
  have _h1693 : Nonempty (sp36) := condition714
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact718 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic31 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact721 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic35 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact725 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic6 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact726 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact727 : LocallyCompactSpace (sp18) :=
  propLogic6 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact728 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact729 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1722 : Nonempty (sp36) := condition714
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact732 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact733 : ¬(Countable (sp18)) :=
  propLogic31 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact734 : ¬(FirstCountableTopology (sp18)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact735 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact736 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact737 : T0Space (sp18) :=
  propLogic6 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact738 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact539 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact739 : ¬(T1Space (sp26)) :=
  propLogic51 _ _ _ Shared03.fact542 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact533 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact741 : ¬(T2Space (sp26)) :=
  propLogic51 _ _ _ Shared03.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact742 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact530 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact537 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact745 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic51 _ _ _ Shared03.fact511 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact746 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact535 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact747 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact521 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact749 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared02.fact869 Shared03.fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact750 : CompactSpace (sp26) :=
  propLogic54 _ _ _ Shared02.fact865 Shared03.fact525 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact751 : LocallyCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared02.fact868 Shared03.fact534 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact752 : ¬(PrespectralSpace (sp26)) :=
  propLogic52 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact753 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic52 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic52 _ _ _ Shared02.fact885 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic51 _ _ _ Shared03.fact545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact756 : ¬(Finite (sp26)) :=
  propLogic51 _ _ _ Shared03.fact531 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact757 : ¬(Countable (sp26)) :=
  propLogic51 _ _ _ Shared03.fact529 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact758 : ¬(FirstCountableTopology (sp26)) :=
  propLogic51 _ _ _ Shared03.fact532 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact759 : ¬(SecondCountableTopology (sp26)) :=
  propLogic51 _ _ _ Shared03.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact760 : BaireSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact958 Shared03.fact520 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact761 : T0Space (sp26) :=
  propLogic54 _ _ _ Shared02.fact892 Shared03.fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp46)))
private theorem fact762 : TopologyByExample.TDSpace (sp30) :=
  propLogic6 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact763 : ¬(T1Space (sp30)) :=
  have _h1787 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact764 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1790 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact765 : ¬(T2Space (sp30)) :=
  have _h1793 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact766 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ fact117 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact767 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic31 _ _ fact119 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact768 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact121 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact769 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic30 _ _ fact123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact770 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic35 _ _ _ fact125 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact771 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact127 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact772 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ fact129 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact773 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ fact131 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact774 : CompactSpace (sp30) :=
  propLogic6 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact775 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ fact134 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact776 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact777 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic31 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact778 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact140 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact779 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1822 : Nonempty (sp49) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact780 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact781 : ¬(Countable (sp30)) :=
  propLogic31 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact782 : ¬(FirstCountableTopology (sp30)) :=
  propLogic31 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact783 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact784 : BaireSpace (sp30) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact785 : T0Space (sp30) :=
  propLogic6 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact786 : CompactSpace (sp60) :=
  propLogic10 _ _ _ Shared02.fact865 Shared03.fact524 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact787 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic52 _ _ _ Shared03.fact538 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact788 : ¬(T1Space (sp22)) :=
  propLogic51 _ _ _ Shared03.fact504 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact496 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : ¬(T2Space (sp22)) :=
  propLogic51 _ _ _ Shared03.fact505 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact791 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact493 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact792 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact506 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact793 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact794 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic51 _ _ _ Shared03.fact484 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact795 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact499 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact796 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact797 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact487 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact798 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact527 Shared03.fact491 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact799 : CompactSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact524 Shared03.fact489 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact800 : LocallyCompactSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact517 Shared03.fact497 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact801 : PrespectralSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact516 Shared03.fact490 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact802 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact803 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact498 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact804 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact507 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact805 : ¬(Finite (sp22)) :=
  propLogic51 _ _ _ Shared03.fact494 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact806 : ¬(Countable (sp22)) :=
  propLogic51 _ _ _ Shared03.fact492 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact807 : ¬(FirstCountableTopology (sp22)) :=
  propLogic52 _ _ _ Shared03.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact808 : ¬(SecondCountableTopology (sp22)) :=
  propLogic51 _ _ _ Shared03.fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact809 : BaireSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact911 Shared03.fact486 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact810 : T0Space (sp22) :=
  propLogic54 _ _ _ Shared03.fact540 Shared03.fact503 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition811 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1887 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1887
private theorem fact812 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h1888 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1889 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact509 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact813 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h1892 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1893 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ _ _ Shared03.fact603 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact814 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h1896 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1897 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact513 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact815 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h1900 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1901 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact512 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact816 : CompactSpace (sp56) :=
  propLogic9 _ _ _ Shared03.fact367 Shared03.fact524 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h1906 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1907 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic28 _ _ _ Shared03.fact379 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact818 : ¬(Finite (sp56)) :=
  have _h1910 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1911 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact819 : ¬(Countable (sp56)) :=
  have _h1914 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  have _h1915 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared03.fact595 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact820 : ¬(SecondCountableTopology (sp56)) :=
  have _h1918 : Nonempty TopologyByExample.PosetTwoZeros := condition811
  propLogic20 _ _ Shared03.fact605 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact821 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact540 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact822 : ¬(T1Space (sp20)) :=
  have _h1923 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact823 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1926 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact824 : ¬(T2Space (sp20)) :=
  have _h1929 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact825 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact545 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact826 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact546 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact827 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact547 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact828 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic30 _ _ fact548 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact829 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic35 _ _ _ fact549 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact830 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact550 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact831 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact551 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact832 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact554 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact833 : ¬(CompactSpace (sp20)) :=
  propLogic31 _ _ fact556 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact834 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact558 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact835 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact560 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact836 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic31 _ _ fact562 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact837 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact564 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact838 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1958 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact839 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact566 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact840 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact568 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact841 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact570 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact842 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact572 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact843 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact844 : T0Space (sp20) :=
  propLogic6 _ _ fact575 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact845 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic21 _ _ fact589 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact846 : ¬(T1Space (sp14)) :=
  propLogic1 _ _ fact845 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp14)))
private theorem fact847 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic21 _ _ fact606 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact848 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic1 _ _ fact847 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp14)))
private theorem fact849 : TopologyByExample.PathPreconnectedSpace (sp14) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact850 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h1985 : Nonempty (sp39) := condition591
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact851 : ¬(TopologyByExample.ArcConnectedSpace (sp14)) :=
  propLogic20 _ _ fact850 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact852 : ¬(T2Space (sp14)) :=
  propLogic27 _ _ _ fact849 fact851 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp14)))
private theorem fact853 : TopologyByExample.DSpace (sp14) :=
  propLogic23 _ _ fact595 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact854 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic21 _ _ fact596 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact855 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic21 _ _ fact597 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact856 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic20 _ _ fact598 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic97 _ _ _ fact599 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact858 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic21 _ _ fact600 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact859 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic21 _ _ fact601 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact860 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic21 _ _ fact602 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact861 : CompactSpace (sp14) :=
  propLogic23 _ _ fact603 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact862 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic21 _ _ fact604 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact863 : ¬(PrespectralSpace (sp14)) :=
  propLogic21 _ _ fact605 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic21 _ _ fact607 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact865 : PreconnectedSpace (sp14) :=
  propLogic5 _ _ fact849 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp14)))
private theorem fact866 : ¬(IndiscreteTopology (sp14)) :=
  propLogic3 _ _ fact864 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp14)))
private theorem fact867 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic45 _ _ _ fact865 fact866 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp14)))
private theorem fact868 : ¬(Finite (sp14)) :=
  propLogic21 _ _ fact609 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact869 : ¬(Countable (sp14)) :=
  propLogic21 _ _ fact610 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact870 : FirstCountableTopology (sp14) :=
  propLogic23 _ _ fact611 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact871 : SecondCountableTopology (sp14) :=
  propLogic23 _ _ fact612 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact872 : BaireSpace (sp14) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact873 : T0Space (sp14) :=
  propLogic23 _ _ fact614 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact874 : TopologyByExample.TDSpace (sp23) :=
  propLogic6 _ _ fact616 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition875 : Nonempty (CofiniteTopology ℕ) := by
  have h2036 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2036
  have h2035 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2036
    exact (inferInstance))
  exact h2035
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition876 : Nonempty (sp42) := by
  have h2037 : Nonempty (CofiniteTopology ℕ) := condition875
  let : Nonempty (CofiniteTopology ℕ) := h2037
  have h2034 : Nonempty (sp42) := inferInstance
  exact h2034
private theorem fact877 : ¬(T1Space (sp23)) :=
  have _h2038 : Nonempty (sp42) := condition876
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact878 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2041 : Nonempty (sp42) := condition876
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact879 : ¬(T2Space (sp23)) :=
  have _h2044 : Nonempty (sp42) := condition876
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact880 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact622 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ fact623 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact882 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ fact624 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ fact625 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact884 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic35 _ _ _ fact626 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact885 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ fact627 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact886 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ fact628 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact887 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic31 _ _ fact630 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact888 : CompactSpace (sp23) :=
  propLogic6 _ _ fact632 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact889 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic31 _ _ fact634 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact890 : ¬(PrespectralSpace (sp23)) :=
  propLogic31 _ _ fact636 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact891 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic31 _ _ fact638 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact892 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic31 _ _ fact640 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2073 : Nonempty (sp42) := condition876
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact894 : ¬(Finite (sp23)) :=
  propLogic31 _ _ fact642 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact895 : ¬(Countable (sp23)) :=
  propLogic31 _ _ fact644 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact896 : FirstCountableTopology (sp23) :=
  propLogic6 _ _ fact646 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact897 : SecondCountableTopology (sp23) :=
  propLogic6 _ _ fact648 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact898 : BaireSpace (sp23) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact899 : T0Space (sp23) :=
  propLogic6 _ _ fact651 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact900 : TopologyByExample.TDSpace (sp40) :=
  propLogic6 _ _ Shared02.fact891 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition901 : Nonempty TopologyByExample.NatUpperSpace := by
  have h2092 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h2092
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition902 : Nonempty (sp59) := by
  have h2091 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2091
  have h2093 : Nonempty TopologyByExample.NatUpperSpace := condition901
  let : Nonempty TopologyByExample.NatUpperSpace := h2093
  have h2090 : Nonempty (sp59) := inferInstance
  exact h2090
private theorem fact903 : ¬(T1Space (sp40)) :=
  have _h2094 : Nonempty (sp59) := condition902
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2097 : Nonempty (sp59) := condition902
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact905 : ¬(T2Space (sp40)) :=
  have _h2100 : Nonempty (sp59) := condition902
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact906 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact876 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact907 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact897 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact890 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ Shared02.fact856 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic35 _ _ _ Shared02.fact888 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact857 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact862 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact913 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic6 _ _ Shared02.fact870 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact914 : CompactSpace (sp40) :=
  propLogic6 _ _ Shared02.fact866 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact915 : LocallyCompactSpace (sp40) :=
  propLogic6 _ _ Shared02.fact884 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact916 : ¬(PrespectralSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact867 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact917 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact864 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact886 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2129 : Nonempty (sp59) := condition902
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact920 : ¬(Finite (sp40)) :=
  propLogic31 _ _ Shared02.fact878 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact921 : ¬(Countable (sp40)) :=
  propLogic31 _ _ Shared02.fact875 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact922 : FirstCountableTopology (sp40) :=
  propLogic6 _ _ Shared02.fact881 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact923 : SecondCountableTopology (sp40) :=
  propLogic6 _ _ Shared02.fact889 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact924 : BaireSpace (sp40) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact925 : T0Space (sp40) :=
  propLogic6 _ _ Shared02.fact893 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact926 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic31 _ _ fact663 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition927 : Nonempty (sp43) := by
  have h2147 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2147
  have h2146 : Nonempty (sp43) := inferInstance
  exact h2146
private theorem fact928 : ¬(T1Space (sp24)) :=
  have _h2148 : Nonempty (sp43) := condition927
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact929 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2151 : Nonempty (sp43) := condition927
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact930 : ¬(T2Space (sp24)) :=
  have _h2154 : Nonempty (sp43) := condition927
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact931 : TopologyByExample.DSpace (sp24) :=
  propLogic6 _ _ fact667 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact932 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact668 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact933 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact669 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact934 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic30 _ _ fact670 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact935 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic35 _ _ _ fact671 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact936 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact672 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact937 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic31 _ _ fact673 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact938 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic6 _ _ fact674 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact939 : CompactSpace (sp24) :=
  propLogic6 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact940 : LocallyCompactSpace (sp24) :=
  propLogic6 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact941 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact942 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic31 _ _ fact678 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact943 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact679 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact944 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2183 : Nonempty (sp43) := condition927
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact945 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact681 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact946 : ¬(Countable (sp24)) :=
  propLogic31 _ _ fact682 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact947 : FirstCountableTopology (sp24) :=
  propLogic6 _ _ fact683 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact948 : SecondCountableTopology (sp24) :=
  propLogic6 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact949 : BaireSpace (sp24) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact950 : T0Space (sp24) :=
  propLogic6 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact951 : TopologyByExample.TDSpace (sp61) :=
  propLogic23 _ _ Shared02.fact860 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact952 : ¬(T1Space (sp61)) :=
  have _h2200 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact953 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2203 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact954 : ¬(T2Space (sp61)) :=
  have _h2206 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact955 : TopologyByExample.DSpace (sp61) :=
  propLogic23 _ _ Shared01.fact980 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact956 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic23 _ _ Shared00.fact1308 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact957 : TopologyByExample.SoberSpace (sp61) :=
  propLogic23 _ _ Shared01.fact994 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact958 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic21 _ _ Shared02.fact854 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact959 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic21 _ _ Shared02.fact887 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact960 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic21 _ _ Shared02.fact853 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact961 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic21 _ _ Shared02.fact861 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact962 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic23 _ _ Shared02.fact869 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact963 : CompactSpace (sp61) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact964 : LocallyCompactSpace (sp61) :=
  propLogic23 _ _ Shared02.fact868 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact965 : ¬(PrespectralSpace (sp61)) :=
  propLogic21 _ _ Shared02.fact852 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact966 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic21 _ _ Shared02.fact863 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic21 _ _ Shared02.fact885 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact968 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2235 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact969 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic62 _ _ _ Shared02.fact871 Shared02.fact873 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact970 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic12 _ _ _ Shared02.fact892 fact969 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact971 : ¬(Finite (sp61)) :=
  propLogic21 _ _ fact970 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact972 : ¬(Countable (sp61)) :=
  propLogic21 _ _ Shared02.fact874 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact973 : FirstCountableTopology (sp61) :=
  propLogic23 _ _ Shared02.fact880 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact974 : SecondCountableTopology (sp61) :=
  propLogic23 _ _ Shared02.fact879 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact975 : BaireSpace (sp61) :=
  propLogic23 _ _ Shared01.fact958 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact976 : T0Space (sp61) :=
  propLogic23 _ _ Shared02.fact892 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact977 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic23 _ _ Shared02.fact105 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact978 : FirstCountableTopology (sp52) :=
  propLogic23 _ _ Shared02.fact129 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact979 : SecondCountableTopology (sp52) :=
  propLogic23 _ _ Shared02.fact87 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact980 : SecondCountableTopology (sp54) :=
  propLogic23 _ _ Shared02.fact87 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact981 : SecondCountableTopology (sp34) :=
  propLogic23 _ _ fact980 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact982 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact137 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact983 : ¬(T1Space (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1031 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1021 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact985 : ¬(T2Space (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1033 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact986 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact962 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact987 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact984 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact988 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact985 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact989 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic37 _ _ _ Shared02.fact89 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact990 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact975 Shared02.fact136 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact98 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact992 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact993 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact95 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact994 : ¬(CompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact125 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact995 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact996 : ¬(PrespectralSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact997 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1004 Shared02.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact132 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1037 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1000 : ¬(Finite (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1018 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1001 : ¬(Countable (sp48)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1002 : FirstCountableTopology (sp48) :=
  propLogic53 _ _ _ Shared03.fact967 Shared02.fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1003 : SecondCountableTopology (sp48) :=
  propLogic53 _ _ _ Shared03.fact1026 Shared02.fact87 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1004 : ¬(BaireSpace (sp48)) :=
  propLogic37 _ _ _ Shared02.fact901 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1005 : T0Space (sp48) :=
  propLogic53 _ _ _ Shared03.fact983 Shared02.fact82 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1006 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact137 («conditional_rule.sum-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1007 : ¬(T1Space (sp45)) :=
  propLogic28 _ _ _ Shared02.fact463 («conditional_rule.sum-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic28 _ _ _ Shared02.fact458 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1009 : ¬(T2Space (sp45)) :=
  propLogic28 _ _ _ Shared02.fact464 («conditional_rule.sum-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1010 : TopologyByExample.DSpace (sp45) :=
  propLogic53 _ _ _ Shared02.fact455 Shared02.fact122 («conditional_rule.sum-d-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1011 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic53 _ _ _ Shared02.fact466 Shared02.fact121 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1012 : TopologyByExample.SoberSpace (sp45) :=
  propLogic53 _ _ _ Shared02.fact461 Shared02.fact120 («conditional_rule.sum-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic37 _ _ _ Shared02.fact89 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1014 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic18 _ _ _ Shared02.fact452 Shared02.fact455 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1015 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic53 _ _ _ fact1014 Shared02.fact136 («conditional_rule.sum-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1016 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact98 («conditional_rule.sum-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1018 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact95 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1019 : ¬(CompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact125 («conditional_rule.sum-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1020 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1021 : ¬(PrespectralSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1022 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic28 _ _ _ Shared02.fact171 («conditional_rule.sum-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic28 _ _ _ Shared02.fact459 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1024 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic28 _ _ _ Shared02.fact467 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1025 : ¬(Finite (sp45)) :=
  propLogic28 _ _ _ Shared02.fact456 («conditional_rule.sum-finite» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1026 : ¬(Countable (sp45)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1027 : FirstCountableTopology (sp45) :=
  propLogic53 _ _ _ Shared02.fact457 Shared02.fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1028 : SecondCountableTopology (sp45) :=
  propLogic53 _ _ _ Shared02.fact460 Shared02.fact87 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1029 : ¬(BaireSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact901 («conditional_rule.sum-baire» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1030 : T0Space (sp45) :=
  propLogic53 _ _ _ Shared02.fact253 Shared02.fact82 («conditional_rule.sum-t0» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp68)))
private theorem fact1031 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact274 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1032 : ¬(T1Space (sp47)) :=
  propLogic28 _ _ _ Shared03.fact276 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1034 : ¬(T2Space (sp47)) :=
  propLogic28 _ _ _ Shared03.fact277 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1035 : TopologyByExample.DSpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact263 Shared02.fact122 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1036 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact265 Shared02.fact121 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1037 : TopologyByExample.SoberSpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact264 Shared02.fact120 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1038 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic28 _ _ _ Shared03.fact259 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1039 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact272 Shared02.fact136 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1040 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact98 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1041 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1042 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact95 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1043 : ¬(CompactSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact125 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1044 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1045 : ¬(PrespectralSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1046 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact268 Shared02.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1047 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact132 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1048 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact279 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1049 : ¬(Finite (sp47)) :=
  propLogic28 _ _ _ Shared03.fact270 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1050 : ¬(Countable (sp47)) :=
  propLogic28 _ _ _ Shared03.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1051 : ¬(FirstCountableTopology (sp47)) :=
  propLogic28 _ _ _ Shared03.fact258 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1052 : ¬(SecondCountableTopology (sp47)) :=
  propLogic28 _ _ _ Shared03.fact273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1053 : ¬(BaireSpace (sp47)) :=
  propLogic37 _ _ _ Shared02.fact901 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1054 : T0Space (sp47) :=
  propLogic53 _ _ _ Shared03.fact275 Shared02.fact82 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp68)))
private theorem fact1055 : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact1056 : TopologyByExample.TDSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic5 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1057 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic53 _ _ _ Shared01.fact325 fact1056 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1058 : TopologyByExample.TDSpace (sp13) :=
  propLogic9 _ _ _ fact1057 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1059 : T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic53 _ _ _ Shared01.fact324 fact1055 («conditional_rule.sum-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1060 : T1Space (sp13) :=
  propLogic9 _ _ _ fact1059 Shared03.fact452 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1061 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h2422 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2422
  have h2423 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2422
    exact (inferInstance))
  let : Nonempty Bool := h2423
  have h2421 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h2422
    let h_nonempty := h2423
    exact (inferInstance))
  exact h2421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1062 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := by
  have h2424 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1061
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h2424
  have h2420 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := inferInstance
  exact h2420
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2425 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2426 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic60 _ _ _ Shared03.fact443 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1064 : ¬(T2Space (sp13)) :=
  have _h2429 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2430 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact460 («conditional_rule.product-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1065 : TopologyByExample.DSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic5 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1066 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic53 _ _ _ Shared01.fact337 fact1065 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1067 : TopologyByExample.DSpace (sp13) :=
  propLogic9 _ _ _ fact1066 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  have _h2439 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2440 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ _ _ Shared03.fact442 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  have _h2443 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2444 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact450 («conditional_rule.product-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp13)) :=
  have _h2447 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2448 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact418 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  have _h2451 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2452 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp13)) :=
  have _h2455 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2456 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact422 («conditional_rule.product-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp13)) :=
  have _h2459 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2460 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact421 («conditional_rule.product-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1074 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact1075 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic53 _ _ _ Shared01.fact334 fact1074 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1076 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic9 _ _ _ fact1075 Shared03.fact434 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1077 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact330 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1078 : ¬(CompactSpace (sp13)) :=
  have _h2469 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2470 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1077 («conditional_rule.product-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1079 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) := TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
private theorem fact1080 : ¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic37 _ _ _ fact1079 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1081 : ¬(LocallyCompactSpace (sp13)) :=
  have _h2475 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2476 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic56 _ _ _ fact1080 («conditional_rule.product-locally-compact-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1082 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact319 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1083 : ¬(PrespectralSpace (sp13)) :=
  have _h2481 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2482 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1082 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1085 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  have _h2487 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2488 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic69 _ _ _ _ _ fact1084 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1086 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  have _h2493 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2494 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1086 («conditional_rule.product-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2497 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2498 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact464 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1089 : ¬(Finite (sp13)) :=
  have _h2501 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2502 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic37 _ _ _ Shared03.fact439 («conditional_rule.product-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1090 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic28 _ _ _ Shared01.fact336 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1091 : ¬(Countable (sp13)) :=
  have _h2507 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2508 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic28 _ _ _ fact1090 («conditional_rule.product-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1092 : ¬(FirstCountableTopology (sp13)) :=
  have _h2511 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  propLogic20 _ _ Shared03.fact417 («conditional_rule.product-first-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1093 : ¬(SecondCountableTopology (sp13)) :=
  have _h2514 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  propLogic20 _ _ Shared03.fact448 («conditional_rule.product-second-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1094 : ¬(BaireSpace (sp13)) :=
  have _h2517 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1062
  have _h2518 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic64 _ _ _ _ _ _ _ Shared03.fact424 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1095 : T0Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic5 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1096 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic53 _ _ _ Shared01.fact343 fact1095 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1097 : T0Space (sp13) :=
  propLogic9 _ _ _ fact1096 Shared03.fact455 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1098 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1099 : ¬(T1Space (sp3)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1100 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1101 : ¬(T2Space (sp3)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1102 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact964 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1103 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact994 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1104 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact987 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1105 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1106 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact980 Shared00.fact111 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1107 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1108 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1109 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1110 : ¬(CompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1111 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1112 : ¬(PrespectralSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1113 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact961 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1115 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1116 : ¬(Finite (sp3)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1117 : ¬(Countable (sp3)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1118 : FirstCountableTopology (sp3) :=
  propLogic53 _ _ _ Shared03.fact972 fact978 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1119 : ¬(SecondCountableTopology (sp3)) :=
  propLogic28 _ _ _ Shared03.fact982 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1120 : BaireSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact958 Shared00.fact89 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1121 : T0Space (sp3) :=
  propLogic53 _ _ _ Shared03.fact992 Shared00.fact115 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1122 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic28 _ _ _ fact982 («conditional_rule.sum-t-d» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1123 : ¬(T1Space (sp28)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-t1» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact377 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1125 : ¬(T2Space (sp28)) :=
  propLogic37 _ _ _ Shared03.fact388 («conditional_rule.sum-t2» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1126 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic28 _ _ _ fact986 («conditional_rule.sum-d-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1127 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic28 _ _ _ fact987 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1128 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic28 _ _ _ fact988 («conditional_rule.sum-sober» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic28 _ _ _ fact989 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1130 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic53 _ _ _ fact990 Shared03.fact382 («conditional_rule.sum-scott» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1131 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic28 _ _ _ fact991 («conditional_rule.sum-b-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1132 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic28 _ _ _ fact992 («conditional_rule.sum-c-space» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1133 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic28 _ _ _ fact993 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1134 : ¬(CompactSpace (sp28)) :=
  propLogic28 _ _ _ fact994 («conditional_rule.sum-compact» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1135 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic28 _ _ _ fact995 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1136 : ¬(PrespectralSpace (sp28)) :=
  propLogic28 _ _ _ fact996 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact366 («conditional_rule.sum-coherent» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact379 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1140 : ¬(Finite (sp28)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-finite» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1141 : ¬(Countable (sp28)) :=
  propLogic28 _ _ _ fact1001 («conditional_rule.sum-countable» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1142 : FirstCountableTopology (sp28) :=
  propLogic53 _ _ _ fact1002 Shared03.fact375 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1143 : SecondCountableTopology (sp28) :=
  propLogic53 _ _ _ fact1003 Shared03.fact383 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1144 : ¬(BaireSpace (sp28)) :=
  propLogic28 _ _ _ fact1004 («conditional_rule.sum-baire» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1145 : T0Space (sp28) :=
  propLogic53 _ _ _ fact1005 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp48)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1146 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1147 : ¬(T1Space (sp1)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1149 : ¬(T2Space (sp1)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1150 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1285 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1151 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1311 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1152 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1305 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1154 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic53 _ _ _ Shared01.fact1296 Shared00.fact111 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1156 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1157 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1158 : ¬(CompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1159 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1160 : ¬(PrespectralSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact1283 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1164 : ¬(Finite (sp1)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1165 : ¬(Countable (sp1)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1166 : FirstCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared01.fact1290 fact978 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1167 : SecondCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared01.fact1303 fact979 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1168 : BaireSpace (sp1) :=
  propLogic53 _ _ _ Shared01.fact1280 Shared00.fact89 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1169 : T0Space (sp1) :=
  propLogic53 _ _ _ Shared01.fact1309 Shared00.fact115 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1171 : ¬(T1Space (sp8)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1173 : ¬(T2Space (sp8)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1174 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1265 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1175 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1282 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1176 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1277 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1178 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic53 _ _ _ Shared00.fact1273 Shared00.fact111 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1179 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1180 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1181 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1182 : ¬(CompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1183 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1184 : ¬(PrespectralSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1185 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic53 _ _ _ Shared00.fact1263 fact977 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1188 : ¬(Finite (sp8)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1189 : ¬(Countable (sp8)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1190 : FirstCountableTopology (sp8) :=
  propLogic53 _ _ _ Shared00.fact1268 fact978 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1191 : ¬(SecondCountableTopology (sp8)) :=
  propLogic28 _ _ _ Shared00.fact1275 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1192 : BaireSpace (sp8) :=
  propLogic53 _ _ _ Shared00.fact1256 Shared00.fact89 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1193 : T0Space (sp8) :=
  propLogic53 _ _ _ Shared00.fact1280 Shared00.fact115 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1194 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1195 : ¬(T1Space (sp6)) :=
  propLogic37 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1197 : ¬(T2Space (sp6)) :=
  propLogic37 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1198 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic28 _ _ _ Shared02.fact1124 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic28 _ _ _ Shared02.fact1152 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic28 _ _ _ Shared02.fact1146 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic37 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1202 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact1136 Shared00.fact111 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1205 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1206 : ¬(CompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1207 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1208 : ¬(PrespectralSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1209 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact1121 fact977 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1212 : ¬(Finite (sp6)) :=
  propLogic37 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1213 : ¬(Countable (sp6)) :=
  propLogic37 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1214 : FirstCountableTopology (sp6) :=
  propLogic53 _ _ _ Shared02.fact1131 fact978 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1215 : SecondCountableTopology (sp6) :=
  propLogic53 _ _ _ Shared02.fact1141 fact979 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1216 : BaireSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact1114 Shared00.fact89 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1217 : T0Space (sp6) :=
  propLogic53 _ _ _ Shared02.fact1150 Shared00.fact115 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact1218 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1219 : ¬(T1Space (sp5)) :=
  propLogic37 _ _ _ Shared00.fact500 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic37 _ _ _ Shared00.fact493 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1221 : ¬(T2Space (sp5)) :=
  propLogic37 _ _ _ Shared00.fact501 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1222 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact542 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1223 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1224 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact577 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic37 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1226 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic53 _ _ _ Shared01.fact568 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1227 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1228 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1229 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1230 : CompactSpace (sp5) :=
  propLogic53 _ _ _ Shared01.fact540 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1231 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1232 : ¬(PrespectralSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1233 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic28 _ _ _ Shared01.fact539 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1234 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic37 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1236 : ¬(Finite (sp5)) :=
  propLogic37 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1237 : ¬(Countable (sp5)) :=
  propLogic37 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1238 : FirstCountableTopology (sp5) :=
  propLogic53 _ _ _ Shared01.fact551 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1239 : ¬(SecondCountableTopology (sp5)) :=
  propLogic28 _ _ _ Shared01.fact575 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1240 : ¬(BaireSpace (sp5)) :=
  propLogic37 _ _ _ Shared00.fact481 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1241 : T0Space (sp5) :=
  propLogic53 _ _ _ Shared01.fact584 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp54)))
private theorem fact1242 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1243 : ¬(T1Space (sp9)) :=
  propLogic37 _ _ _ Shared00.fact500 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact493 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1245 : ¬(T2Space (sp9)) :=
  propLogic37 _ _ _ Shared00.fact501 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1246 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact511 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1247 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact543 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1248 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact537 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1249 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic37 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1250 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic53 _ _ _ Shared00.fact528 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1251 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1252 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1253 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1254 : CompactSpace (sp9) :=
  propLogic53 _ _ _ Shared00.fact508 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1255 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1256 : ¬(PrespectralSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1257 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact507 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1258 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1259 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1260 : ¬(Finite (sp9)) :=
  propLogic37 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1261 : ¬(Countable (sp9)) :=
  propLogic37 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1262 : FirstCountableTopology (sp9) :=
  propLogic53 _ _ _ Shared00.fact519 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1263 : SecondCountableTopology (sp9) :=
  propLogic53 _ _ _ Shared00.fact532 fact980 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1264 : ¬(BaireSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact481 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1265 : T0Space (sp9) :=
  propLogic53 _ _ _ Shared00.fact541 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1266 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1267 : ¬(T1Space (sp2)) :=
  propLogic37 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1268 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1269 : ¬(T2Space (sp2)) :=
  propLogic37 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1270 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic28 _ _ _ Shared02.fact1166 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1271 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic28 _ _ _ Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1272 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic28 _ _ _ Shared02.fact1179 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1273 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic37 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1274 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic53 _ _ _ Shared02.fact1174 Shared02.fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1275 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1276 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1277 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1278 : CompactSpace (sp2) :=
  propLogic53 _ _ _ Shared02.fact1164 Shared02.fact109 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1279 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1280 : ¬(PrespectralSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1281 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic28 _ _ _ Shared02.fact1159 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1282 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1283 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1284 : ¬(Finite (sp2)) :=
  propLogic37 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1285 : ¬(Countable (sp2)) :=
  propLogic37 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1286 : FirstCountableTopology (sp2) :=
  propLogic53 _ _ _ Shared02.fact1169 Shared02.fact131 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1287 : SecondCountableTopology (sp2) :=
  propLogic53 _ _ _ Shared02.fact1177 fact981 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1288 : BaireSpace (sp2) :=
  propLogic53 _ _ _ Shared02.fact1156 Shared02.fact101 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1289 : T0Space (sp2) :=
  propLogic53 _ _ _ Shared02.fact1182 Shared02.fact150 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp34)))
private theorem fact1290 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1291 : ¬(T1Space (sp4)) :=
  propLogic37 _ _ _ Shared00.fact500 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1292 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact493 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1293 : ¬(T2Space (sp4)) :=
  propLogic37 _ _ _ Shared00.fact501 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1294 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact505 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1295 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1296 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact525 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1297 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic37 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1298 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic53 _ _ _ Shared01.fact517 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1299 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1300 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1301 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1302 : CompactSpace (sp4) :=
  propLogic53 _ _ _ Shared01.fact501 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1303 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1304 : ¬(PrespectralSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1305 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic53 _ _ _ Shared01.fact500 Shared02.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic37 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1308 : ¬(Finite (sp4)) :=
  propLogic37 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1309 : ¬(Countable (sp4)) :=
  propLogic37 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1310 : FirstCountableTopology (sp4) :=
  propLogic53 _ _ _ Shared01.fact512 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1311 : ¬(SecondCountableTopology (sp4)) :=
  propLogic28 _ _ _ Shared01.fact519 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1312 : ¬(BaireSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact481 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1313 : T0Space (sp4) :=
  propLogic53 _ _ _ Shared01.fact529 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp54)))
private theorem fact1314 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1315 : ¬(T1Space (sp12)) :=
  propLogic37 _ _ _ Shared00.fact500 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic37 _ _ _ Shared00.fact493 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1317 : ¬(T2Space (sp12)) :=
  propLogic37 _ _ _ Shared00.fact501 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact521 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact543 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1320 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact538 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic37 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1322 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact531 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1325 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1326 : CompactSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact518 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1327 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1328 : ¬(PrespectralSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact517 Shared02.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic37 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic37 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1332 : ¬(Finite (sp12)) :=
  propLogic37 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1333 : ¬(Countable (sp12)) :=
  propLogic37 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1334 : FirstCountableTopology (sp12) :=
  propLogic53 _ _ _ Shared02.fact527 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1335 : SecondCountableTopology (sp12) :=
  propLogic53 _ _ _ Shared02.fact533 fact980 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1336 : ¬(BaireSpace (sp12)) :=
  propLogic37 _ _ _ Shared00.fact481 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1337 : T0Space (sp12) :=
  propLogic53 _ _ _ Shared02.fact541 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp54)))
private theorem fact1338 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1339 : ¬(T1Space (sp7)) :=
  propLogic37 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1341 : ¬(T2Space (sp7)) :=
  propLogic37 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1342 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ _ Shared03.fact1050 («conditional_rule.sum-d-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1343 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ _ Shared03.fact1057 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1344 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ _ Shared03.fact1055 («conditional_rule.sum-sober» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic37 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1346 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic53 _ _ _ Shared03.fact1053 Shared02.fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1347 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1348 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1349 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1350 : CompactSpace (sp7) :=
  propLogic53 _ _ _ Shared03.fact1049 Shared02.fact109 («conditional_rule.sum-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1351 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1352 : ¬(PrespectralSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1353 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic53 _ _ _ Shared03.fact1047 Shared02.fact107 («conditional_rule.sum-coherent» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1355 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1356 : ¬(Finite (sp7)) :=
  propLogic37 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1357 : ¬(Countable (sp7)) :=
  propLogic37 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1358 : FirstCountableTopology (sp7) :=
  propLogic53 _ _ _ Shared03.fact1051 Shared02.fact131 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1359 : SecondCountableTopology (sp7) :=
  propLogic53 _ _ _ Shared03.fact1054 fact981 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1360 : BaireSpace (sp7) :=
  propLogic53 _ _ _ Shared03.fact1045 Shared02.fact101 («conditional_rule.sum-baire» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1361 : T0Space (sp7) :=
  propLogic53 _ _ _ Shared03.fact1056 Shared02.fact150 («conditional_rule.sum-t0» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp34)))
private theorem fact1362 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic52 _ _ _ Shared01.fact1270 («conditional_rule.sum-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1363 : ¬(T1Space (sp0)) :=
  propLogic52 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1364 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic51 _ _ _ fact1063 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1365 : ¬(T2Space (sp0)) :=
  propLogic51 _ _ _ fact1064 («conditional_rule.sum-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1366 : TopologyByExample.DSpace (sp0) :=
  propLogic54 _ _ _ Shared01.fact1269 fact1067 («conditional_rule.sum-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1367 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic51 _ _ _ fact1068 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1368 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic51 _ _ _ fact1069 («conditional_rule.sum-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic51 _ _ _ fact1070 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic51 _ _ _ fact1071 («conditional_rule.sum-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic51 _ _ _ fact1072 («conditional_rule.sum-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic51 _ _ _ fact1073 («conditional_rule.sum-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1373 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic54 _ _ _ Shared01.fact1267 fact1076 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1374 : ¬(CompactSpace (sp0)) :=
  propLogic51 _ _ _ fact1078 («conditional_rule.sum-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1375 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic51 _ _ _ fact1081 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1376 : ¬(PrespectralSpace (sp0)) :=
  propLogic51 _ _ _ fact1083 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1377 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic51 _ _ _ fact1085 («conditional_rule.sum-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic51 _ _ _ fact1087 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic51 _ _ _ fact1088 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1380 : ¬(Finite (sp0)) :=
  propLogic51 _ _ _ fact1089 («conditional_rule.sum-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1381 : ¬(Countable (sp0)) :=
  propLogic51 _ _ _ fact1091 («conditional_rule.sum-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1382 : ¬(FirstCountableTopology (sp0)) :=
  propLogic51 _ _ _ fact1092 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1383 : ¬(SecondCountableTopology (sp0)) :=
  propLogic51 _ _ _ fact1093 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1384 : ¬(BaireSpace (sp0)) :=
  propLogic51 _ _ _ fact1094 («conditional_rule.sum-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1385 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared01.fact1272 fact1097 («conditional_rule.sum-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp13)))
private theorem fact1386 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic28 _ _ _ fact1031 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1387 : ¬(T1Space (sp25)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-t1» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact377 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1389 : ¬(T2Space (sp25)) :=
  propLogic37 _ _ _ Shared03.fact388 («conditional_rule.sum-t2» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1390 : TopologyByExample.DSpace (sp25) :=
  propLogic53 _ _ _ fact1035 Shared03.fact373 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1391 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic53 _ _ _ fact1036 Shared03.fact389 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1392 : TopologyByExample.SoberSpace (sp25) :=
  propLogic53 _ _ _ fact1037 Shared03.fact384 («conditional_rule.sum-sober» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic28 _ _ _ fact1038 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1394 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic53 _ _ _ fact1039 Shared03.fact382 («conditional_rule.sum-scott» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic28 _ _ _ fact1040 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic28 _ _ _ fact1041 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1397 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1042 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1398 : ¬(CompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1043 («conditional_rule.sum-compact» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1399 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1044 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1400 : ¬(PrespectralSpace (sp25)) :=
  propLogic28 _ _ _ fact1045 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1401 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact366 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact379 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1403 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1404 : ¬(Finite (sp25)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-finite» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1405 : ¬(Countable (sp25)) :=
  propLogic28 _ _ _ fact1050 («conditional_rule.sum-countable» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1406 : ¬(FirstCountableTopology (sp25)) :=
  propLogic28 _ _ _ fact1051 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1407 : ¬(SecondCountableTopology (sp25)) :=
  propLogic28 _ _ _ fact1052 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1408 : ¬(BaireSpace (sp25)) :=
  propLogic28 _ _ _ fact1053 («conditional_rule.sum-baire» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1409 : T0Space (sp25) :=
  propLogic53 _ _ _ fact1054 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1410 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ _ fact1006 («conditional_rule.sum-t-d» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1411 : ¬(T1Space (sp15)) :=
  propLogic37 _ _ _ Shared01.fact249 («conditional_rule.sum-t1» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic37 _ _ _ Shared01.fact229 («conditional_rule.sum-kc-space» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1413 : ¬(T2Space (sp15)) :=
  propLogic37 _ _ _ Shared01.fact251 («conditional_rule.sum-t2» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1414 : TopologyByExample.DSpace (sp15) :=
  propLogic53 _ _ _ fact1010 Shared02.fact756 («conditional_rule.sum-d-space» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1415 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic53 _ _ _ fact1011 Shared01.fact255 («conditional_rule.sum-well-filtered» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1416 : TopologyByExample.SoberSpace (sp15) :=
  propLogic53 _ _ _ fact1012 Shared02.fact768 («conditional_rule.sum-sober» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ _ fact1013 («conditional_rule.sum-alexandrov» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1418 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic53 _ _ _ fact1015 Shared03.fact792 («conditional_rule.sum-scott» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1419 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ _ fact1016 («conditional_rule.sum-b-space» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1420 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ fact1017 («conditional_rule.sum-c-space» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1421 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic28 _ _ _ fact1018 («conditional_rule.sum-core-compact» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1422 : ¬(CompactSpace (sp15)) :=
  propLogic28 _ _ _ fact1019 («conditional_rule.sum-compact» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1423 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic28 _ _ _ fact1020 («conditional_rule.sum-locally-compact» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1424 : ¬(PrespectralSpace (sp15)) :=
  propLogic28 _ _ _ fact1021 («conditional_rule.sum-compact-open-basis» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1425 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ _ fact1022 («conditional_rule.sum-coherent» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic37 _ _ _ Shared01.fact218 («conditional_rule.sum-noetherian» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic37 _ _ _ Shared01.fact262 («conditional_rule.sum-zero-dimensional» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1428 : ¬(Finite (sp15)) :=
  propLogic37 _ _ _ Shared01.fact219 («conditional_rule.sum-finite» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1429 : ¬(Countable (sp15)) :=
  propLogic37 _ _ _ Shared01.fact216 («conditional_rule.sum-countable» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1430 : FirstCountableTopology (sp15) :=
  propLogic53 _ _ _ fact1027 Shared03.fact781 («conditional_rule.sum-first-countable» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1431 : ¬(SecondCountableTopology (sp15)) :=
  propLogic37 _ _ _ Shared03.fact801 («conditional_rule.sum-second-countable» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1432 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ _ fact1029 («conditional_rule.sum-baire» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1433 : T0Space (sp15) :=
  propLogic53 _ _ _ fact1030 Shared03.fact809 («conditional_rule.sum-t0» (X := (sp45)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1434 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1435 : ¬(T1Space (sp19)) :=
  propLogic34 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1437 : ¬(T2Space (sp19)) :=
  propLogic34 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1438 : TopologyByExample.DSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact102 Shared03.fact647 («conditional_rule.sum-d-space» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1439 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact118 Shared03.fact665 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1440 : TopologyByExample.SoberSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact112 Shared03.fact660 («conditional_rule.sum-sober» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1441 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic34 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1442 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact111 Shared03.fact655 («conditional_rule.sum-scott» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1443 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1444 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1445 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1446 : ¬(CompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1447 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1448 : ¬(PrespectralSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1449 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic29 _ _ _ Shared03.fact635 («conditional_rule.sum-coherent» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1452 : ¬(Finite (sp19)) :=
  propLogic34 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1453 : ¬(Countable (sp19)) :=
  propLogic34 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1454 : FirstCountableTopology (sp19) :=
  propLogic32 _ _ _ fact978 Shared03.fact650 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1455 : ¬(SecondCountableTopology (sp19)) :=
  propLogic29 _ _ _ Shared03.fact658 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1456 : BaireSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact89 Shared03.fact632 («conditional_rule.sum-baire» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1457 : T0Space (sp19) :=
  propLogic32 _ _ _ Shared00.fact115 Shared03.fact662 («conditional_rule.sum-t0» (X := (sp52)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1458 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1459 : ¬(T1Space (sp33)) :=
  propLogic28 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1460 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1461 : ¬(T2Space (sp33)) :=
  propLogic28 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1462 : TopologyByExample.DSpace (sp33) :=
  propLogic53 _ _ _ Shared00.fact102 Shared03.fact373 («conditional_rule.sum-d-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1463 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic53 _ _ _ Shared00.fact118 Shared03.fact389 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1464 : TopologyByExample.SoberSpace (sp33) :=
  propLogic53 _ _ _ Shared00.fact112 Shared03.fact384 («conditional_rule.sum-sober» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1465 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic28 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1466 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic53 _ _ _ Shared00.fact111 Shared03.fact382 («conditional_rule.sum-scott» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1467 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1468 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1469 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1470 : ¬(CompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1471 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1472 : ¬(PrespectralSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1473 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact366 («conditional_rule.sum-coherent» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1474 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic28 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1476 : ¬(Finite (sp33)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1477 : ¬(Countable (sp33)) :=
  propLogic28 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1478 : FirstCountableTopology (sp33) :=
  propLogic53 _ _ _ fact978 Shared03.fact375 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1479 : SecondCountableTopology (sp33) :=
  propLogic53 _ _ _ fact979 Shared03.fact383 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1480 : BaireSpace (sp33) :=
  propLogic53 _ _ _ Shared00.fact89 Shared03.fact364 («conditional_rule.sum-baire» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1481 : T0Space (sp33) :=
  propLogic53 _ _ _ Shared00.fact115 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1482 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1483 : ¬(T1Space (sp27)) :=
  propLogic28 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1484 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1485 : ¬(T2Space (sp27)) :=
  propLogic28 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1486 : TopologyByExample.DSpace (sp27) :=
  propLogic53 _ _ _ Shared00.fact102 Shared03.fact263 («conditional_rule.sum-d-space» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1487 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic53 _ _ _ Shared00.fact118 Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1488 : TopologyByExample.SoberSpace (sp27) :=
  propLogic53 _ _ _ Shared00.fact112 Shared03.fact264 («conditional_rule.sum-sober» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1490 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic53 _ _ _ Shared00.fact111 Shared03.fact272 («conditional_rule.sum-scott» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1492 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1493 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1494 : ¬(CompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1495 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1496 : ¬(PrespectralSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1497 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic53 _ _ _ fact977 Shared03.fact268 («conditional_rule.sum-coherent» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1498 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1499 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic28 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1500 : ¬(Finite (sp27)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1501 : ¬(Countable (sp27)) :=
  propLogic28 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1502 : ¬(FirstCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared03.fact258 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1503 : ¬(SecondCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared03.fact273 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1504 : BaireSpace (sp27) :=
  propLogic53 _ _ _ Shared00.fact89 Shared03.fact266 («conditional_rule.sum-baire» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1505 : T0Space (sp27) :=
  propLogic53 _ _ _ Shared00.fact115 Shared03.fact275 («conditional_rule.sum-t0» (X := (sp52)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1506 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact114 («conditional_rule.sum-t-d» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1507 : ¬(T1Space (sp17)) :=
  propLogic28 _ _ _ Shared00.fact116 («conditional_rule.sum-t1» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1508 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact106 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1509 : ¬(T2Space (sp17)) :=
  propLogic28 _ _ _ Shared00.fact117 («conditional_rule.sum-t2» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1510 : TopologyByExample.DSpace (sp17) :=
  propLogic53 _ _ _ Shared00.fact102 Shared02.fact756 («conditional_rule.sum-d-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1511 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic53 _ _ _ Shared00.fact118 Shared01.fact255 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1512 : TopologyByExample.SoberSpace (sp17) :=
  propLogic53 _ _ _ Shared00.fact112 Shared02.fact768 («conditional_rule.sum-sober» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1513 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic28 _ _ _ Shared00.fact83 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1514 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic53 _ _ _ Shared00.fact111 Shared03.fact792 («conditional_rule.sum-scott» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1515 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact88 («conditional_rule.sum-b-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1516 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact90 («conditional_rule.sum-c-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1517 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact95 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1518 : ¬(CompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1519 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1520 : ¬(PrespectralSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact94 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1521 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic53 _ _ _ fact977 Shared03.fact768 («conditional_rule.sum-coherent» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1522 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1523 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact119 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1524 : ¬(Finite (sp17)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1525 : ¬(Countable (sp17)) :=
  propLogic28 _ _ _ Shared00.fact96 («conditional_rule.sum-countable» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1526 : FirstCountableTopology (sp17) :=
  propLogic53 _ _ _ fact978 Shared03.fact781 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1527 : ¬(SecondCountableTopology (sp17)) :=
  propLogic37 _ _ _ Shared03.fact801 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1528 : BaireSpace (sp17) :=
  propLogic53 _ _ _ Shared00.fact89 Shared02.fact743 («conditional_rule.sum-baire» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1529 : T0Space (sp17) :=
  propLogic53 _ _ _ Shared00.fact115 Shared03.fact809 («conditional_rule.sum-t0» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1530 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1531 : ¬(T1Space (sp11)) :=
  propLogic34 _ _ _ Shared00.fact500 («conditional_rule.sum-t1» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1532 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact493 («conditional_rule.sum-kc-space» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1533 : ¬(T2Space (sp11)) :=
  propLogic34 _ _ _ Shared00.fact501 («conditional_rule.sum-t2» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1534 : TopologyByExample.DSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact123 Shared02.fact757 («conditional_rule.sum-d-space» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1535 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact152 Shared02.fact773 («conditional_rule.sum-well-filtered» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1536 : TopologyByExample.SoberSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact147 Shared02.fact769 («conditional_rule.sum-sober» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1537 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic34 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1538 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact145 Shared02.fact761 («conditional_rule.sum-scott» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1539 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1540 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1541 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1542 : CompactSpace (sp11) :=
  propLogic32 _ _ _ Shared02.fact108 Shared02.fact755 («conditional_rule.sum-compact» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1543 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1544 : ¬(PrespectralSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1545 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic29 _ _ _ Shared02.fact752 («conditional_rule.sum-coherent» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1546 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic34 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1548 : ¬(Finite (sp11)) :=
  propLogic34 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1549 : ¬(Countable (sp11)) :=
  propLogic34 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1550 : FirstCountableTopology (sp11) :=
  propLogic32 _ _ _ Shared02.fact130 Shared02.fact760 («conditional_rule.sum-first-countable» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1551 : ¬(SecondCountableTopology (sp11)) :=
  propLogic29 _ _ _ Shared02.fact765 («conditional_rule.sum-second-countable» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1552 : ¬(BaireSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact481 («conditional_rule.sum-baire» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1553 : T0Space (sp11) :=
  propLogic32 _ _ _ Shared02.fact149 Shared02.fact772 («conditional_rule.sum-t0» (X := (sp54)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1554 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1555 : ¬(T1Space (sp10)) :=
  propLogic34 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1557 : ¬(T2Space (sp10)) :=
  propLogic34 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1558 : TopologyByExample.DSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact124 Shared02.fact757 («conditional_rule.sum-d-space» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1559 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact153 Shared02.fact773 («conditional_rule.sum-well-filtered» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1560 : TopologyByExample.SoberSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact148 Shared02.fact769 («conditional_rule.sum-sober» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1561 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic34 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1562 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact146 Shared02.fact761 («conditional_rule.sum-scott» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1563 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1564 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1565 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1566 : CompactSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact109 Shared02.fact755 («conditional_rule.sum-compact» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1567 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1568 : ¬(PrespectralSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1569 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic29 _ _ _ Shared02.fact752 («conditional_rule.sum-coherent» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1571 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic34 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1572 : ¬(Finite (sp10)) :=
  propLogic34 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1573 : ¬(Countable (sp10)) :=
  propLogic34 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1574 : FirstCountableTopology (sp10) :=
  propLogic32 _ _ _ Shared02.fact131 Shared02.fact760 («conditional_rule.sum-first-countable» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1575 : ¬(SecondCountableTopology (sp10)) :=
  propLogic29 _ _ _ Shared02.fact765 («conditional_rule.sum-second-countable» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1576 : BaireSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact101 Shared02.fact746 («conditional_rule.sum-baire» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1577 : T0Space (sp10) :=
  propLogic32 _ _ _ Shared02.fact150 Shared02.fact772 («conditional_rule.sum-t0» (X := (sp34)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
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
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact236, fact240, fact243, fact245, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact236) (dec_false fact240) (dec_false fact243) (dec_false fact245) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact268, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared03.fact608, Shared03.fact610, Shared03.fact601, Shared03.fact612, Shared03.fact597, Shared03.fact613, Shared03.fact607, Shared03.fact585, Shared03.fact604, Shared03.fact586, Shared03.fact589, Shared03.fact594, Shared03.fact592, Shared03.fact602, Shared03.fact593, Shared03.fact591, Shared03.fact590, Shared03.fact616, Shared03.fact598, Shared03.fact596, Shared03.fact599, Shared03.fact606, Shared03.fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared03.fact608) (dec_false Shared03.fact610) (dec_false Shared03.fact601) (dec_false Shared03.fact612) (dec_false Shared03.fact597) (dec_false Shared03.fact613) (dec_false Shared03.fact607) (dec_false Shared03.fact585) (dec_false Shared03.fact604) (dec_false Shared03.fact586) (dec_false Shared03.fact589) (dec_true Shared03.fact594) (dec_true Shared03.fact592) (dec_true Shared03.fact602) (dec_true Shared03.fact593) (dec_true Shared03.fact591) (dec_true Shared03.fact590) (dec_false Shared03.fact616) (dec_false Shared03.fact598) (dec_false Shared03.fact596) (dec_false Shared03.fact599) (dec_false Shared03.fact606) (dec_false Shared03.fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact609, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact728, Shared02.fact732, Shared02.fact719, Shared02.fact734, Shared02.fact711, Shared02.fact735, Shared02.fact726, Shared02.fact676, Shared02.fact723, Shared02.fact683, Shared02.fact689, Shared02.fact704, Shared02.fact696, Shared02.fact720, Shared02.fact699, Shared02.fact693, Shared02.fact692, Shared02.fact739, Shared02.fact715, Shared02.fact706, Shared02.fact717, Shared02.fact725, Shared02.fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared02.fact728) (dec_false Shared02.fact732) (dec_false Shared02.fact719) (dec_false Shared02.fact734) (dec_true Shared02.fact711) (dec_false Shared02.fact735) (dec_false Shared02.fact726) (dec_false Shared02.fact676) (dec_false Shared02.fact723) (dec_false Shared02.fact683) (dec_false Shared02.fact689) (dec_true Shared02.fact704) (dec_true Shared02.fact696) (dec_true Shared02.fact720) (dec_true Shared02.fact699) (dec_true Shared02.fact693) (dec_true Shared02.fact692) (dec_false Shared02.fact739) (dec_false Shared02.fact715) (dec_false Shared02.fact706) (dec_false Shared02.fact717) (dec_false Shared02.fact725) (dec_false Shared02.fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact730, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact269, fact270, fact271, fact272, fact277, fact285, fact286, fact287, fact291, fact293, fact295, fact302, fact307, fact309, fact315, fact317, fact319, fact320, fact321, fact323, fact326, fact332, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact277) (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact302) (dec_false fact307) (dec_false fact309) (dec_false fact315) (dec_false fact317) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact323) (dec_true fact326) (dec_false fact332) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact339, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact341, fact343, fact344, fact345, fact346, fact348, fact347, fact352, fact354, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact341) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact348) (dec_true fact347) (dec_false fact352) (dec_false fact354) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact374, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact375, fact376, fact377, fact378, fact276, fact284, fact283, fact379, fact290, fact292, fact294, fact301, fact306, fact308, fact314, fact316, fact318, fact380, fact381, fact322, fact325, fact331, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_true fact276) (dec_true fact284) (dec_true fact283) (dec_false fact379) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_false fact301) (dec_false fact306) (dec_false fact308) (dec_false fact314) (dec_false fact316) (dec_false fact318) (dec_false fact380) (dec_false fact381) (dec_false fact322) (dec_true fact325) (dec_false fact331) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact338, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact382, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact382) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_true fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact407, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact408, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact408) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_true fact414) (dec_true fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact432, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact433, fact434, fact435, fact436, fact437, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact450, fact452, fact453, fact454, fact455, fact456, fact457, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact450) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact459, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact479, fact483, fact484, fact487, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact479) (dec_false fact483) (dec_false fact484) (dec_true fact487) (dec_false fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact490, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact340, fact274, fact310, fact281, fact275, fact438, fact282, fact351, fact353, fact356, fact355, fact300, fact305, fact299, fact313, fact449, fact451, fact312, fact482, fact369, fact324, fact330, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact340) (dec_true fact274) (dec_true fact310) (dec_true fact281) (dec_true fact275) (dec_true fact438) (dec_true fact282) (dec_false fact351) (dec_false fact353) (dec_false fact356) (dec_false fact355) (dec_false fact300) (dec_false fact305) (dec_false fact299) (dec_false fact313) (dec_true fact449) (dec_false fact451) (dec_false fact312) (dec_false fact482) (dec_false fact369) (dec_true fact324) (dec_false fact330) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact337, realises270⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact491, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact491) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact515, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_true fact521) (dec_true fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact539, realises277⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact540, fact541, fact542, fact543, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact554, fact556, fact558, fact560, fact562, fact564, fact565, fact566, fact568, fact570, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact554) (dec_false fact556) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact568) (dec_true fact570) (dec_true fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact575, realises325⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact576, fact577, fact578, fact579, fact544, fact581, fact580, fact582, fact583, fact584, fact585, fact553, fact555, fact557, fact559, fact561, fact563, fact586, fact587, fact567, fact569, fact571, fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_true fact544) (dec_true fact581) (dec_true fact580) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact553) (dec_false fact555) (dec_false fact557) (dec_false fact559) (dec_false fact561) (dec_false fact563) (dec_false fact586) (dec_false fact587) (dec_false fact567) (dec_true fact569) (dec_true fact571) (dec_false fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact574, realises330⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact589, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact589) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_true fact612) (dec_false fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact614, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact616, fact618, fact619, fact620, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact630, fact632, fact634, fact636, fact638, fact640, fact641, fact642, fact644, fact646, fact648, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact616) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact630) (dec_true fact632) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact644) (dec_true fact646) (dec_true fact648) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact651, realises335⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact615, fact617, fact652, fact653, fact621, fact654, fact655, fact656, fact657, fact658, fact659, fact629, fact631, fact633, fact635, fact637, fact639, fact660, fact661, fact643, fact645, fact647, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact615) (dec_false fact617) (dec_false fact652) (dec_false fact653) (dec_true fact621) (dec_true fact654) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact629) (dec_true fact631) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact660) (dec_false fact661) (dec_false fact643) (dec_true fact645) (dec_true fact647) (dec_false fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact650, realises337⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact891, Shared02.fact894, Shared02.fact883, Shared02.fact896, Shared02.fact876, Shared02.fact897, Shared02.fact890, Shared02.fact856, Shared02.fact888, Shared02.fact857, Shared02.fact862, Shared02.fact870, Shared02.fact866, Shared02.fact884, Shared02.fact867, Shared02.fact864, Shared02.fact886, Shared02.fact900, Shared02.fact878, Shared02.fact875, Shared02.fact881, Shared02.fact889, Shared02.fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared02.fact891) (dec_false Shared02.fact894) (dec_false Shared02.fact883) (dec_false Shared02.fact896) (dec_false Shared02.fact876) (dec_false Shared02.fact897) (dec_false Shared02.fact890) (dec_false Shared02.fact856) (dec_false Shared02.fact888) (dec_false Shared02.fact857) (dec_false Shared02.fact862) (dec_true Shared02.fact870) (dec_true Shared02.fact866) (dec_true Shared02.fact884) (dec_false Shared02.fact867) (dec_false Shared02.fact864) (dec_false Shared02.fact886) (dec_false Shared02.fact900) (dec_false Shared02.fact878) (dec_false Shared02.fact875) (dec_true Shared02.fact881) (dec_true Shared02.fact889) (dec_false Shared02.fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact893, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_true fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact686, realises349⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact687, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact687) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_true fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact711, realises377⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact712, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact712) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact737, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact761, realises539⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact785, realises542⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared01.fact1015, Shared01.fact1017, Shared01.fact1013, Shared01.fact1019, Shared01.fact1010, Shared01.fact1020, Shared01.fact1014, fact9, fact11, fact13, fact15, fact47, fact786, fact50, fact20, Shared01.fact1007, fact23, fact25, fact27, Shared01.fact1009, fact30, fact32, Shared01.fact1006⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared01.fact1015) (dec_false Shared01.fact1017) (dec_false Shared01.fact1013) (dec_false Shared01.fact1019) (dec_true Shared01.fact1010) (dec_true Shared01.fact1020) (dec_true Shared01.fact1014) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact786) (dec_true fact50) (dec_false fact20) (dec_false Shared01.fact1007) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared01.fact1009) (dec_false fact30) (dec_false fact32) (dec_true Shared01.fact1006)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared01.fact1016, realises544⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_true fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact810, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact836, Shared02.fact844, Shared02.fact831, Shared02.fact846, Shared02.fact828, Shared02.fact847, Shared02.fact835, fact812, fact813, fact814, fact815, Shared02.fact826, fact816, Shared02.fact832, Shared02.fact823, Shared02.fact819, fact817, Shared02.fact851, fact818, fact819, Shared02.fact829, fact820, Shared02.fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared02.fact836) (dec_false Shared02.fact844) (dec_false Shared02.fact831) (dec_false Shared02.fact846) (dec_true Shared02.fact828) (dec_true Shared02.fact847) (dec_true Shared02.fact835) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true Shared02.fact826) (dec_true fact816) (dec_true Shared02.fact832) (dec_true Shared02.fact823) (dec_false Shared02.fact819) (dec_false fact817) (dec_false Shared02.fact851) (dec_false fact818) (dec_false fact819) (dec_false Shared02.fact829) (dec_false fact820) (dec_true Shared02.fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact838, realises570⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact539, Shared03.fact542, Shared03.fact533, Shared03.fact543, Shared03.fact530, Shared03.fact544, Shared03.fact537, Shared03.fact511, Shared03.fact535, Shared03.fact514, Shared03.fact521, Shared03.fact528, Shared03.fact525, Shared03.fact534, Shared03.fact526, Shared03.fact523, Shared03.fact522, Shared03.fact545, Shared03.fact531, Shared03.fact529, Shared03.fact532, Shared03.fact536, Shared03.fact520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared03.fact539) (dec_false Shared03.fact542) (dec_false Shared03.fact533) (dec_false Shared03.fact543) (dec_false Shared03.fact530) (dec_false Shared03.fact544) (dec_false Shared03.fact537) (dec_false Shared03.fact511) (dec_false Shared03.fact535) (dec_false Shared03.fact514) (dec_false Shared03.fact521) (dec_true Shared03.fact528) (dec_true Shared03.fact525) (dec_true Shared03.fact534) (dec_true Shared03.fact526) (dec_true Shared03.fact523) (dec_true Shared03.fact522) (dec_false Shared03.fact545) (dec_false Shared03.fact531) (dec_false Shared03.fact529) (dec_false Shared03.fact532) (dec_false Shared03.fact536) (dec_true Shared03.fact520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact541, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact538, Shared02.fact731, Shared02.fact914, Shared02.fact916, Shared02.fact710, Shared03.fact519, Shared03.fact518, Shared03.fact509, Shared03.fact603, Shared03.fact513, Shared03.fact512, Shared03.fact527, Shared03.fact524, Shared03.fact517, Shared03.fact516, Shared02.fact912, Shared03.fact515, Shared02.fact918, Shared02.fact913, Shared03.fact595, Shared03.fact508, Shared03.fact605, Shared02.fact911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact538) (dec_false Shared02.fact731) (dec_false Shared02.fact914) (dec_false Shared02.fact916) (dec_true Shared02.fact710) (dec_true Shared03.fact519) (dec_true Shared03.fact518) (dec_false Shared03.fact509) (dec_false Shared03.fact603) (dec_false Shared03.fact513) (dec_false Shared03.fact512) (dec_true Shared03.fact527) (dec_true Shared03.fact524) (dec_true Shared03.fact517) (dec_true Shared03.fact516) (dec_true Shared02.fact912) (dec_true Shared03.fact515) (dec_false Shared02.fact918) (dec_false Shared02.fact913) (dec_false Shared03.fact595) (dec_false Shared03.fact508) (dec_false Shared03.fact605) (dec_true Shared02.fact911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact540, realises664⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact844, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact845, fact846, fact848, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact847, fact864, fact867, fact868, fact869, fact870, fact871, fact872⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact845) (dec_false fact846) (dec_false fact848) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact847) (dec_false fact864) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_true fact871) (dec_true fact872)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact873, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact874, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact874) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896) (dec_true fact897) (dec_true fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact899, realises899⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact900, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact900) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_true fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact925, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact926, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact926) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_true fact948) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact950, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.fact996, Shared01.fact999, Shared01.fact987, Shared01.fact1001, Shared01.fact981, Shared01.fact1002, Shared01.fact995, Shared01.fact954, Shared01.fact992, Shared01.fact957, Shared01.fact966, Shared01.fact974, Shared01.fact970, Shared01.fact988, Shared01.fact971, Shared01.fact968, Shared01.fact990, Shared01.fact1005, Shared01.fact982, Shared01.fact979, Shared01.fact985, Shared01.fact993, Shared01.fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared01.fact996) (dec_false Shared01.fact999) (dec_false Shared01.fact987) (dec_false Shared01.fact1001) (dec_true Shared01.fact981) (dec_true Shared01.fact1002) (dec_true Shared01.fact995) (dec_false Shared01.fact954) (dec_false Shared01.fact992) (dec_false Shared01.fact957) (dec_false Shared01.fact966) (dec_true Shared01.fact974) (dec_true Shared01.fact970) (dec_true Shared01.fact988) (dec_false Shared01.fact971) (dec_false Shared01.fact968) (dec_false Shared01.fact990) (dec_false Shared01.fact1005) (dec_false Shared01.fact982) (dec_false Shared01.fact979) (dec_true Shared01.fact985) (dec_true Shared01.fact993) (dec_true Shared01.fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact998, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact971, fact972, fact973, fact974, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_true fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_true fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_true fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact976, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared02.fact860, Shared02.fact859, Shared00.fact1302, Shared00.fact1307, Shared01.fact980, Shared00.fact1308, Shared01.fact994, Shared02.fact854, Shared02.fact887, Shared02.fact853, Shared02.fact861, Shared02.fact869, Shared02.fact865, Shared02.fact868, Shared02.fact852, Shared02.fact863, Shared02.fact885, Shared00.fact1309, fact970, Shared02.fact874, Shared02.fact880, Shared02.fact879, Shared01.fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared02.fact860) (dec_true Shared02.fact859) (dec_false Shared00.fact1302) (dec_false Shared00.fact1307) (dec_true Shared01.fact980) (dec_true Shared00.fact1308) (dec_true Shared01.fact994) (dec_false Shared02.fact854) (dec_false Shared02.fact887) (dec_false Shared02.fact853) (dec_false Shared02.fact861) (dec_true Shared02.fact869) (dec_true Shared02.fact865) (dec_true Shared02.fact868) (dec_false Shared02.fact852) (dec_false Shared02.fact863) (dec_false Shared02.fact885) (dec_false Shared00.fact1309) (dec_false fact970) (dec_false Shared02.fact874) (dec_true Shared02.fact880) (dec_true Shared02.fact879) (dec_true Shared01.fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared02.fact892, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared02.fact137, Shared02.fact902, Shared02.fact904, Shared02.fact905, Shared02.fact122, Shared02.fact121, Shared02.fact120, Shared02.fact89, Shared02.fact136, Shared02.fact98, Shared02.fact97, Shared02.fact95, Shared02.fact125, Shared02.fact96, Shared02.fact110, Shared02.fact105, Shared02.fact132, Shared02.fact907, Shared02.fact126, Shared02.fact88, Shared02.fact129, Shared02.fact87, Shared02.fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false Shared02.fact137) (dec_false Shared02.fact902) (dec_false Shared02.fact904) (dec_false Shared02.fact905) (dec_true Shared02.fact122) (dec_true Shared02.fact121) (dec_true Shared02.fact120) (dec_false Shared02.fact89) (dec_true Shared02.fact136) (dec_false Shared02.fact98) (dec_false Shared02.fact97) (dec_false Shared02.fact95) (dec_false Shared02.fact125) (dec_false Shared02.fact96) (dec_false Shared02.fact110) (dec_true Shared02.fact105) (dec_false Shared02.fact132) (dec_false Shared02.fact907) (dec_false Shared02.fact126) (dec_false Shared02.fact88) (dec_true Shared02.fact129) (dec_true Shared02.fact87) (dec_false Shared02.fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, Shared02.fact82, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared00.fact114, Shared00.fact116, Shared00.fact106, Shared00.fact117, Shared00.fact102, Shared00.fact118, Shared00.fact112, Shared00.fact83, Shared00.fact111, Shared00.fact88, Shared00.fact90, Shared00.fact95, Shared00.fact92, Shared00.fact107, Shared00.fact94, fact977, Shared00.fact109, Shared00.fact119, Shared00.fact104, Shared00.fact96, fact978, fact979, Shared00.fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false Shared00.fact114) (dec_false Shared00.fact116) (dec_false Shared00.fact106) (dec_false Shared00.fact117) (dec_true Shared00.fact102) (dec_true Shared00.fact118) (dec_true Shared00.fact112) (dec_false Shared00.fact83) (dec_true Shared00.fact111) (dec_false Shared00.fact88) (dec_false Shared00.fact90) (dec_false Shared00.fact95) (dec_false Shared00.fact92) (dec_false Shared00.fact107) (dec_false Shared00.fact94) (dec_true fact977) (dec_false Shared00.fact109) (dec_false Shared00.fact119) (dec_false Shared00.fact104) (dec_false Shared00.fact96) (dec_true fact978) (dec_true fact979) (dec_true Shared00.fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared00.fact115, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact138, Shared00.fact500, Shared00.fact493, Shared00.fact501, Shared02.fact123, Shared02.fact152, Shared02.fact147, Shared02.fact90, Shared02.fact145, Shared02.fact99, Shared02.fact102, Shared02.fact115, Shared02.fact108, Shared02.fact143, Shared02.fact111, Shared02.fact106, Shared02.fact133, Shared00.fact504, Shared02.fact127, Shared02.fact117, Shared02.fact130, fact980, Shared00.fact481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false Shared02.fact138) (dec_false Shared00.fact500) (dec_false Shared00.fact493) (dec_false Shared00.fact501) (dec_true Shared02.fact123) (dec_true Shared02.fact152) (dec_true Shared02.fact147) (dec_false Shared02.fact90) (dec_true Shared02.fact145) (dec_false Shared02.fact99) (dec_false Shared02.fact102) (dec_false Shared02.fact115) (dec_true Shared02.fact108) (dec_false Shared02.fact143) (dec_false Shared02.fact111) (dec_true Shared02.fact106) (dec_false Shared02.fact133) (dec_false Shared00.fact504) (dec_false Shared02.fact127) (dec_false Shared02.fact117) (dec_true Shared02.fact130) (dec_true fact980) (dec_false Shared00.fact481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared02.fact149, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact139, Shared02.fact140, Shared02.fact142, Shared02.fact151, Shared02.fact124, Shared02.fact153, Shared02.fact148, Shared02.fact91, Shared02.fact146, Shared02.fact100, Shared02.fact103, Shared02.fact116, Shared02.fact109, Shared02.fact144, Shared02.fact112, Shared02.fact107, Shared02.fact134, Shared02.fact154, Shared02.fact128, Shared02.fact118, Shared02.fact131, fact981, Shared02.fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false Shared02.fact139) (dec_false Shared02.fact140) (dec_false Shared02.fact142) (dec_false Shared02.fact151) (dec_true Shared02.fact124) (dec_true Shared02.fact153) (dec_true Shared02.fact148) (dec_false Shared02.fact91) (dec_true Shared02.fact146) (dec_false Shared02.fact100) (dec_false Shared02.fact103) (dec_false Shared02.fact116) (dec_true Shared02.fact109) (dec_false Shared02.fact144) (dec_false Shared02.fact112) (dec_true Shared02.fact107) (dec_false Shared02.fact134) (dec_false Shared02.fact154) (dec_false Shared02.fact128) (dec_false Shared02.fact118) (dec_true Shared02.fact131) (dec_true fact981) (dec_true Shared02.fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, Shared02.fact150, realises1122⟩
-- 00000000100000010000110: sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1136 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  Core.mk_realises 3178752 (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_true fact1003) (dec_false fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1005, realises1136⟩
-- 00001110100000000000110: sum(non-coherent-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1138 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1138 : Core.studyRow ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  Core.mk_realises 3146096 (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_true fact1011) (dec_true fact1012) (dec_false fact1013) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_true fact1028) (dec_false fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1030, realises1138⟩
-- 00001110100000010000000: sum(omega-one-succ-scott, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1139 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1139 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (33136 : Nat).testBit i.val) :=
  Core.mk_realises 33136 (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1054, realises1139⟩
-- 11001000000100000000000: product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1141 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1058, fact1060, fact1063, fact1064, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1076, fact1078, fact1081, fact1083, fact1085, fact1087, fact1088, fact1089, fact1091, fact1092, fact1093, fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1141 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (2067 : Nat).testBit i.val) :=
  Core.mk_realises 2067 (dec_true fact1058) (dec_true fact1060) (dec_false fact1063) (dec_false fact1064) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1076) (dec_false fact1078) (dec_false fact1081) (dec_false fact1083) (dec_false fact1085) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1097, realises1141⟩
-- 00000000100000000000101: sum(sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1155 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1155 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  Core.mk_realises 5243136 (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_true fact1120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1121, realises1155⟩
-- 00000000100000000000110: sum(sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1156 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1156 : Core.studyRow (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  Core.mk_realises 3145984 (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_false fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1145, realises1156⟩
-- 00000000100000000000111: sum(sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1157 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1157 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  Core.mk_realises 7340288 (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1169, realises1157⟩
-- 00000000100000010000101: sum(sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1158 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1158 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  Core.mk_realises 5275904 (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_false fact1191) (dec_true fact1192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1193, realises1158⟩
-- 00000000100000010000111: sum(sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1159 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1159 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  Core.mk_realises 7373056 (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_true fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1217, realises1159⟩
-- 00000000100010000000100: sum(open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1160 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1160 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  Core.mk_realises 1052928 (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1241, realises1160⟩
-- 00000000100010000000110: sum(open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1162 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1162 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  Core.mk_realises 3150080 (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1265, realises1162⟩
-- 00000000100010000000111: sum(sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1163 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1163 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  Core.mk_realises 7344384 (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1289, realises1163⟩
-- 00000000100010010000100: sum(open-extension(sum(either-or, sum(real-scott, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1164 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1164 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  Core.mk_realises 1085696 (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1313, realises1164⟩
-- 00000000100010010000110: sum(open-extension(sum(real-scott, two-chains-top-scott)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1166 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  Core.mk_realises 3182848 (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_false fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1337, realises1166⟩
-- 00000000100010010000111: sum(sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1167 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1167 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  Core.mk_realises 7377152 (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_true fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1361, realises1167⟩
-- 00001000000100000000000: sum(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1168 : (¬(TopologyByExample.TDSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1168 : Core.studyRow (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2064 : Nat).testBit i.val) :=
  Core.mk_realises 2064 (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2064 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1385, realises1168⟩
-- 00001110100000000000000: sum(sum(omega-one-succ-scott, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1170 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1170 : Core.studyRow (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (368 : Nat).testBit i.val) :=
  Core.mk_realises 368 (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_true fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (368 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1409, realises1170⟩
-- 00001110100000000000100: sum(sum(non-coherent-alexandrov, smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1172 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1172 : Core.studyRow (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  Core.mk_realises 1048944 (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1433, realises1172⟩
-- 00001110100000000000101: sum(closed-extension(smyth-powerdomain-rationals), product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1173 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1173 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  Core.mk_realises 5243248 (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_false fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_true fact1456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1457, realises1173⟩
-- 00001110100000000000111: sum(closed-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1174 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1174 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  Core.mk_realises 7340400 (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_false fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1481, realises1174⟩
-- 00001110100000010000001: sum(closed-extension(smyth-powerdomain-rationals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1175 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  Core.mk_realises 4227440 (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1505, realises1175⟩
-- 00001110100000010000101: sum(closed-extension(smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1176 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1176 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  Core.mk_realises 5276016 (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_true fact1528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1529, realises1176⟩
-- 00001110100010000000100: sum(open-extension(smyth-powerdomain-rationals), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1179 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1179 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  Core.mk_realises 1053040 (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1553, realises1179⟩
-- 00001110100010000000101: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1180 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  Core.mk_realises 5247344 (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_true fact1576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1577, realises1180⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
