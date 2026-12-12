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
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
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
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp11 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp12 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp15 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp17 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp20 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp27 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp28 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp32 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp33 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp35 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp36 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp37 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp38 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp39 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp42 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp45 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp46 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp48 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp49 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp53 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp58 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp61 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp63 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp64 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp65 := TopologyByExample.SmythPowerdomain ℚ
private noncomputable abbrev sp66 := (TopologyByExample.Telophase) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact755 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp54)))
private theorem fact1 : ¬(T1Space (sp43)) :=
  propLogic71 _ _ _ Shared03.fact759 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp54)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact3 : ¬(T2Space (sp43)) :=
  propLogic71 _ _ _ Shared03.fact761 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp54)))
private theorem fact4 : TopologyByExample.DSpace (sp43) :=
  propLogic70 _ _ _ Shared01.fact731 Shared03.fact749 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic70 _ _ _ Shared01.fact770 Shared03.fact762 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp54)))
private theorem fact6 : TopologyByExample.SoberSpace (sp43) :=
  propLogic70 _ _ _ Shared01.fact736 Shared03.fact754 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp54)))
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
private theorem fact9 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared01.fact773 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic71 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp54)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic65 _ _ _ _ _ Shared01.fact790 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic71 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp54)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared01.fact775 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic71 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared01.fact774 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic71 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic69 _ _ _ Shared01.fact764 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact18 : ¬(CompactSpace (sp43)) :=
  propLogic69 _ _ _ Shared01.fact756 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact19 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic69 _ _ _ Shared02.fact636 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact20 : ¬(PrespectralSpace (sp54)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic43 _ _ _ Shared02.fact704 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp43)) :=
  propLogic71 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp54)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact744 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp54)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic43 _ _ _ Shared01.fact1029 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic71 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp54)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared01.fact796 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic71 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp54)))
private theorem fact27 : ¬(Finite (sp54)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared03.fact750 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp43)) :=
  propLogic71 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp54)))
private theorem fact29 : ¬(Countable (sp43)) :=
  propLogic71 _ _ _ Shared03.fact746 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact30 : ¬(FirstCountableTopology (sp54)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic34 _ _ Shared03.fact728 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp43)) :=
  propLogic71 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact32 : ¬(SecondCountableTopology (sp54)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic34 _ _ Shared01.fact791 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp43)) :=
  propLogic71 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact34 : ¬(BaireSpace (sp43)) :=
  propLogic69 _ _ _ Shared02.fact637 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp54)))
private theorem fact35 : T0Space (sp43) :=
  propLogic70 _ _ _ Shared02.fact666 Shared03.fact757 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp54)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact755 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact37 : ¬(T1Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact39 : ¬(T2Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact957 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact964 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact965 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic41 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic41 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic41 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic41 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic60 _ _ _ Shared02.fact721 Shared03.fact723 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic42 _ _ _ Shared03.fact955 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact49 : ¬(CompactSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact950 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact50 : LocallyCompactSpace (sp54) :=
  propLogic60 _ _ _ Shared02.fact720 Shared03.fact716 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp25) :=
  propLogic42 _ _ _ Shared03.fact954 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact52 : ¬(PrespectralSpace (sp25)) :=
  propLogic41 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact744 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic41 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic41 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact56 : ¬(Finite (sp25)) :=
  propLogic41 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact57 : ¬(Countable (sp25)) :=
  propLogic41 _ _ _ Shared03.fact746 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact58 : ¬(FirstCountableTopology (sp25)) :=
  propLogic41 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact59 : ¬(SecondCountableTopology (sp25)) :=
  propLogic41 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact60 : ¬(BaireSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact945 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact61 : T0Space (sp25) :=
  propLogic42 _ _ _ Shared03.fact937 Shared03.fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact717 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact63 : ¬(T1Space (sp27)) :=
  propLogic71 _ _ _ Shared00.fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact708 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact65 : ¬(T2Space (sp27)) :=
  propLogic71 _ _ _ Shared00.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact703 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact723 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact716 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic71 _ _ _ Shared00.fact685 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact686 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic70 _ _ _ Shared02.fact721 Shared00.fact700 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact74 : CompactSpace (sp27) :=
  propLogic70 _ _ _ Shared02.fact717 Shared00.fact694 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact75 : LocallyCompactSpace (sp27) :=
  propLogic70 _ _ _ Shared02.fact720 Shared00.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact76 : ¬(PrespectralSpace (sp27)) :=
  propLogic69 _ _ _ Shared02.fact704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic69 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact726 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact80 : ¬(Finite (sp27)) :=
  propLogic71 _ _ _ Shared00.fact705 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact81 : ¬(Countable (sp27)) :=
  propLogic71 _ _ _ Shared00.fact701 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact82 : ¬(FirstCountableTopology (sp27)) :=
  propLogic71 _ _ _ Shared00.fact706 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact83 : ¬(SecondCountableTopology (sp27)) :=
  propLogic71 _ _ _ Shared00.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact84 : ¬(BaireSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact688 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact85 : T0Space (sp27) :=
  propLogic70 _ _ _ Shared03.fact756 Shared00.fact718 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact87 : ¬(T1Space (sp34)) :=
  propLogic71 _ _ _ Shared00.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact569 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact89 : ¬(T2Space (sp34)) :=
  propLogic71 _ _ _ Shared00.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact90 : TopologyByExample.DSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact748 Shared00.fact565 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact581 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic71 _ _ _ Shared00.fact545 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact571 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact546 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact552 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact721 Shared00.fact561 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact98 : CompactSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact717 Shared00.fact556 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact99 : LocallyCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact720 Shared00.fact570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact100 : ¬(PrespectralSpace (sp34)) :=
  propLogic69 _ _ _ Shared02.fact704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic69 _ _ _ Shared03.fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic69 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact584 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact104 : ¬(Finite (sp34)) :=
  propLogic71 _ _ _ Shared00.fact566 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact105 : ¬(Countable (sp34)) :=
  propLogic71 _ _ _ Shared00.fact563 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact106 : ¬(FirstCountableTopology (sp34)) :=
  propLogic71 _ _ _ Shared00.fact567 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact107 : ¬(SecondCountableTopology (sp34)) :=
  propLogic71 _ _ _ Shared00.fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact108 : ¬(BaireSpace (sp34)) :=
  propLogic71 _ _ _ Shared00.fact551 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact109 : T0Space (sp34) :=
  propLogic70 _ _ _ Shared03.fact756 Shared00.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact110 : TopologyByExample.TDSpace (sp37) :=
  propLogic60 _ _ _ Shared02.fact712 Shared02.fact374 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.TDSpace (sp16) :=
  propLogic38 _ _ fact110 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty (sp37) := by
  have h243 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h243
  have h245 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h245
  have h242 : Nonempty (sp37) := inferInstance
  exact h242
private theorem fact114 : ¬(T1Space (sp16)) :=
  have _h246 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h249 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact116 : ¬(T2Space (sp16)) :=
  have _h252 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact117 : TopologyByExample.DSpace (sp37) :=
  propLogic60 _ _ _ Shared03.fact748 Shared02.fact362 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : TopologyByExample.DSpace (sp16) :=
  propLogic38 _ _ fact117 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact119 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition7
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic65 _ _ _ _ _ Shared02.fact368 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic37 _ _ fact119 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  have _h266 : Nonempty TopologyByExample.Telophase := condition7
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared02.fact372 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic37 _ _ fact121 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact123 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h272 : Nonempty TopologyByExample.Telophase := condition7
  have _h273 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared00.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic37 _ _ fact123 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact125 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition7
  have _h279 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic65 _ _ _ _ _ Shared00.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic37 _ _ fact125 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact127 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition7
  have _h285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared00.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic37 _ _ fact127 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact129 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition7
  have _h291 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared00.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic37 _ _ fact129 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact131 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic60 _ _ _ Shared02.fact721 Shared02.fact357 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic38 _ _ fact131 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact133 : CompactSpace (sp16) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact134 : LocallyCompactSpace (sp37) :=
  propLogic60 _ _ _ Shared02.fact720 Shared02.fact356 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : LocallyCompactSpace (sp16) :=
  propLogic38 _ _ fact134 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact136 : ¬(PrespectralSpace (sp37)) :=
  have _h306 : Nonempty TopologyByExample.Telophase := condition7
  have _h307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic43 _ _ _ Shared02.fact704 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(PrespectralSpace (sp16)) :=
  propLogic37 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h312 : Nonempty TopologyByExample.Telophase := condition7
  have _h313 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic64 _ _ _ _ _ Shared03.fact743 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic37 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition7
  have _h319 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic43 _ _ _ Shared01.fact1029 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic37 _ _ fact140 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h323 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact143 : ¬(Finite (sp37)) :=
  have _h327 : Nonempty TopologyByExample.Telophase := condition7
  have _h328 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared00.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(Finite (sp16)) :=
  propLogic37 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact145 : ¬(Countable (sp37)) :=
  have _h333 : Nonempty TopologyByExample.Telophase := condition7
  have _h334 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic43 _ _ _ Shared02.fact726 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Countable (sp16)) :=
  propLogic37 _ _ fact145 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact147 : ¬(FirstCountableTopology (sp37)) :=
  have _h339 : Nonempty TopologyByExample.Telophase := condition7
  propLogic34 _ _ Shared02.fact366 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp16)) :=
  propLogic37 _ _ fact147 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact149 : ¬(SecondCountableTopology (sp37)) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition7
  propLogic34 _ _ Shared01.fact518 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(SecondCountableTopology (sp16)) :=
  propLogic37 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact151 : ¬(BaireSpace (sp37)) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition7
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic63 _ _ _ _ _ _ _ Shared02.fact347 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(BaireSpace (sp16)) :=
  propLogic37 _ _ fact151 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact153 : T0Space (sp37) :=
  propLogic60 _ _ _ Shared03.fact756 Shared02.fact377 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : T0Space (sp16) :=
  propLogic38 _ _ fact153 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact155 : T1Space (sp37) :=
  propLogic60 _ _ _ Shared03.fact747 Shared02.fact361 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h360 : Nonempty TopologyByExample.Telophase := condition7
  have _h361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact369 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(T2Space (sp37)) :=
  have _h364 : Nonempty TopologyByExample.Telophase := condition7
  have _h365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared02.fact385 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : CompactSpace (sp37) :=
  propLogic60 _ _ _ Shared02.fact717 Shared02.fact382 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h370 : Nonempty TopologyByExample.Telophase := condition7
  have _h371 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic41 _ _ _ Shared02.fact389 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : TopologyByExample.TDSpace (sp15) :=
  propLogic70 _ _ _ Shared02.fact1088 Shared02.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T1Space (sp15)) :=
  propLogic71 _ _ _ Shared02.fact425 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact415 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(T2Space (sp15)) :=
  propLogic71 _ _ _ Shared02.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic71 _ _ _ Shared02.fact395 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact420 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact400 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic70 _ _ _ Shared02.fact1102 Shared02.fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(CompactSpace (sp15)) :=
  propLogic69 _ _ _ Shared02.fact1095 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : LocallyCompactSpace (sp15) :=
  propLogic70 _ _ _ Shared02.fact1100 Shared02.fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : PrespectralSpace (sp15) :=
  propLogic70 _ _ _ Shared02.fact1101 Shared02.fact404 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact401 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact429 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(Finite (sp15)) :=
  propLogic71 _ _ _ Shared02.fact410 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(Countable (sp15)) :=
  propLogic71 _ _ _ Shared02.fact407 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(FirstCountableTopology (sp15)) :=
  propLogic69 _ _ _ Shared02.fact1083 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(SecondCountableTopology (sp15)) :=
  propLogic69 _ _ _ Shared02.fact1108 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(BaireSpace (sp15)) :=
  propLogic71 _ _ _ Shared02.fact399 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : T0Space (sp15) :=
  propLogic70 _ _ _ Shared02.fact1110 Shared02.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact733 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : ¬(T1Space (sp12)) :=
  propLogic71 _ _ _ Shared02.fact425 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact415 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(T2Space (sp12)) :=
  propLogic71 _ _ _ Shared02.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic71 _ _ _ Shared02.fact395 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact420 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact400 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic70 _ _ _ Shared03.fact723 Shared02.fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : CompactSpace (sp12) :=
  propLogic70 _ _ _ Shared02.fact586 Shared02.fact403 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : LocallyCompactSpace (sp12) :=
  propLogic70 _ _ _ Shared03.fact716 Shared02.fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : PrespectralSpace (sp12) :=
  propLogic70 _ _ _ Shared03.fact715 Shared02.fact404 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact401 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact429 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact202 : ¬(Finite (sp12)) :=
  propLogic71 _ _ _ Shared02.fact410 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : ¬(Countable (sp12)) :=
  propLogic71 _ _ _ Shared02.fact407 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact204 : ¬(FirstCountableTopology (sp12)) :=
  propLogic69 _ _ _ Shared03.fact728 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : ¬(SecondCountableTopology (sp12)) :=
  propLogic69 _ _ _ Shared01.fact791 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : ¬(BaireSpace (sp12)) :=
  propLogic71 _ _ _ Shared02.fact399 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : T0Space (sp12) :=
  propLogic70 _ _ _ Shared03.fact725 Shared02.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic69 _ _ _ Shared03.fact733 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(T1Space (sp28)) :=
  propLogic69 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact530 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : ¬(T2Space (sp28)) :=
  propLogic71 _ _ _ Shared03.fact534 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : TopologyByExample.DSpace (sp28) :=
  propLogic70 _ _ _ Shared03.fact726 Shared03.fact342 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact361 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic71 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact357 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact333 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic70 _ _ _ Shared03.fact723 Shared03.fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : CompactSpace (sp28) :=
  propLogic70 _ _ _ Shared02.fact586 Shared03.fact523 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : LocallyCompactSpace (sp28) :=
  propLogic70 _ _ _ Shared03.fact716 Shared03.fact531 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : PrespectralSpace (sp28) :=
  propLogic70 _ _ _ Shared03.fact715 Shared03.fact525 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact336 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact354 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact535 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(Finite (sp28)) :=
  propLogic71 _ _ _ Shared03.fact345 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(Countable (sp28)) :=
  propLogic71 _ _ _ Shared03.fact339 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(FirstCountableTopology (sp28)) :=
  propLogic69 _ _ _ Shared03.fact728 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(SecondCountableTopology (sp28)) :=
  propLogic69 _ _ _ Shared01.fact791 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(BaireSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : T0Space (sp28) :=
  propLogic70 _ _ _ Shared03.fact725 Shared03.fact367 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact733 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact233 : ¬(T1Space (sp63)) :=
  propLogic41 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact751 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact235 : ¬(T2Space (sp63)) :=
  propLogic41 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact236 : TopologyByExample.DSpace (sp63) :=
  propLogic42 _ _ _ Shared01.fact731 Shared03.fact726 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact237 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic42 _ _ _ Shared01.fact770 Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact238 : TopologyByExample.SoberSpace (sp63) :=
  propLogic42 _ _ _ Shared01.fact736 Shared03.fact717 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact239 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic43 _ _ _ Shared01.fact751 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact768 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact753 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact752 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact764 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact244 : ¬(CompactSpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact756 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact245 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic43 _ _ _ Shared02.fact636 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact246 : ¬(PrespectralSpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact757 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact247 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic42 _ _ _ Shared01.fact755 Shared01.fact778 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic43 _ _ _ Shared01.fact767 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact796 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact250 : ¬(Finite (sp63)) :=
  propLogic43 _ _ _ Shared01.fact765 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact251 : ¬(Countable (sp63)) :=
  propLogic41 _ _ _ Shared03.fact745 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact252 : ¬(FirstCountableTopology (sp63)) :=
  propLogic41 _ _ _ Shared03.fact728 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact253 : ¬(SecondCountableTopology (sp63)) :=
  propLogic41 _ _ _ Shared01.fact791 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact254 : ¬(BaireSpace (sp63)) :=
  propLogic43 _ _ _ Shared02.fact637 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact255 : T0Space (sp63) :=
  propLogic42 _ _ _ Shared02.fact666 Shared03.fact725 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact256 : T0Space Prop := inferInstance
private theorem fact257 : Finite Prop := inferInstance
private theorem fact258 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact259 : TopologyByExample.TDSpace Prop :=
  propLogic8 _ _ _ fact256 fact258 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact260 : TopologyByExample.TDSpace (sp61) :=
  propLogic60 _ _ _ Shared03.fact188 fact259 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact261 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h572 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nonempty Prop := by
  have h574 : Nonempty Prop := inferInstance
  exact h574
private theorem fact264 : ¬(T1Space (sp61)) :=
  have _h573 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h575 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact261 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact265 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact266 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact267 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h582 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h583 : Nonempty Prop := condition263
  propLogic61 _ _ _ fact266 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact268 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact269 : ¬(T2Space (sp61)) :=
  have _h588 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h589 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact268 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact270 : TopologyByExample.SoberSpace Prop :=
  propLogic17 _ _ _ fact257 fact256 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact271 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact272 : TopologyByExample.DSpace Prop :=
  propLogic46 _ _ _ fact256 fact271 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact273 : TopologyByExample.DSpace (sp61) :=
  propLogic60 _ _ _ Shared03.fact209 fact272 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact274 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h600 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h601 : Nonempty Prop := condition263
  propLogic132 _ _ _ _ _ Shared03.fact219 fact257 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact275 : TopologyByExample.SoberSpace (sp61) :=
  propLogic60 _ _ _ Shared03.fact204 fact270 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact276 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h606 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h607 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact185 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact277 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h610 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h611 : Nonempty Prop := condition263
  propLogic62 _ _ _ _ _ Shared03.fact214 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h614 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h615 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact190 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact279 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h618 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h619 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact189 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact280 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h622 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h623 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact205 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact281 : ¬(CompactSpace (sp61)) :=
  have _h626 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h627 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact198 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact282 : ¬(LocallyCompactSpace (sp61)) :=
  have _h630 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h631 : Nonempty Prop := condition263
  propLogic100 _ _ _ Shared03.fact202 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact283 : ¬(PrespectralSpace (sp61)) :=
  have _h634 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h635 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact203 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact284 : TopologyByExample.CoherentSpace (sp61) :=
  have _h638 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h639 : Nonempty Prop := condition263
  propLogic133 _ _ _ _ _ Shared03.fact195 fact257 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h642 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h643 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h646 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h647 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact220 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact287 : ¬(Finite (sp61)) :=
  have _h650 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h651 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact211 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact288 : ¬(Countable (sp61)) :=
  have _h654 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h655 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared03.fact208 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact289 : ¬(FirstCountableTopology (sp61)) :=
  have _h658 : Nonempty Prop := condition263
  propLogic34 _ _ Shared03.fact212 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact290 : ¬(SecondCountableTopology (sp61)) :=
  have _h661 : Nonempty Prop := condition263
  propLogic34 _ _ Shared03.fact215 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact291 : ¬(BaireSpace (sp61)) :=
  have _h664 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition262
  have _h665 : Nonempty Prop := condition263
  propLogic78 _ _ _ _ _ _ _ Shared03.fact193 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact292 : T0Space (sp61) :=
  propLogic60 _ _ _ Shared03.fact216 fact256 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact293 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic43 _ _ _ Shared03.fact452 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact294 : ¬(T1Space (sp17)) :=
  propLogic43 _ _ _ Shared03.fact706 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact295 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic43 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact296 : ¬(T2Space (sp17)) :=
  propLogic43 _ _ _ Shared03.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact297 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact298 : T1Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact299 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact300 : TopologyByExample.DSpace (sp45) :=
  propLogic60 _ _ _ fact299 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact301 : TopologyByExample.DSpace (sp17) :=
  propLogic42 _ _ _ Shared03.fact464 fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact302 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact303 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact304 : T25Space TopologyByExample.Tangora :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact305 : T2Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact306 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact307 : TopologyByExample.SoberSpace (sp45) :=
  propLogic60 _ _ _ fact306 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact308 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact309 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic42 _ _ _ Shared03.fact466 fact308 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact310 : TopologyByExample.SoberSpace (sp17) :=
  propLogic42 _ _ _ Shared03.fact465 fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact311 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic43 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty TopologyByExample.Tangora := by
  have h705 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition313 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h707 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h707
private theorem fact314 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h706 : Nonempty TopologyByExample.Tangora := condition312
  have _h708 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic65 _ _ _ _ _ Shared03.fact356 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact315 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic41 _ _ _ fact314 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact316 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h713 : Nonempty TopologyByExample.Tangora := condition312
  have _h714 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact328 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact317 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic41 _ _ _ fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact318 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h719 : Nonempty TopologyByExample.Tangora := condition312
  have _h720 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact327 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact319 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic41 _ _ _ fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact320 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact321 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact322 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic22 _ _ _ fact305 fact321 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact323 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic11 _ _ _ fact306 fact323 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact325 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  have _h733 : Nonempty TopologyByExample.Tangora := condition312
  have _h734 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic43 _ _ _ fact324 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic41 _ _ _ fact325 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact327 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact328 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact329 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact330 : ¬(CompactSpace (sp45)) :=
  have _h743 : Nonempty TopologyByExample.Tangora := condition312
  have _h744 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic43 _ _ _ fact329 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact331 : ¬(CompactSpace (sp17)) :=
  propLogic41 _ _ _ fact330 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact332 : ¬(LocallyCompactSpace (sp45)) :=
  have _h749 : Nonempty TopologyByExample.Tangora := condition312
  have _h750 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic100 _ _ _ fact323 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact333 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic41 _ _ _ fact332 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact334 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact335 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact336 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact337 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact334 fact336 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact338 : ¬(PrespectralSpace (sp45)) :=
  have _h763 : Nonempty TopologyByExample.Tangora := condition312
  have _h764 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic43 _ _ _ fact337 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact339 : ¬(PrespectralSpace (sp17)) :=
  propLogic41 _ _ _ fact338 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact340 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h769 : Nonempty TopologyByExample.Tangora := condition312
  have _h770 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic59 _ _ _ _ _ Shared03.fact335 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact341 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic41 _ _ _ fact340 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact342 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h775 : Nonempty TopologyByExample.Tangora := condition312
  have _h776 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact353 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact343 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic41 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic43 _ _ _ Shared03.fact712 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact345 : ¬(Finite (sp17)) :=
  propLogic43 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact346 : ¬(Countable (sp45)) :=
  have _h785 : Nonempty TopologyByExample.Tangora := condition312
  have _h786 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact338 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact347 : ¬(Countable (sp17)) :=
  propLogic41 _ _ _ fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact348 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact349 : FirstCountableTopology (sp45) :=
  propLogic60 _ _ _ fact348 Shared03.fact348 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact350 : FirstCountableTopology (sp17) :=
  propLogic42 _ _ _ Shared03.fact495 fact349 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact351 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact352 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic83 _ _ fact351 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact353 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact352 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact354 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact355 : ¬(SecondCountableTopology (sp45)) :=
  have _h801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic34 _ _ fact354 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact356 : ¬(SecondCountableTopology (sp17)) :=
  propLogic41 _ _ _ fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact357 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact358 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h807 : Nonempty TopologyByExample.Tangora := condition312
  propLogic0 _ _ fact357 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact359 : ¬(BaireSpace (sp45)) :=
  have _h809 : Nonempty TopologyByExample.Tangora := condition312
  have _h810 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic78 _ _ _ _ _ _ _ fact358 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact360 : ¬(BaireSpace (sp17)) :=
  propLogic41 _ _ _ fact359 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact361 : T0Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact362 : T0Space (sp45) :=
  propLogic60 _ _ _ fact361 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact363 : T0Space (sp17) :=
  propLogic42 _ _ _ Shared03.fact451 fact362 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact364 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact365 : TopologyByExample.TDSpace (sp39) :=
  propLogic60 _ _ _ fact364 Shared02.fact464 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition366 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h825
private theorem fact367 : ¬(T1Space (sp39)) :=
  have _h824 : Nonempty TopologyByExample.Tangora := condition312
  have _h826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic41 _ _ _ Shared02.fact554 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact368 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h829 : Nonempty TopologyByExample.Tangora := condition312
  have _h830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic61 _ _ _ Shared00.fact247 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact369 : ¬(T2Space (sp39)) :=
  have _h833 : Nonempty TopologyByExample.Tangora := condition312
  have _h834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic41 _ _ _ Shared00.fact254 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact370 : TopologyByExample.DSpace (sp39) :=
  propLogic60 _ _ _ fact299 Shared02.fact436 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact371 : TopologyByExample.SoberSpace (sp39) :=
  propLogic60 _ _ _ fact306 Shared02.fact437 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact372 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact373 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact374 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact375 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact376 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h847 : Nonempty TopologyByExample.Tangora := condition312
  have _h848 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact375 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact377 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact364 fact375 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact378 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h853 : Nonempty TopologyByExample.Tangora := condition312
  have _h854 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic62 _ _ _ _ _ fact377 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact379 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact364 fact375 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact380 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h861 : Nonempty TopologyByExample.Tangora := condition312
  have _h862 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact380 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h865 : Nonempty TopologyByExample.Tangora := condition312
  have _h866 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact379 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  have _h869 : Nonempty TopologyByExample.Tangora := condition312
  have _h870 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact324 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact384 : ¬(CompactSpace (sp39)) :=
  have _h873 : Nonempty TopologyByExample.Tangora := condition312
  have _h874 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact329 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact385 : ¬(LocallyCompactSpace (sp39)) :=
  have _h877 : Nonempty TopologyByExample.Tangora := condition312
  have _h878 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic100 _ _ _ fact323 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact386 : ¬(PrespectralSpace (sp39)) :=
  have _h881 : Nonempty TopologyByExample.Tangora := condition312
  have _h882 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact337 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h885 : Nonempty TopologyByExample.Tangora := condition312
  have _h886 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic59 _ _ _ _ _ Shared02.fact443 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h889 : Nonempty TopologyByExample.Tangora := condition312
  have _h890 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic41 _ _ _ Shared02.fact458 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h893 : Nonempty TopologyByExample.Tangora := condition312
  have _h894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic41 _ _ _ Shared00.fact257 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact390 : ¬(Finite (sp39)) :=
  have _h897 : Nonempty TopologyByExample.Tangora := condition312
  have _h898 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic41 _ _ _ Shared00.fact245 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact391 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact392 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic83 _ _ fact391 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact393 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact394 : ¬(Countable (sp39)) :=
  have _h905 : Nonempty TopologyByExample.Tangora := condition312
  have _h906 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic43 _ _ _ fact393 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact395 : FirstCountableTopology (sp39) :=
  propLogic60 _ _ _ fact348 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact396 : ¬(SecondCountableTopology (sp39)) :=
  have _h911 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic34 _ _ fact354 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact397 : ¬(BaireSpace (sp39)) :=
  have _h914 : Nonempty TopologyByExample.Tangora := condition312
  have _h915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic78 _ _ _ _ _ _ _ fact358 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact398 : T0Space (sp39) :=
  propLogic60 _ _ _ fact361 Shared02.fact463 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact399 : TopologyByExample.TDSpace (sp45) :=
  propLogic60 _ _ _ fact364 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact400 : T1Space (sp45) :=
  propLogic60 _ _ _ fact298 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact401 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h924 : Nonempty TopologyByExample.Tangora := condition312
  have _h925 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic61 _ _ _ Shared03.fact529 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact402 : ¬(T2Space (sp45)) :=
  have _h928 : Nonempty TopologyByExample.Tangora := condition312
  have _h929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact533 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h932 : Nonempty TopologyByExample.Tangora := condition312
  have _h933 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact323 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h936 : Nonempty TopologyByExample.Tangora := condition312
  have _h937 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact321 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact405 : ¬(Finite (sp45)) :=
  have _h940 : Nonempty TopologyByExample.Tangora := condition312
  have _h941 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact406 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic37 _ _ fact293 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition407 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h947 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h947
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition408 : Nonempty (sp17) := by
  have h948 : Nonempty TopologyByExample.NatTopScottSpace := condition407
  let : Nonempty TopologyByExample.NatTopScottSpace := h948
  have h946 : Nonempty (sp17) := inferInstance
  exact h946
private theorem fact409 : ¬(T1Space (sp2)) :=
  have _h949 : Nonempty (sp17) := condition408
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact410 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h952 : Nonempty (sp17) := condition408
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact411 : ¬(T2Space (sp2)) :=
  have _h955 : Nonempty (sp17) := condition408
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact412 : TopologyByExample.DSpace (sp2) :=
  propLogic38 _ _ fact301 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact413 : TopologyByExample.WellFilteredSpace (sp2) :=
  propLogic38 _ _ fact309 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact414 : TopologyByExample.SoberSpace (sp2) :=
  propLogic38 _ _ fact310 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact415 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic37 _ _ fact311 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic37 _ _ fact315 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic37 _ _ fact317 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic37 _ _ fact319 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic37 _ _ fact326 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact420 : CompactSpace (sp2) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact421 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic37 _ _ fact333 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact422 : ¬(PrespectralSpace (sp2)) :=
  propLogic37 _ _ fact339 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact423 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic37 _ _ fact341 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact424 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ fact343 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h984 : Nonempty (sp17) := condition408
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact426 : ¬(Finite (sp2)) :=
  propLogic37 _ _ fact345 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact427 : ¬(Countable (sp2)) :=
  propLogic37 _ _ fact347 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact428 : FirstCountableTopology (sp2) :=
  propLogic38 _ _ fact350 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact429 : ¬(SecondCountableTopology (sp2)) :=
  propLogic37 _ _ fact356 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact430 : ¬(BaireSpace (sp2)) :=
  propLogic37 _ _ fact360 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact431 : T0Space (sp2) :=
  propLogic38 _ _ fact363 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact432 : TopologyByExample.TDSpace (sp24) :=
  propLogic38 _ _ fact399 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition433 : Nonempty (sp45) := by
  have h1002 : Nonempty TopologyByExample.Tangora := condition312
  let : Nonempty TopologyByExample.Tangora := h1002
  have h1003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1003
  have h1001 : Nonempty (sp45) := inferInstance
  exact h1001
private theorem fact434 : ¬(T1Space (sp24)) :=
  have _h1004 : Nonempty (sp45) := condition433
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1007 : Nonempty (sp45) := condition433
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact436 : ¬(T2Space (sp24)) :=
  have _h1010 : Nonempty (sp45) := condition433
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact437 : TopologyByExample.DSpace (sp24) :=
  propLogic38 _ _ fact300 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact438 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic38 _ _ fact308 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact439 : TopologyByExample.SoberSpace (sp24) :=
  propLogic38 _ _ fact307 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact440 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic37 _ _ fact403 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact441 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic37 _ _ fact314 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact442 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic37 _ _ fact316 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact443 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic37 _ _ fact318 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact444 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic37 _ _ fact325 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact445 : CompactSpace (sp24) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact446 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic37 _ _ fact332 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact447 : ¬(PrespectralSpace (sp24)) :=
  propLogic37 _ _ fact338 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact448 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic37 _ _ fact340 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact449 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic37 _ _ fact342 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact450 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1039 : Nonempty (sp45) := condition433
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact451 : ¬(Finite (sp24)) :=
  propLogic37 _ _ fact405 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact452 : ¬(Countable (sp24)) :=
  propLogic37 _ _ fact346 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact453 : FirstCountableTopology (sp24) :=
  propLogic38 _ _ fact349 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact454 : ¬(SecondCountableTopology (sp24)) :=
  propLogic37 _ _ fact355 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact455 : ¬(BaireSpace (sp24)) :=
  propLogic37 _ _ fact359 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact456 : T0Space (sp24) :=
  propLogic38 _ _ fact362 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact457 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact452 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact458 : ¬(T1Space (sp52)) :=
  propLogic44 _ _ _ Shared03.fact706 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact459 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact460 : ¬(T2Space (sp52)) :=
  propLogic44 _ _ _ Shared03.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact461 : TopologyByExample.DSpace (sp52) :=
  propLogic79 _ _ _ Shared03.fact464 fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact462 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact463 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic79 _ _ _ Shared03.fact466 fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact464 : TopologyByExample.SoberSpace (sp52) :=
  propLogic79 _ _ _ Shared03.fact465 fact306 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact465 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic44 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact466 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic47 _ _ _ fact377 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact467 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic47 _ _ _ fact380 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact468 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic47 _ _ _ fact379 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact469 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic47 _ _ _ fact324 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact470 : ¬(CompactSpace (sp52)) :=
  propLogic47 _ _ _ fact329 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact471 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic47 _ _ _ fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact472 : ¬(PrespectralSpace (sp52)) :=
  propLogic47 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact473 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact474 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic79 _ _ _ Shared03.fact870 fact473 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact475 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic47 _ _ _ fact475 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact712 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact478 : ¬(Finite (sp52)) :=
  propLogic44 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact479 : ¬(Countable (sp52)) :=
  propLogic47 _ _ _ fact393 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact480 : FirstCountableTopology (sp52) :=
  propLogic79 _ _ _ Shared03.fact495 fact348 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact481 : ¬(SecondCountableTopology (sp52)) :=
  propLogic47 _ _ _ fact354 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact482 : ¬(BaireSpace (sp52)) :=
  propLogic47 _ _ _ fact358 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact483 : T0Space (sp52) :=
  propLogic79 _ _ _ Shared03.fact451 fact361 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact484 : TopologyByExample.TDSpace (sp64) :=
  propLogic60 _ _ _ fact364 fact259 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact485 : ¬(T1Space (sp64)) :=
  have _h1110 : Nonempty TopologyByExample.Tangora := condition312
  have _h1111 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact261 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1114 : Nonempty TopologyByExample.Tangora := condition312
  have _h1115 : Nonempty Prop := condition263
  propLogic61 _ _ _ fact266 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact487 : ¬(T2Space (sp64)) :=
  have _h1118 : Nonempty TopologyByExample.Tangora := condition312
  have _h1119 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact268 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact488 : TopologyByExample.DSpace (sp64) :=
  propLogic60 _ _ _ fact299 fact272 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact489 : TopologyByExample.WellFilteredSpace (sp64) :=
  have _h1124 : Nonempty TopologyByExample.Tangora := condition312
  have _h1125 : Nonempty Prop := condition263
  propLogic132 _ _ _ _ _ fact462 fact257 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact490 : TopologyByExample.SoberSpace (sp64) :=
  propLogic60 _ _ _ fact306 fact270 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h1130 : Nonempty TopologyByExample.Tangora := condition312
  have _h1131 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact375 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h1134 : Nonempty TopologyByExample.Tangora := condition312
  have _h1135 : Nonempty Prop := condition263
  propLogic62 _ _ _ _ _ fact377 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h1138 : Nonempty TopologyByExample.Tangora := condition312
  have _h1139 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact380 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h1142 : Nonempty TopologyByExample.Tangora := condition312
  have _h1143 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact379 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact495 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h1146 : Nonempty TopologyByExample.Tangora := condition312
  have _h1147 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact324 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact496 : ¬(CompactSpace (sp64)) :=
  have _h1150 : Nonempty TopologyByExample.Tangora := condition312
  have _h1151 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact329 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact497 : ¬(LocallyCompactSpace (sp64)) :=
  have _h1154 : Nonempty TopologyByExample.Tangora := condition312
  have _h1155 : Nonempty Prop := condition263
  propLogic100 _ _ _ fact323 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact498 : ¬(PrespectralSpace (sp64)) :=
  have _h1158 : Nonempty TopologyByExample.Tangora := condition312
  have _h1159 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact337 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact499 : TopologyByExample.CoherentSpace (sp64) :=
  have _h1162 : Nonempty TopologyByExample.Tangora := condition312
  have _h1163 : Nonempty Prop := condition263
  propLogic133 _ _ _ _ _ fact473 fact257 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h1166 : Nonempty TopologyByExample.Tangora := condition312
  have _h1167 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact475 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact501 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact502 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic5 _ _ _ fact256 fact501 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1174 : Nonempty TopologyByExample.Tangora := condition312
  have _h1175 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact502 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact504 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1180 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1179 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact504 fact373 h1180
  exact h1179
private theorem fact506 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic15 _ _ _ fact298 fact505 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact507 : ¬(Finite (sp64)) :=
  have _h1182 : Nonempty TopologyByExample.Tangora := condition312
  have _h1183 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact506 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact508 : ¬(Countable (sp64)) :=
  have _h1186 : Nonempty TopologyByExample.Tangora := condition312
  have _h1187 : Nonempty Prop := condition263
  propLogic43 _ _ _ fact393 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact509 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact257 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact510 : FirstCountableTopology Prop :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact511 : FirstCountableTopology (sp64) :=
  propLogic60 _ _ _ fact348 fact510 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact512 : ¬(SecondCountableTopology (sp64)) :=
  have _h1196 : Nonempty Prop := condition263
  propLogic34 _ _ fact354 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact513 : ¬(BaireSpace (sp64)) :=
  have _h1199 : Nonempty TopologyByExample.Tangora := condition312
  have _h1200 : Nonempty Prop := condition263
  propLogic78 _ _ _ _ _ _ _ fact358 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact514 : T0Space (sp64) :=
  propLogic60 _ _ _ fact361 fact256 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact515 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic37 _ _ fact457 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition516 : Nonempty (sp52) := by
  have h1208 : Nonempty TopologyByExample.NatTopScottSpace := condition407
  let : Nonempty TopologyByExample.NatTopScottSpace := h1208
  have h1207 : Nonempty (sp52) := inferInstance
  exact h1207
private theorem fact517 : ¬(T1Space (sp31)) :=
  have _h1209 : Nonempty (sp52) := condition516
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1212 : Nonempty (sp52) := condition516
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact519 : ¬(T2Space (sp31)) :=
  have _h1215 : Nonempty (sp52) := condition516
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact520 : TopologyByExample.DSpace (sp31) :=
  propLogic38 _ _ fact461 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact521 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic38 _ _ fact463 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact522 : TopologyByExample.SoberSpace (sp31) :=
  propLogic38 _ _ fact464 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic37 _ _ fact465 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic37 _ _ fact466 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic37 _ _ fact467 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic37 _ _ fact468 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic37 _ _ fact469 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact528 : CompactSpace (sp31) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact529 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic37 _ _ fact471 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact530 : ¬(PrespectralSpace (sp31)) :=
  propLogic37 _ _ fact472 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic38 _ _ fact474 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic37 _ _ fact476 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1244 : Nonempty (sp52) := condition516
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact534 : ¬(Finite (sp31)) :=
  propLogic37 _ _ fact478 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact535 : ¬(Countable (sp31)) :=
  propLogic37 _ _ fact479 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact536 : FirstCountableTopology (sp31) :=
  propLogic38 _ _ fact480 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact537 : ¬(SecondCountableTopology (sp31)) :=
  propLogic37 _ _ fact481 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact538 : ¬(BaireSpace (sp31)) :=
  propLogic37 _ _ fact482 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact539 : T0Space (sp31) :=
  propLogic38 _ _ fact483 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact540 : TopologyByExample.TDSpace (sp59) :=
  propLogic31 _ _ fact364 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact541 : ¬(T1Space (sp59)) :=
  have _h1261 : Nonempty TopologyByExample.Tangora := condition312
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1264 : Nonempty TopologyByExample.Tangora := condition312
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact543 : ¬(T2Space (sp59)) :=
  have _h1267 : Nonempty TopologyByExample.Tangora := condition312
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact544 : TopologyByExample.DSpace (sp59) :=
  propLogic31 _ _ fact299 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact545 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact546 : TopologyByExample.SoberSpace (sp59) :=
  propLogic31 _ _ fact306 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic32 _ _ fact375 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic32 _ _ fact377 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic32 _ _ fact380 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic32 _ _ fact379 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic32 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact552 : CompactSpace (sp59) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact553 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic32 _ _ fact323 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact554 : ¬(PrespectralSpace (sp59)) :=
  propLogic32 _ _ fact337 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact555 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic31 _ _ fact473 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic32 _ _ fact475 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1296 : Nonempty TopologyByExample.Tangora := condition312
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact558 : ¬(Finite (sp59)) :=
  propLogic32 _ _ fact506 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact559 : ¬(Countable (sp59)) :=
  propLogic32 _ _ fact393 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact560 : FirstCountableTopology (sp59) :=
  propLogic31 _ _ fact348 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact561 : ¬(SecondCountableTopology (sp59)) :=
  propLogic32 _ _ fact354 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact562 : ¬(BaireSpace (sp59)) :=
  propLogic32 _ _ fact358 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact563 : T0Space (sp59) :=
  propLogic31 _ _ fact361 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact564 : TopologyByExample.TDSpace (sp42) :=
  propLogic70 _ _ _ Shared01.fact739 Shared02.fact737 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp53)))
private theorem fact565 : ¬(T1Space (sp42)) :=
  propLogic71 _ _ _ Shared02.fact740 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp53)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact732 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact567 : ¬(T2Space (sp42)) :=
  propLogic71 _ _ _ Shared02.fact741 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp53)))
private theorem fact568 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact728 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact742 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp53)))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact736 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp53)))
private theorem fact571 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic71 _ _ _ Shared02.fact708 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp53)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact735 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp53)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact709 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact714 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact575 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact764 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact576 : ¬(CompactSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact756 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact577 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic69 _ _ _ Shared02.fact636 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact578 : ¬(PrespectralSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp53)))
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition580 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1345 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1345
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1344 : Nonempty TopologyByExample.Telophase := condition7
  have _h1346 : Nonempty TopologyByExample.NatUpperSpace := condition580
  propLogic43 _ _ _ Shared01.fact1029 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic71 _ _ _ fact581 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp53)))
private theorem fact583 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1351 : Nonempty TopologyByExample.Telophase := condition7
  have _h1352 : Nonempty TopologyByExample.NatUpperSpace := condition580
  propLogic41 _ _ _ Shared02.fact252 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic71 _ _ _ fact583 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp53)))
private theorem fact585 : ¬(Finite (sp53)) :=
  have _h1357 : Nonempty TopologyByExample.Telophase := condition7
  have _h1358 : Nonempty TopologyByExample.NatUpperSpace := condition580
  propLogic41 _ _ _ Shared02.fact240 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(Finite (sp42)) :=
  propLogic71 _ _ _ fact585 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp53)))
private theorem fact587 : ¬(Countable (sp42)) :=
  propLogic71 _ _ _ Shared02.fact727 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact588 : FirstCountableTopology (sp42) :=
  propLogic70 _ _ _ Shared01.fact766 Shared02.fact731 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact589 : SecondCountableTopology (sp53) :=
  propLogic60 _ _ _ Shared02.fact729 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : SecondCountableTopology (sp42) :=
  propLogic70 _ _ _ Shared01.fact769 fact589 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact591 : ¬(BaireSpace (sp42)) :=
  propLogic71 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp53)))
private theorem fact592 : T0Space (sp42) :=
  propLogic70 _ _ _ Shared02.fact666 Shared02.fact739 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp53)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact455 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(T1Space (sp29)) :=
  propLogic41 _ _ _ Shared01.fact457 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact450 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(T2Space (sp29)) :=
  propLogic41 _ _ _ Shared01.fact458 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : TopologyByExample.DSpace (sp66) :=
  propLogic46 _ _ _ Shared03.fact748 Shared01.fact731 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact598 : TopologyByExample.DSpace (sp29) :=
  propLogic42 _ _ _ fact597 Shared01.fact447 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact459 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact454 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic41 _ _ _ Shared01.fact437 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact452 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact438 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact440 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition605 : Nonempty ℚ := by
  have h1400 : Nonempty ℚ := inferInstance
  exact h1400
private theorem fact606 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  have _h1399 : Nonempty TopologyByExample.Telophase := condition7
  have _h1401 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact764 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact607 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic43 _ _ _ fact606 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(CompactSpace (sp66)) :=
  have _h1406 : Nonempty TopologyByExample.Telophase := condition7
  have _h1407 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact756 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact609 : ¬(CompactSpace (sp29)) :=
  propLogic43 _ _ _ fact608 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : ¬(LocallyCompactSpace (sp66)) :=
  have _h1412 : Nonempty TopologyByExample.Telophase := condition7
  have _h1413 : Nonempty ℚ := condition605
  propLogic53 _ _ _ Shared02.fact636 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact611 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ _ fact610 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(PrespectralSpace (sp66)) :=
  have _h1418 : Nonempty TopologyByExample.Telophase := condition7
  have _h1419 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact757 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact613 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ _ fact612 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  have _h1424 : Nonempty TopologyByExample.Telophase := condition7
  have _h1425 : Nonempty ℚ := condition605
  propLogic49 _ _ _ _ _ Shared03.fact743 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic43 _ _ _ fact614 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h1430 : Nonempty TopologyByExample.Telophase := condition7
  have _h1431 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact767 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact460 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact619 : ¬(Finite (sp29)) :=
  propLogic41 _ _ _ Shared01.fact448 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : ¬(Countable (sp66)) :=
  have _h1440 : Nonempty TopologyByExample.Telophase := condition7
  have _h1441 : Nonempty ℚ := condition605
  propLogic44 _ _ _ Shared02.fact726 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact621 : ¬(Countable (sp29)) :=
  propLogic43 _ _ _ fact620 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : FirstCountableTopology (sp66) :=
  propLogic46 _ _ _ Shared02.fact730 Shared01.fact766 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact623 : FirstCountableTopology (sp29) :=
  propLogic42 _ _ _ fact622 Shared01.fact449 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact624 : SecondCountableTopology (sp66) :=
  propLogic46 _ _ _ Shared02.fact729 Shared01.fact769 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact625 : SecondCountableTopology (sp29) :=
  propLogic42 _ _ _ fact624 Shared01.fact453 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact626 : ¬(BaireSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact439 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact627 : T0Space (sp66) :=
  propLogic46 _ _ _ Shared03.fact756 Shared02.fact666 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact628 : T0Space (sp29) :=
  propLogic42 _ _ _ fact627 Shared01.fact456 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact629 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact703 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact630 : ¬(T1Space (sp40)) :=
  propLogic71 _ _ _ Shared01.fact706 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact631 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact696 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact632 : ¬(T2Space (sp40)) :=
  propLogic71 _ _ _ Shared01.fact707 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact633 : TopologyByExample.DSpace (sp40) :=
  propLogic70 _ _ _ Shared01.fact731 Shared01.fact692 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact634 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic70 _ _ _ Shared01.fact770 Shared01.fact708 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact635 : TopologyByExample.SoberSpace (sp40) :=
  propLogic70 _ _ _ Shared01.fact736 Shared01.fact702 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
private theorem fact636 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic71 _ _ _ Shared01.fact672 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact637 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact699 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact638 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact675 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact682 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact640 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic69 _ _ _ Shared01.fact764 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact641 : ¬(CompactSpace (sp40)) :=
  propLogic69 _ _ _ Shared01.fact756 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact642 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic69 _ _ _ Shared02.fact636 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact643 : ¬(PrespectralSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact687 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact644 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact684 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1492 : Nonempty TopologyByExample.Telophase := condition7
  have _h1493 : Nonempty TopologyByExample.NatTopScottSpace := condition407
  propLogic43 _ _ _ Shared01.fact1029 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic71 _ _ _ fact645 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1498 : Nonempty TopologyByExample.Telophase := condition7
  have _h1499 : Nonempty TopologyByExample.NatTopScottSpace := condition407
  propLogic41 _ _ _ Shared03.fact712 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact648 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic71 _ _ _ fact647 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact649 : ¬(Finite (sp51)) :=
  have _h1504 : Nonempty TopologyByExample.Telophase := condition7
  have _h1505 : Nonempty TopologyByExample.NatTopScottSpace := condition407
  propLogic41 _ _ _ Shared03.fact692 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact650 : ¬(Finite (sp40)) :=
  propLogic71 _ _ _ fact649 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact651 : ¬(Countable (sp51)) :=
  have _h1510 : Nonempty TopologyByExample.Telophase := condition7
  have _h1511 : Nonempty TopologyByExample.NatTopScottSpace := condition407
  propLogic43 _ _ _ Shared02.fact726 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact652 : ¬(Countable (sp40)) :=
  propLogic71 _ _ _ fact651 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact653 : FirstCountableTopology (sp40) :=
  propLogic70 _ _ _ Shared01.fact766 Shared01.fact695 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact654 : SecondCountableTopology (sp40) :=
  propLogic70 _ _ _ Shared01.fact769 Shared01.fact700 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact655 : ¬(BaireSpace (sp40)) :=
  propLogic69 _ _ _ Shared02.fact637 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact656 : T0Space (sp40) :=
  propLogic70 _ _ _ Shared02.fact666 Shared01.fact705 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact657 : TopologyByExample.TDSpace (sp66) :=
  propLogic46 _ _ _ Shared02.fact712 Shared01.fact739 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact658 : T1Space (sp66) :=
  propLogic46 _ _ _ Shared03.fact747 Shared02.fact651 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1527 : Nonempty TopologyByExample.Telophase := condition7
  have _h1528 : Nonempty ℚ := condition605
  propLogic55 _ _ _ Shared01.fact1028 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact660 : ¬(T2Space (sp66)) :=
  have _h1531 : Nonempty TopologyByExample.Telophase := condition7
  have _h1532 : Nonempty ℚ := condition605
  propLogic44 _ _ _ Shared01.fact1030 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact661 : TopologyByExample.SoberSpace (sp66) :=
  propLogic46 _ _ _ Shared03.fact753 Shared01.fact736 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact662 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ fact661 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact663 : ¬(AlexandrovDiscrete (sp66)) :=
  have _h1539 : Nonempty TopologyByExample.Telophase := condition7
  have _h1540 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact751 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact664 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  have _h1543 : Nonempty TopologyByExample.Telophase := condition7
  have _h1544 : Nonempty ℚ := condition605
  propLogic54 _ _ _ _ _ Shared01.fact768 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact665 : ¬(TopologyByExample.BSpace (sp66)) :=
  have _h1547 : Nonempty TopologyByExample.Telophase := condition7
  have _h1548 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact753 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact666 : ¬(TopologyByExample.CSpace (sp66)) :=
  have _h1551 : Nonempty TopologyByExample.Telophase := condition7
  have _h1552 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact752 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1555 : Nonempty TopologyByExample.Telophase := condition7
  have _h1556 : Nonempty ℚ := condition605
  propLogic44 _ _ _ Shared01.fact1032 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact668 : ¬(Finite (sp66)) :=
  have _h1559 : Nonempty TopologyByExample.Telophase := condition7
  have _h1560 : Nonempty ℚ := condition605
  propLogic47 _ _ _ Shared01.fact765 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact669 : ¬(BaireSpace (sp66)) :=
  have _h1563 : Nonempty TopologyByExample.Telophase := condition7
  have _h1564 : Nonempty ℚ := condition605
  propLogic77 _ _ _ _ _ _ _ Shared02.fact637 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact670 : TopologyByExample.TDSpace (sp22) :=
  propLogic38 _ _ fact564 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty (sp42) := by
  have h1570 : Nonempty ℚ := condition605
  let : Nonempty ℚ := h1570
  have h1569 : Nonempty (sp42) := inferInstance
  exact h1569
private theorem fact672 : ¬(T1Space (sp22)) :=
  have _h1571 : Nonempty (sp42) := condition671
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1574 : Nonempty (sp42) := condition671
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact674 : ¬(T2Space (sp22)) :=
  have _h1577 : Nonempty (sp42) := condition671
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact675 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic37 _ _ fact568 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic37 _ _ fact569 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic37 _ _ fact570 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic37 _ _ fact571 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic37 _ _ fact572 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic37 _ _ fact573 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact681 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic37 _ _ fact574 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact682 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic37 _ _ fact575 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact683 : CompactSpace (sp22) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact684 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic37 _ _ fact577 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact685 : ¬(PrespectralSpace (sp22)) :=
  propLogic37 _ _ fact578 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact686 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic37 _ _ fact579 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic37 _ _ fact582 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1606 : Nonempty (sp42) := condition671
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact689 : ¬(Finite (sp22)) :=
  propLogic37 _ _ fact586 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact690 : ¬(Countable (sp22)) :=
  propLogic37 _ _ fact587 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact691 : FirstCountableTopology (sp22) :=
  propLogic38 _ _ fact588 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact692 : SecondCountableTopology (sp22) :=
  propLogic38 _ _ fact590 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact693 : ¬(BaireSpace (sp22)) :=
  propLogic37 _ _ fact591 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact694 : T0Space (sp22) :=
  propLogic38 _ _ fact592 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact695 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic37 _ _ fact593 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition696 : Nonempty (sp66) := by
  have h1625 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1625
  have h1626 : Nonempty ℚ := condition605
  let : Nonempty ℚ := h1626
  have h1624 : Nonempty (sp66) := inferInstance
  exact h1624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition697 : Nonempty (sp29) := by
  have h1627 : Nonempty (sp66) := condition696
  let : Nonempty (sp66) := h1627
  have h1623 : Nonempty (sp29) := inferInstance
  exact h1623
private theorem fact698 : ¬(T1Space (sp6)) :=
  have _h1628 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact699 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1631 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact700 : ¬(T2Space (sp6)) :=
  have _h1634 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact701 : TopologyByExample.DSpace (sp6) :=
  propLogic38 _ _ fact598 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact702 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic37 _ _ fact599 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact703 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic37 _ _ fact600 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact704 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic37 _ _ fact601 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact705 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic37 _ _ fact602 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact706 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic37 _ _ fact603 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact707 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic37 _ _ fact604 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact708 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic37 _ _ fact607 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact709 : CompactSpace (sp6) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact710 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic37 _ _ fact611 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact711 : ¬(PrespectralSpace (sp6)) :=
  propLogic37 _ _ fact613 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact712 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic37 _ _ fact615 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact713 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic37 _ _ fact617 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact714 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1663 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact715 : ¬(Finite (sp6)) :=
  propLogic37 _ _ fact619 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact716 : ¬(Countable (sp6)) :=
  propLogic37 _ _ fact621 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact717 : FirstCountableTopology (sp6) :=
  propLogic38 _ _ fact623 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact718 : SecondCountableTopology (sp6) :=
  propLogic38 _ _ fact625 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact719 : ¬(BaireSpace (sp6)) :=
  propLogic37 _ _ fact626 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact720 : T0Space (sp6) :=
  propLogic38 _ _ fact628 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact721 : TopologyByExample.TDSpace (sp50) :=
  propLogic38 _ _ fact657 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact722 : TopologyByExample.TDSpace (sp32) :=
  propLogic79 _ _ _ Shared03.fact308 fact721 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact723 : ¬(T1Space (sp50)) :=
  have _h1683 : Nonempty (sp66) := condition696
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact724 : ¬(T1Space (sp32)) :=
  propLogic47 _ _ _ fact723 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact725 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic44 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact726 : ¬(T2Space (sp32)) :=
  propLogic44 _ _ _ Shared02.fact556 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact727 : TopologyByExample.DSpace (sp50) :=
  propLogic38 _ _ fact597 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact728 : TopologyByExample.DSpace (sp32) :=
  propLogic79 _ _ _ Shared03.fact276 fact727 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact277 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact278 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic44 _ _ _ Shared03.fact273 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact309 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact280 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact279 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic37 _ _ fact606 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact736 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic47 _ _ _ fact735 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact737 : CompactSpace (sp50) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact738 : CompactSpace (sp32) :=
  propLogic79 _ _ _ Shared03.fact521 fact737 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact739 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic37 _ _ fact610 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact740 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic47 _ _ _ fact739 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact741 : ¬(PrespectralSpace (sp50)) :=
  propLogic37 _ _ fact612 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact742 : ¬(PrespectralSpace (sp32)) :=
  propLogic47 _ _ _ fact741 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact743 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic37 _ _ fact614 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact744 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic47 _ _ _ fact743 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact745 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic37 _ _ fact616 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic47 _ _ _ fact745 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic44 _ _ _ Shared02.fact560 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact748 : ¬(Finite (sp32)) :=
  propLogic44 _ _ _ Shared03.fact301 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact749 : ¬(Countable (sp50)) :=
  propLogic37 _ _ fact620 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact750 : ¬(Countable (sp32)) :=
  propLogic47 _ _ _ fact749 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact751 : FirstCountableTopology (sp50) :=
  propLogic38 _ _ fact622 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact752 : FirstCountableTopology (sp32) :=
  propLogic79 _ _ _ Shared03.fact304 fact751 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact753 : SecondCountableTopology (sp50) :=
  propLogic38 _ _ fact624 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact754 : SecondCountableTopology (sp32) :=
  propLogic79 _ _ _ Shared03.fact303 fact753 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact755 : ¬(BaireSpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact286 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact756 : T0Space (sp50) :=
  propLogic38 _ _ fact627 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact757 : T0Space (sp32) :=
  propLogic79 _ _ _ Shared03.fact314 fact756 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact758 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic37 _ _ fact629 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition759 : Nonempty (sp40) := by
  have h1756 : Nonempty ℚ := condition605
  let : Nonempty ℚ := h1756
  have h1755 : Nonempty (sp40) := inferInstance
  exact h1755
private theorem fact760 : ¬(T1Space (sp21)) :=
  have _h1757 : Nonempty (sp40) := condition759
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact761 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1760 : Nonempty (sp40) := condition759
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact762 : ¬(T2Space (sp21)) :=
  have _h1763 : Nonempty (sp40) := condition759
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact763 : TopologyByExample.DSpace (sp21) :=
  propLogic38 _ _ fact633 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact764 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic38 _ _ fact634 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact765 : TopologyByExample.SoberSpace (sp21) :=
  propLogic38 _ _ fact635 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact766 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic37 _ _ fact636 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact767 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic37 _ _ fact637 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact768 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic37 _ _ fact638 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact769 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic37 _ _ fact639 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact770 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic37 _ _ fact640 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact771 : CompactSpace (sp21) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact772 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic37 _ _ fact642 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact773 : ¬(PrespectralSpace (sp21)) :=
  propLogic37 _ _ fact643 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact774 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic37 _ _ fact644 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact775 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic37 _ _ fact646 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact776 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1792 : Nonempty (sp40) := condition759
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact777 : ¬(Finite (sp21)) :=
  propLogic37 _ _ fact650 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact778 : ¬(Countable (sp21)) :=
  propLogic37 _ _ fact652 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact779 : FirstCountableTopology (sp21) :=
  propLogic38 _ _ fact653 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact780 : SecondCountableTopology (sp21) :=
  propLogic38 _ _ fact654 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact781 : ¬(BaireSpace (sp21)) :=
  propLogic37 _ _ fact655 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact782 : T0Space (sp21) :=
  propLogic38 _ _ fact656 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1807 : Nonempty (sp66) := condition696
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact784 : ¬(T2Space (sp50)) :=
  have _h1810 : Nonempty (sp66) := condition696
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact785 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic38 _ _ fact662 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact786 : TopologyByExample.SoberSpace (sp50) :=
  propLogic38 _ _ fact661 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic37 _ _ fact663 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic37 _ _ fact664 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact789 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic37 _ _ fact665 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact790 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic37 _ _ fact666 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1825 : Nonempty (sp66) := condition696
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact792 : ¬(Finite (sp50)) :=
  propLogic37 _ _ fact668 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact793 : ¬(BaireSpace (sp50)) :=
  propLogic37 _ _ fact669 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact794 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact967 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact795 : ¬(T1Space (sp46)) :=
  propLogic41 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact658 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact797 : ¬(T2Space (sp46)) :=
  propLogic41 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact798 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact957 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact964 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact965 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic43 _ _ _ Shared03.fact940 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact802 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic42 _ _ _ Shared03.fact962 Shared02.fact338 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact943 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact804 : TopologyByExample.CSpace (sp46) :=
  propLogic42 _ _ _ Shared03.fact953 Shared03.fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact805 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic42 _ _ _ Shared03.fact955 Shared03.fact650 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact806 : ¬(CompactSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact950 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact807 : LocallyCompactSpace (sp46) :=
  propLogic42 _ _ _ Shared03.fact954 Shared03.fact649 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact808 : ¬(PrespectralSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact942 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact809 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact644 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact698 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact679 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact812 : ¬(Finite (sp46)) :=
  propLogic41 _ _ _ Shared02.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact813 : ¬(Countable (sp46)) :=
  propLogic43 _ _ _ Shared03.fact939 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact814 : FirstCountableTopology (sp46) :=
  propLogic42 _ _ _ Shared03.fact959 Shared03.fact656 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact815 : SecondCountableTopology (sp46) :=
  propLogic42 _ _ _ Shared03.fact938 Shared03.fact701 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact816 : ¬(BaireSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact945 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact817 : T0Space (sp46) :=
  propLogic42 _ _ _ Shared03.fact937 Shared03.fact666 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact818 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact664 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition819 : Nonempty TopologyByExample.RealScottSpace := by
  have h1883 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1883
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition820 : Nonempty (sp38) := by
  have h1884 : Nonempty TopologyByExample.RealScottSpace := condition819
  let : Nonempty TopologyByExample.RealScottSpace := h1884
  have h1885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1885
  have h1882 : Nonempty (sp38) := inferInstance
  exact h1882
private theorem fact821 : ¬(T1Space (sp18)) :=
  have _h1886 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1889 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact823 : ¬(T2Space (sp18)) :=
  have _h1892 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact824 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact649 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact825 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact669 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact826 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact662 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact827 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic37 _ _ Shared01.fact633 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact828 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic37 _ _ Shared01.fact657 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact829 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact634 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact830 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact637 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact831 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic38 _ _ Shared01.fact646 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact832 : CompactSpace (sp18) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact833 : LocallyCompactSpace (sp18) :=
  propLogic38 _ _ Shared01.fact655 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact834 : ¬(PrespectralSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact642 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact835 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact638 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact656 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1921 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact838 : ¬(Finite (sp18)) :=
  propLogic37 _ _ Shared01.fact650 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact839 : ¬(Countable (sp18)) :=
  propLogic37 _ _ Shared01.fact647 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact840 : FirstCountableTopology (sp18) :=
  propLogic38 _ _ Shared01.fact653 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact841 : SecondCountableTopology (sp18) :=
  propLogic38 _ _ Shared01.fact658 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact842 : ¬(BaireSpace (sp18)) :=
  propLogic37 _ _ Shared01.fact636 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact843 : T0Space (sp18) :=
  propLogic38 _ _ Shared01.fact665 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact844 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact455 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact845 : ¬(T1Space (sp33)) :=
  propLogic71 _ _ _ Shared01.fact457 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact450 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact847 : ¬(T2Space (sp33)) :=
  propLogic71 _ _ _ Shared01.fact458 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact848 : TopologyByExample.DSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact748 Shared01.fact447 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact459 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact454 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact851 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic71 _ _ _ Shared01.fact437 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact452 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact438 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact440 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact855 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic70 _ _ _ Shared02.fact721 Shared01.fact445 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : CompactSpace (sp33) :=
  propLogic70 _ _ _ Shared02.fact717 Shared01.fact443 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : LocallyCompactSpace (sp33) :=
  propLogic70 _ _ _ Shared02.fact720 Shared01.fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : ¬(PrespectralSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic69 _ _ _ Shared03.fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic69 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : ¬(Finite (sp33)) :=
  propLogic71 _ _ _ Shared01.fact448 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact863 : ¬(Countable (sp33)) :=
  propLogic69 _ _ _ Shared02.fact726 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : FirstCountableTopology (sp33) :=
  propLogic70 _ _ _ Shared02.fact730 Shared01.fact449 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact865 : SecondCountableTopology (sp33) :=
  propLogic70 _ _ _ Shared02.fact729 Shared01.fact453 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact866 : ¬(BaireSpace (sp33)) :=
  propLogic71 _ _ _ Shared01.fact439 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact867 : T0Space (sp33) :=
  propLogic70 _ _ _ Shared03.fact756 Shared01.fact456 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact868 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic37 _ _ fact794 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty (sp46) := by
  have h1987 : Nonempty TopologyByExample.RealScottSpace := condition819
  let : Nonempty TopologyByExample.RealScottSpace := h1987
  have h1986 : Nonempty (sp46) := inferInstance
  exact h1986
private theorem fact870 : ¬(T1Space (sp26)) :=
  have _h1988 : Nonempty (sp46) := condition869
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1991 : Nonempty (sp46) := condition869
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact872 : ¬(T2Space (sp26)) :=
  have _h1994 : Nonempty (sp46) := condition869
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact873 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic37 _ _ fact798 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic37 _ _ fact799 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic37 _ _ fact800 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic37 _ _ fact801 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact877 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic38 _ _ fact802 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic37 _ _ fact803 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact879 : TopologyByExample.CSpace (sp26) :=
  propLogic38 _ _ fact804 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic38 _ _ fact805 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact881 : CompactSpace (sp26) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact882 : LocallyCompactSpace (sp26) :=
  propLogic38 _ _ fact807 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact883 : ¬(PrespectralSpace (sp26)) :=
  propLogic37 _ _ fact808 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic37 _ _ fact809 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic37 _ _ fact810 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2023 : Nonempty (sp46) := condition869
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact887 : ¬(Finite (sp26)) :=
  propLogic37 _ _ fact812 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact888 : ¬(Countable (sp26)) :=
  propLogic37 _ _ fact813 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact889 : FirstCountableTopology (sp26) :=
  propLogic38 _ _ fact814 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact890 : SecondCountableTopology (sp26) :=
  propLogic38 _ _ fact815 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact891 : ¬(BaireSpace (sp26)) :=
  propLogic37 _ _ fact816 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact892 : T0Space (sp26) :=
  propLogic38 _ _ fact817 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact893 : TopologyByExample.TDSpace (sp62) :=
  propLogic60 _ _ _ Shared00.fact124 fact259 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition894 : Nonempty TopologyByExample.ErdosSpace := by
  have h2040 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h2040
private theorem fact895 : ¬(T1Space (sp62)) :=
  have _h2041 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2042 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact261 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2045 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2046 : Nonempty Prop := condition263
  propLogic61 _ _ _ fact266 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact897 : ¬(T2Space (sp62)) :=
  have _h2049 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2050 : Nonempty Prop := condition263
  propLogic41 _ _ _ fact268 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact898 : TopologyByExample.DSpace (sp62) :=
  propLogic60 _ _ _ Shared00.fact120 fact272 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact899 : TopologyByExample.WellFilteredSpace (sp62) :=
  have _h2055 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2056 : Nonempty Prop := condition263
  propLogic132 _ _ _ _ _ Shared00.fact127 fact257 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact900 : TopologyByExample.SoberSpace (sp62) :=
  propLogic60 _ _ _ Shared00.fact117 fact270 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact901 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2061 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2062 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact102 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2065 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2066 : Nonempty Prop := condition263
  propLogic62 _ _ _ _ _ Shared00.fact125 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2069 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2070 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact105 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2073 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2074 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact114 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact905 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h2077 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2078 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact118 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact906 : ¬(CompactSpace (sp62)) :=
  have _h2081 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2082 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact116 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact907 : ¬(LocallyCompactSpace (sp62)) :=
  have _h2085 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2086 : Nonempty Prop := condition263
  propLogic100 _ _ _ Shared00.fact113 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact908 : ¬(PrespectralSpace (sp62)) :=
  have _h2089 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2090 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact104 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact909 : TopologyByExample.CoherentSpace (sp62) :=
  have _h2093 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2094 : Nonempty Prop := condition263
  propLogic133 _ _ _ _ _ Shared00.fact115 fact257 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h2097 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2098 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact123 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2101 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2102 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact100 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact912 : ¬(Finite (sp62)) :=
  have _h2105 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2106 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact913 : ¬(Countable (sp62)) :=
  have _h2109 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2110 : Nonempty Prop := condition263
  propLogic43 _ _ _ Shared00.fact119 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact914 : FirstCountableTopology (sp62) :=
  propLogic60 _ _ _ Shared00.fact122 fact510 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact915 : SecondCountableTopology (sp62) :=
  propLogic60 _ _ _ Shared00.fact109 fact509 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact916 : ¬(BaireSpace (sp62)) :=
  have _h2117 : Nonempty TopologyByExample.ErdosSpace := condition894
  have _h2118 : Nonempty Prop := condition263
  propLogic78 _ _ _ _ _ _ _ Shared00.fact108 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact917 : T0Space (sp62) :=
  propLogic60 _ _ _ Shared00.fact126 fact256 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact918 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic37 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition919 : Nonempty (sp25) := by
  have h2126 : Nonempty TopologyByExample.RealScottSpace := condition819
  let : Nonempty TopologyByExample.RealScottSpace := h2126
  have h2125 : Nonempty (sp25) := inferInstance
  exact h2125
private theorem fact920 : ¬(T1Space (sp3)) :=
  have _h2127 : Nonempty (sp25) := condition919
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2130 : Nonempty (sp25) := condition919
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact922 : ¬(T2Space (sp3)) :=
  have _h2133 : Nonempty (sp25) := condition919
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact923 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic37 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic37 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic37 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic75 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic37 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic37 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact930 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic38 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact931 : ¬(CompactSpace (sp3)) :=
  propLogic37 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact932 : LocallyCompactSpace (sp3) :=
  propLogic38 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact933 : ¬(PrespectralSpace (sp3)) :=
  propLogic37 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic37 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic37 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2162 : Nonempty (sp25) := condition919
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact937 : ¬(Finite (sp3)) :=
  propLogic37 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact938 : ¬(Countable (sp3)) :=
  propLogic37 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact939 : ¬(FirstCountableTopology (sp3)) :=
  propLogic37 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact940 : ¬(SecondCountableTopology (sp3)) :=
  propLogic37 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact941 : BaireSpace (sp3) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact942 : T0Space (sp3) :=
  propLogic38 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact943 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact944 : ¬(T1Space (sp11)) :=
  propLogic71 _ _ _ Shared00.fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact946 : ¬(T2Space (sp11)) :=
  propLogic71 _ _ _ Shared00.fact536 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact947 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact519 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact948 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact537 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact949 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact529 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact950 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic71 _ _ _ Shared00.fact499 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact509 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact954 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic70 _ _ _ Shared02.fact721 Shared00.fact516 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact955 : CompactSpace (sp11) :=
  propLogic70 _ _ _ Shared02.fact717 Shared00.fact513 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact956 : LocallyCompactSpace (sp11) :=
  propLogic70 _ _ _ Shared02.fact720 Shared00.fact526 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact957 : ¬(PrespectralSpace (sp11)) :=
  propLogic69 _ _ _ Shared02.fact704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact958 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact959 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic69 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic71 _ _ _ Shared00.fact544 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact961 : ¬(Finite (sp11)) :=
  propLogic71 _ _ _ Shared00.fact522 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact962 : ¬(Countable (sp11)) :=
  propLogic71 _ _ _ Shared00.fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact963 : ¬(FirstCountableTopology (sp11)) :=
  propLogic71 _ _ _ Shared00.fact523 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact964 : ¬(SecondCountableTopology (sp11)) :=
  propLogic71 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact965 : BaireSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact740 Shared00.fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact966 : T0Space (sp11) :=
  propLogic70 _ _ _ Shared03.fact756 Shared00.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp35)))
private theorem fact967 : TopologyByExample.TDSpace (sp13) :=
  propLogic38 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact968 : ¬(T1Space (sp13)) :=
  have _h2227 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2230 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact970 : ¬(T2Space (sp13)) :=
  have _h2233 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact971 : TopologyByExample.DSpace (sp13) :=
  propLogic38 _ _ fact117 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact972 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic37 _ _ fact119 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact973 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic37 _ _ fact121 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact974 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic75 _ _ fact123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic97 _ _ _ fact125 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic37 _ _ fact127 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic37 _ _ fact129 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact978 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic38 _ _ fact131 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact979 : CompactSpace (sp13) :=
  propLogic38 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact980 : LocallyCompactSpace (sp13) :=
  propLogic38 _ _ fact134 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact981 : ¬(PrespectralSpace (sp13)) :=
  propLogic37 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact982 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic37 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic37 _ _ fact140 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2262 : Nonempty (sp37) := condition113
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact985 : ¬(Finite (sp13)) :=
  propLogic37 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact986 : ¬(Countable (sp13)) :=
  propLogic37 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact987 : ¬(FirstCountableTopology (sp13)) :=
  propLogic37 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact988 : ¬(SecondCountableTopology (sp13)) :=
  propLogic37 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact989 : BaireSpace (sp13) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact990 : T0Space (sp13) :=
  propLogic38 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact991 : CompactSpace (sp54) :=
  propLogic60 _ _ _ Shared02.fact717 Shared02.fact586 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact992 : TopologyByExample.TDSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact1088 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact993 : T1Space (sp41) :=
  propLogic60 _ _ _ Shared02.fact1087 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition994 : Nonempty TopologyByExample.ThomasPlank := by
  have h2283 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h2283
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h2284 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2285 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic61 _ _ _ Shared03.fact529 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact996 : ¬(T2Space (sp41)) :=
  have _h2288 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2289 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact533 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact997 : TopologyByExample.DSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact1106 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact998 : TopologyByExample.SoberSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact1109 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h2298 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2299 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact323 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h2302 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2303 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic65 _ _ _ _ _ Shared03.fact356 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h2306 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2307 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact328 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h2310 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2311 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact327 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1004 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact1102 Shared03.fact527 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1005 : ¬(CompactSpace (sp41)) :=
  have _h2316 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2317 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic43 _ _ _ Shared02.fact1095 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1006 : LocallyCompactSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact1100 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1007 : PrespectralSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact1101 Shared03.fact524 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1008 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h2324 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2325 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic59 _ _ _ _ _ Shared03.fact335 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h2328 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2329 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact353 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2332 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2333 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact321 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1011 : ¬(Finite (sp41)) :=
  have _h2336 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2337 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1012 : ¬(Countable (sp41)) :=
  have _h2340 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic41 _ _ _ Shared03.fact338 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1013 : ¬(FirstCountableTopology (sp41)) :=
  have _h2344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic34 _ _ Shared02.fact1083 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1014 : ¬(SecondCountableTopology (sp41)) :=
  have _h2347 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic34 _ _ Shared02.fact1108 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1015 : BaireSpace (sp41) :=
  have _h2350 : Nonempty TopologyByExample.ThomasPlank := condition994
  have _h2351 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition313
  propLogic58 _ _ _ _ _ _ _ Shared02.fact1092 Shared03.fact526 Shared03.fact573 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1016 : T0Space (sp41) :=
  propLogic60 _ _ _ Shared02.fact1110 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1017 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact733 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1018 : ¬(T1Space (sp7)) :=
  propLogic71 _ _ _ Shared00.fact491 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1019 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact474 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1020 : ¬(T2Space (sp7)) :=
  propLogic71 _ _ _ Shared00.fact493 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1021 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1022 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact494 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1023 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact485 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic71 _ _ _ Shared00.fact450 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1025 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact478 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1026 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact451 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1027 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact454 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1028 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact723 Shared00.fact464 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1029 : CompactSpace (sp7) :=
  propLogic70 _ _ _ Shared02.fact586 Shared00.fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1030 : LocallyCompactSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact716 Shared00.fact475 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1031 : PrespectralSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact715 Shared00.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1032 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact455 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact477 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1034 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact495 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1035 : ¬(Finite (sp7)) :=
  propLogic71 _ _ _ Shared00.fact470 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1036 : ¬(Countable (sp7)) :=
  propLogic71 _ _ _ Shared00.fact466 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1037 : ¬(FirstCountableTopology (sp7)) :=
  propLogic69 _ _ _ Shared03.fact728 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1038 : ¬(SecondCountableTopology (sp7)) :=
  propLogic71 _ _ _ Shared00.fact481 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1039 : BaireSpace (sp7) :=
  propLogic70 _ _ _ Shared01.fact776 Shared00.fact453 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1040 : T0Space (sp7) :=
  propLogic70 _ _ _ Shared03.fact725 Shared00.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1041 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2404 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2404
private theorem fact1042 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2405 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2406 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared01.fact773 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2409 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2410 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic54 _ _ _ _ _ Shared01.fact790 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2413 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2414 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared01.fact775 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2417 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2418 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared01.fact774 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : CompactSpace (sp49) :=
  propLogic46 _ _ _ Shared03.fact686 Shared02.fact586 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2423 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2424 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic44 _ _ _ Shared03.fact698 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : ¬(Finite (sp49)) :=
  have _h2427 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2428 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic44 _ _ _ Shared02.fact330 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : ¬(Countable (sp49)) :=
  have _h2431 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  have _h2432 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared03.fact745 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : ¬(SecondCountableTopology (sp49)) :=
  have _h2435 : Nonempty TopologyByExample.PosetTwoZeros := condition1041
  propLogic34 _ _ Shared01.fact791 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1051 : TopologyByExample.TDSpace (sp55) :=
  propLogic31 _ _ Shared02.fact1088 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1052 : ¬(T1Space (sp55)) :=
  have _h2440 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2443 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1054 : ¬(T2Space (sp55)) :=
  have _h2446 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1055 : TopologyByExample.DSpace (sp55) :=
  propLogic31 _ _ Shared02.fact1106 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1056 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ Shared02.fact1086 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1057 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic2 _ _ fact1056 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1058 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic31 _ _ fact1057 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1059 : TopologyByExample.SoberSpace (sp55) :=
  propLogic31 _ _ Shared02.fact1109 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1060 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic34 _ _ Shared02.fact1084 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1061 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic98 _ _ _ Shared02.fact1107 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1062 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic32 _ _ Shared02.fact1090 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1063 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic32 _ _ Shared02.fact1089 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1064 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic31 _ _ Shared02.fact1102 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1065 : ¬(CompactSpace (sp55)) :=
  propLogic32 _ _ Shared02.fact1095 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1066 : LocallyCompactSpace (sp55) :=
  propLogic31 _ _ Shared02.fact1100 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1067 : PrespectralSpace (sp55) :=
  propLogic31 _ _ Shared02.fact1101 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1068 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1069 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic31 _ _ fact1068 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1070 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ Shared02.fact1095 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1071 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic32 _ _ fact1070 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1072 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2483 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1073 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ Shared02.fact1108 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1074 : ¬(Finite (sp55)) :=
  propLogic32 _ _ fact1073 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1075 : ¬(Countable (sp55)) :=
  propLogic32 _ _ Shared02.fact1105 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1076 : ¬(FirstCountableTopology (sp55)) :=
  propLogic32 _ _ Shared02.fact1083 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1077 : ¬(SecondCountableTopology (sp55)) :=
  propLogic32 _ _ Shared02.fact1108 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1078 : BaireSpace (sp55) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1079 : T0Space (sp55) :=
  propLogic31 _ _ Shared02.fact1110 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1080 : TopologyByExample.TDSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1088 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1081 : ¬(T1Space (sp56)) :=
  have _h2502 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1082 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2505 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1083 : ¬(T2Space (sp56)) :=
  have _h2508 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1084 : TopologyByExample.DSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1106 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1085 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic31 _ _ fact1057 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1086 : TopologyByExample.SoberSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1109 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1087 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic32 _ _ Shared02.fact1084 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1088 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic32 _ _ Shared02.fact1107 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1089 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic32 _ _ Shared02.fact1090 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1090 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic32 _ _ Shared02.fact1089 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1091 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1102 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1092 : CompactSpace (sp56) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1093 : LocallyCompactSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1100 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1094 : PrespectralSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1101 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1095 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic31 _ _ fact1068 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1096 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic32 _ _ fact1070 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1097 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2537 : Nonempty TopologyByExample.ThomasPlank := condition994
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1098 : ¬(Finite (sp56)) :=
  propLogic32 _ _ fact1073 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1099 : ¬(Countable (sp56)) :=
  propLogic32 _ _ Shared02.fact1105 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1100 : ¬(FirstCountableTopology (sp56)) :=
  propLogic32 _ _ Shared02.fact1083 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1101 : ¬(SecondCountableTopology (sp56)) :=
  propLogic32 _ _ Shared02.fact1108 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1102 : BaireSpace (sp56) :=
  propLogic31 _ _ Shared02.fact1092 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1103 : T0Space (sp56) :=
  propLogic31 _ _ Shared02.fact1110 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1104 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic37 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1105 : ¬(T1Space (sp5)) :=
  have _h2554 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1106 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2557 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1107 : ¬(T2Space (sp5)) :=
  have _h2560 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1108 : TopologyByExample.DSpace (sp5) :=
  propLogic38 _ _ fact598 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1109 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic37 _ _ fact599 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic37 _ _ fact600 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic75 _ _ fact601 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1112 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic97 _ _ _ fact602 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic37 _ _ fact603 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic37 _ _ fact604 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1115 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic37 _ _ fact607 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1116 : ¬(CompactSpace (sp5)) :=
  propLogic37 _ _ fact609 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1117 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic37 _ _ fact611 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1118 : ¬(PrespectralSpace (sp5)) :=
  propLogic37 _ _ fact613 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1119 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic37 _ _ fact615 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic37 _ _ fact617 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2589 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1122 : ¬(Finite (sp5)) :=
  propLogic37 _ _ fact619 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1123 : ¬(Countable (sp5)) :=
  propLogic37 _ _ fact621 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1124 : FirstCountableTopology (sp5) :=
  propLogic38 _ _ fact623 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1125 : SecondCountableTopology (sp5) :=
  propLogic38 _ _ fact625 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1126 : BaireSpace (sp5) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1127 : T0Space (sp5) :=
  propLogic38 _ _ fact628 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic32 _ _ fact695 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1129 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1128 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1130 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic32 _ _ fact712 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1132 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2616 : Nonempty (sp29) := condition697
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp29)))
private theorem fact1134 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic34 _ _ fact1133 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1135 : ¬(T2Space (sp0)) :=
  propLogic20 _ _ _ fact1132 fact1134 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1136 : TopologyByExample.DSpace (sp0) :=
  propLogic31 _ _ fact701 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic32 _ _ fact702 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic32 _ _ fact703 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic34 _ _ fact704 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact705 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic32 _ _ fact706 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic32 _ _ fact707 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1143 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic32 _ _ fact708 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1144 : CompactSpace (sp0) :=
  propLogic31 _ _ fact709 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1145 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic32 _ _ fact710 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1146 : ¬(PrespectralSpace (sp0)) :=
  propLogic32 _ _ fact711 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic32 _ _ fact713 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1148 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact1132 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1149 : ¬(IndiscreteTopology (sp0)) :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1150 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic16 _ _ _ fact1148 fact1149 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1151 : ¬(Finite (sp0)) :=
  propLogic32 _ _ fact715 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1152 : ¬(Countable (sp0)) :=
  propLogic32 _ _ fact716 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1153 : FirstCountableTopology (sp0) :=
  propLogic31 _ _ fact717 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1154 : SecondCountableTopology (sp0) :=
  propLogic31 _ _ fact718 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1155 : BaireSpace (sp0) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1156 : T0Space (sp0) :=
  propLogic31 _ _ fact720 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1157 : TopologyByExample.TDSpace (sp8) :=
  propLogic38 _ _ fact722 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1158 : Nonempty (CofiniteTopology ℕ) := by
  have h2667 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2667
  have h2666 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2667
    exact (inferInstance))
  exact h2666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1159 : Nonempty (sp32) := by
  have h2668 : Nonempty (CofiniteTopology ℕ) := condition1158
  let : Nonempty (CofiniteTopology ℕ) := h2668
  have h2665 : Nonempty (sp32) := inferInstance
  exact h2665
private theorem fact1160 : ¬(T1Space (sp8)) :=
  have _h2669 : Nonempty (sp32) := condition1159
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1161 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2672 : Nonempty (sp32) := condition1159
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1162 : ¬(T2Space (sp8)) :=
  have _h2675 : Nonempty (sp32) := condition1159
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1163 : TopologyByExample.DSpace (sp8) :=
  propLogic38 _ _ fact728 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1164 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic37 _ _ fact729 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1165 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic37 _ _ fact730 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1166 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic75 _ _ fact731 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1167 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact732 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1168 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ fact733 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1169 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic37 _ _ fact734 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1170 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic37 _ _ fact736 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1171 : CompactSpace (sp8) :=
  propLogic38 _ _ fact738 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1172 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic37 _ _ fact740 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1173 : ¬(PrespectralSpace (sp8)) :=
  propLogic37 _ _ fact742 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1174 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic37 _ _ fact744 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1175 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic37 _ _ fact746 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1176 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2704 : Nonempty (sp32) := condition1159
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1177 : ¬(Finite (sp8)) :=
  propLogic37 _ _ fact748 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1178 : ¬(Countable (sp8)) :=
  propLogic37 _ _ fact750 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1179 : FirstCountableTopology (sp8) :=
  propLogic38 _ _ fact752 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1180 : SecondCountableTopology (sp8) :=
  propLogic38 _ _ fact754 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1181 : BaireSpace (sp8) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1182 : T0Space (sp8) :=
  propLogic38 _ _ fact757 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1183 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact664 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1184 : ¬(T1Space (sp14)) :=
  have _h2721 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2724 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1186 : ¬(T2Space (sp14)) :=
  have _h2727 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1187 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact649 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1188 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact669 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1189 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact662 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1190 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic75 _ _ Shared01.fact633 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic97 _ _ _ Shared01.fact657 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1192 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact634 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1193 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact637 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1194 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic38 _ _ Shared01.fact646 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1195 : ¬(CompactSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact640 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1196 : LocallyCompactSpace (sp14) :=
  propLogic38 _ _ Shared01.fact655 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1197 : ¬(PrespectralSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact642 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1198 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact638 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1199 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic37 _ _ Shared01.fact656 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1200 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2756 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1201 : ¬(Finite (sp14)) :=
  propLogic37 _ _ Shared01.fact650 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1202 : ¬(Countable (sp14)) :=
  propLogic37 _ _ Shared01.fact647 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1203 : FirstCountableTopology (sp14) :=
  propLogic38 _ _ Shared01.fact653 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1204 : SecondCountableTopology (sp14) :=
  propLogic38 _ _ Shared01.fact658 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1205 : BaireSpace (sp14) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1206 : T0Space (sp14) :=
  propLogic38 _ _ Shared01.fact665 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1207 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic32 _ _ fact818 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1208 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic32 _ _ fact824 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1209 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1208 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1210 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic32 _ _ fact835 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1210 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1212 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h2785 : Nonempty (sp38) := condition820
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1214 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic34 _ _ fact1213 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1215 : ¬(T2Space (sp1)) :=
  propLogic20 _ _ _ fact1212 fact1214 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1216 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic32 _ _ fact825 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1217 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic32 _ _ fact826 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1218 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic34 _ _ fact827 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact828 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1220 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic32 _ _ fact829 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1221 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic32 _ _ fact830 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1222 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic31 _ _ fact831 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1223 : CompactSpace (sp1) :=
  propLogic31 _ _ fact832 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1224 : LocallyCompactSpace (sp1) :=
  propLogic31 _ _ fact833 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1225 : ¬(PrespectralSpace (sp1)) :=
  propLogic32 _ _ fact834 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1226 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic32 _ _ fact836 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic20 _ _ _ fact1224 fact1225 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1228 : ¬(Finite (sp1)) :=
  propLogic32 _ _ fact838 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1229 : ¬(Countable (sp1)) :=
  propLogic32 _ _ fact839 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1230 : FirstCountableTopology (sp1) :=
  propLogic31 _ _ fact840 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1231 : SecondCountableTopology (sp1) :=
  propLogic31 _ _ fact841 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1232 : BaireSpace (sp1) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1233 : T0Space (sp1) :=
  propLogic31 _ _ fact843 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1234 : TopologyByExample.TDSpace (sp30) :=
  propLogic38 _ _ Shared02.fact737 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1235 : Nonempty (sp53) := by
  have h2829 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2829
  have h2830 : Nonempty TopologyByExample.NatUpperSpace := condition580
  let : Nonempty TopologyByExample.NatUpperSpace := h2830
  have h2828 : Nonempty (sp53) := inferInstance
  exact h2828
private theorem fact1236 : ¬(T1Space (sp30)) :=
  have _h2831 : Nonempty (sp53) := condition1235
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2834 : Nonempty (sp53) := condition1235
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1238 : ¬(T2Space (sp30)) :=
  have _h2837 : Nonempty (sp53) := condition1235
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1239 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact728 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1240 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact742 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1241 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact736 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic75 _ _ Shared02.fact708 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1243 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic97 _ _ _ Shared02.fact735 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact709 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1245 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact714 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1246 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic38 _ _ Shared02.fact722 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1247 : CompactSpace (sp30) :=
  propLogic38 _ _ Shared02.fact718 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1248 : LocallyCompactSpace (sp30) :=
  propLogic38 _ _ Shared02.fact733 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1249 : ¬(PrespectralSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact719 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1250 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic37 _ _ Shared02.fact716 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic37 _ _ fact581 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2866 : Nonempty (sp53) := condition1235
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1253 : ¬(Finite (sp30)) :=
  propLogic37 _ _ fact585 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1254 : ¬(Countable (sp30)) :=
  propLogic37 _ _ Shared02.fact727 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1255 : FirstCountableTopology (sp30) :=
  propLogic38 _ _ Shared02.fact731 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1256 : SecondCountableTopology (sp30) :=
  propLogic38 _ _ fact589 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1257 : BaireSpace (sp30) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1258 : T0Space (sp30) :=
  propLogic38 _ _ Shared02.fact739 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1259 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic37 _ _ fact844 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1260 : Nonempty (sp33) := by
  have h2884 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2884
  have h2883 : Nonempty (sp33) := inferInstance
  exact h2883
private theorem fact1261 : ¬(T1Space (sp9)) :=
  have _h2885 : Nonempty (sp33) := condition1260
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2888 : Nonempty (sp33) := condition1260
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1263 : ¬(T2Space (sp9)) :=
  have _h2891 : Nonempty (sp33) := condition1260
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1264 : TopologyByExample.DSpace (sp9) :=
  propLogic38 _ _ fact848 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1265 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic37 _ _ fact849 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1266 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic37 _ _ fact850 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic75 _ _ fact851 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic97 _ _ _ fact852 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic37 _ _ fact853 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic37 _ _ fact854 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1271 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic38 _ _ fact855 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1272 : CompactSpace (sp9) :=
  propLogic38 _ _ fact856 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1273 : LocallyCompactSpace (sp9) :=
  propLogic38 _ _ fact857 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1274 : ¬(PrespectralSpace (sp9)) :=
  propLogic37 _ _ fact858 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1275 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic37 _ _ fact859 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic37 _ _ fact860 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2920 : Nonempty (sp33) := condition1260
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1278 : ¬(Finite (sp9)) :=
  propLogic37 _ _ fact862 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1279 : ¬(Countable (sp9)) :=
  propLogic37 _ _ fact863 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1280 : FirstCountableTopology (sp9) :=
  propLogic38 _ _ fact864 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1281 : SecondCountableTopology (sp9) :=
  propLogic38 _ _ fact865 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1282 : BaireSpace (sp9) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1283 : T0Space (sp9) :=
  propLogic38 _ _ fact867 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1284 : TopologyByExample.TDSpace (sp57) :=
  propLogic31 _ _ Shared02.fact712 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1285 : ¬(T1Space (sp57)) :=
  have _h2937 : Nonempty TopologyByExample.Telophase := condition7
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1286 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2940 : Nonempty TopologyByExample.Telophase := condition7
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1287 : ¬(T2Space (sp57)) :=
  have _h2943 : Nonempty TopologyByExample.Telophase := condition7
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1288 : TopologyByExample.DSpace (sp57) :=
  propLogic31 _ _ Shared03.fact748 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1289 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic31 _ _ Shared01.fact1031 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1290 : TopologyByExample.SoberSpace (sp57) :=
  propLogic31 _ _ Shared03.fact753 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1291 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic32 _ _ Shared02.fact706 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1292 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic32 _ _ Shared02.fact734 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1293 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic32 _ _ Shared02.fact705 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1294 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic32 _ _ Shared02.fact713 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1295 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic31 _ _ Shared02.fact721 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1296 : CompactSpace (sp57) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1297 : LocallyCompactSpace (sp57) :=
  propLogic31 _ _ Shared02.fact720 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1298 : ¬(PrespectralSpace (sp57)) :=
  propLogic32 _ _ Shared02.fact704 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1299 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic32 _ _ Shared03.fact743 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic32 _ _ Shared01.fact1029 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2972 : Nonempty TopologyByExample.Telophase := condition7
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1302 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic40 _ _ _ Shared02.fact723 Shared02.fact725 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1303 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic15 _ _ _ Shared03.fact756 fact1302 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1304 : ¬(Finite (sp57)) :=
  propLogic32 _ _ fact1303 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1305 : ¬(Countable (sp57)) :=
  propLogic32 _ _ Shared02.fact726 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1306 : FirstCountableTopology (sp57) :=
  propLogic31 _ _ Shared02.fact730 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1307 : SecondCountableTopology (sp57) :=
  propLogic31 _ _ Shared02.fact729 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1308 : BaireSpace (sp57) :=
  propLogic31 _ _ Shared03.fact740 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1309 : T0Space (sp57) :=
  propLogic31 _ _ Shared03.fact756 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1310 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic134 _ _ Shared02.fact633 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
private theorem fact1311 : T0Space (sp65) :=
  propLogic27 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
private theorem fact1312 : SecondCountableTopology (sp65) :=
  propLogic1 _ _ Shared01.fact769 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
private theorem fact1313 : ¬(Countable (sp65)) := TopologyByExample.SmythPowerdomain.not_countable
private theorem fact1314 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic68 _ _ _ _ fact1311 fact1312 fact1313 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (sp65)))
private theorem fact1315 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic20 _ _ _ fact1310 fact1314 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact1316 : ¬(T1Space (sp65)) :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact1317 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp65)) :=
  propLogic3 _ _ fact1316 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp65)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic0 _ _ fact1317 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp65)))
private theorem fact1319 : ¬(T2Space (sp65)) :=
  propLogic3 _ _ fact1316 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp65)))
private theorem fact1320 : TopologyByExample.SoberSpace (sp65) :=
  propLogic102 _ _ _ Shared02.fact634 Shared01.fact761 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
private theorem fact1321 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic2 _ _ fact1320 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp65)))
private theorem fact1322 : TopologyByExample.DSpace (sp65) :=
  propLogic46 _ _ _ fact1311 fact1321 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (sp65)))
private theorem fact1323 : ¬(TopologyByExample.CoreCompactSpace (sp65)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
private theorem fact1324 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic3 _ _ fact1323 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp65)))
private theorem fact1325 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic0 _ _ fact1324 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp65)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact1325 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact1327 : ¬(CompactSpace (sp65)) := TopologyByExample.SmythPowerdomain.not_compactSpace
private theorem fact1328 : ¬(PrespectralSpace (sp65)) :=
  propLogic0 _ _ fact1324 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic87 _ _ Shared02.fact634 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic3 _ _ fact1327 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp65)))
private theorem fact1331 : ¬(TotallySeparatedSpace (sp65)) :=
  propLogic3 _ _ fact1319 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp65)))
private theorem fact1332 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic5 _ _ _ fact1311 fact1331 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp65)))
private theorem fact1333 : ¬(Finite (sp65)) :=
  propLogic3 _ _ fact1327 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (sp65)))
private theorem fact1334 : FirstCountableTopology (sp65) :=
  propLogic1 _ _ fact1312 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp65)))
private theorem fact1335 : ¬(BaireSpace (sp65)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic32 _ _ fact1315 («conditional_rule.closed-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1337 : Nonempty (sp65) := by
  have h3037 : Nonempty (sp65) := inferInstance
  exact h3037
private theorem fact1338 : ¬(T1Space (sp44)) :=
  have _h3038 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h3041 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1340 : ¬(T2Space (sp44)) :=
  have _h3044 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1341 : TopologyByExample.DSpace (sp44) :=
  propLogic31 _ _ fact1322 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1342 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic31 _ _ fact1321 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1343 : TopologyByExample.SoberSpace (sp44) :=
  propLogic31 _ _ fact1320 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic34 _ _ fact1314 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1345 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic80 _ _ _ fact1310 fact1322 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic32 _ _ fact1326 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic32 _ _ fact1325 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1348 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic32 _ _ fact1323 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1349 : ¬(CompactSpace (sp44)) :=
  propLogic32 _ _ fact1327 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1350 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic32 _ _ fact1324 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1351 : ¬(PrespectralSpace (sp44)) :=
  propLogic32 _ _ fact1328 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1352 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic31 _ _ fact1329 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic32 _ _ fact1330 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h3073 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1355 : ¬(Finite (sp44)) :=
  propLogic32 _ _ fact1333 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1356 : ¬(Countable (sp44)) :=
  propLogic32 _ _ fact1313 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1357 : FirstCountableTopology (sp44) :=
  propLogic31 _ _ fact1334 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1358 : SecondCountableTopology (sp44) :=
  propLogic31 _ _ fact1312 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1359 : BaireSpace (sp44) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1360 : T0Space (sp44) :=
  propLogic31 _ _ fact1311 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic32 _ _ fact1315 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact1362 : ¬(T1Space (sp47)) :=
  have _h3090 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3093 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1364 : ¬(T2Space (sp47)) :=
  have _h3096 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1365 : TopologyByExample.DSpace (sp47) :=
  propLogic31 _ _ fact1322 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1366 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic31 _ _ fact1321 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1367 : TopologyByExample.SoberSpace (sp47) :=
  propLogic31 _ _ fact1320 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic32 _ _ fact1314 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1369 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic31 _ _ fact1310 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic32 _ _ fact1326 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic32 _ _ fact1325 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1372 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic32 _ _ fact1323 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1373 : CompactSpace (sp47) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1374 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic32 _ _ fact1324 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1375 : ¬(PrespectralSpace (sp47)) :=
  propLogic32 _ _ fact1328 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1376 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic31 _ _ fact1329 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic32 _ _ fact1330 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3125 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1379 : ¬(Finite (sp47)) :=
  propLogic32 _ _ fact1333 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1380 : ¬(Countable (sp47)) :=
  propLogic32 _ _ fact1313 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1381 : FirstCountableTopology (sp47) :=
  propLogic31 _ _ fact1334 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1382 : SecondCountableTopology (sp47) :=
  propLogic31 _ _ fact1312 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1383 : ¬(BaireSpace (sp47)) :=
  propLogic32 _ _ fact1335 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1384 : T0Space (sp47) :=
  propLogic31 _ _ fact1311 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1385 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic32 _ _ fact1361 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1386 : ¬(T1Space (sp23)) :=
  propLogic3 _ _ fact1385 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp23)))
private theorem fact1387 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp23)) :=
  propLogic3 _ _ fact1386 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp23)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic0 _ _ fact1387 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp23)))
private theorem fact1389 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1390 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have _h3152 : Nonempty (sp65) := condition1337
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1391 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic34 _ _ fact1390 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1392 : ¬(T2Space (sp23)) :=
  propLogic20 _ _ _ fact1389 fact1391 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1393 : TopologyByExample.DSpace (sp23) :=
  propLogic31 _ _ fact1365 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1394 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic31 _ _ fact1366 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1395 : TopologyByExample.SoberSpace (sp23) :=
  propLogic31 _ _ fact1367 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1396 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic34 _ _ fact1368 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1397 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic80 _ _ _ fact1369 fact1365 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1398 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic32 _ _ fact1370 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1399 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic32 _ _ fact1371 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1400 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic32 _ _ fact1372 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1401 : CompactSpace (sp23) :=
  propLogic31 _ _ fact1373 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1402 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic32 _ _ fact1374 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1403 : ¬(PrespectralSpace (sp23)) :=
  propLogic32 _ _ fact1375 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1404 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic31 _ _ fact1376 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1405 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic32 _ _ fact1377 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1406 : PreconnectedSpace (sp23) :=
  propLogic1 _ _ fact1389 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1407 : ¬(IndiscreteTopology (sp23)) :=
  propLogic0 _ _ fact1405 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic16 _ _ _ fact1406 fact1407 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1409 : ¬(Finite (sp23)) :=
  propLogic32 _ _ fact1379 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1410 : ¬(Countable (sp23)) :=
  propLogic32 _ _ fact1380 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1411 : FirstCountableTopology (sp23) :=
  propLogic31 _ _ fact1381 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1412 : SecondCountableTopology (sp23) :=
  propLogic31 _ _ fact1382 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1413 : BaireSpace (sp23) :=
  propLogic27 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1414 : T0Space (sp23) :=
  propLogic31 _ _ fact1384 («conditional_rule.closed-extension-t0» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1415 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3204 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3205 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3204
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3205
  have h3203 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3204
    let h_nonempty := h3205
    exact (inferInstance))
  exact h3203
private theorem fact1416 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3202 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3206 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic41 _ _ _ Shared01.fact103 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1417 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3209 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3209
  have h3210 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3210
  have h3208 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3208
private theorem fact1418 : ¬(TopologyByExample.TDSpace (sp4)) :=
  have _h3211 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1416 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1419 : ¬(T1Space (sp4)) :=
  have _h3215 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared02.fact554 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h3219 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic53 _ _ _ Shared00.fact247 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1421 : ¬(T2Space (sp4)) :=
  have _h3223 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared00.fact254 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1422 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3228 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3229 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic41 _ _ _ Shared01.fact85 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1423 : ¬(TopologyByExample.DSpace (sp4)) :=
  have _h3231 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1422 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1424 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3236 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3237 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic62 _ _ _ _ _ Shared02.fact368 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1425 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  have _h3239 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic51 _ _ _ _ _ fact1424 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3245 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic43 _ _ _ Shared02.fact372 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1427 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  have _h3247 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1426 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3252 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3253 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic43 _ _ _ Shared00.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1429 : ¬(AlexandrovDiscrete (sp4)) :=
  have _h3255 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1428 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1430 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3260 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3261 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic62 _ _ _ _ _ Shared00.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1431 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  have _h3263 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic51 _ _ _ _ _ fact1430 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1432 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3268 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3269 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic43 _ _ _ Shared00.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1433 : ¬(TopologyByExample.BSpace (sp4)) :=
  have _h3271 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3272 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1432 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1434 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3276 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3277 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic43 _ _ _ Shared00.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp4)) :=
  have _h3279 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3280 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1434 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1436 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ Shared02.fact357 Shared01.fact81 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1437 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic46 _ _ _ fact1436 Shared02.fact449 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1438 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ Shared02.fact382 Shared01.fact76 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1439 : CompactSpace (sp4) :=
  propLogic46 _ _ _ fact1438 Shared02.fact445 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1440 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ Shared02.fact356 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1441 : LocallyCompactSpace (sp4) :=
  propLogic46 _ _ _ fact1440 Shared02.fact434 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1442 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3296 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3297 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic41 _ _ _ Shared01.fact70 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1443 : ¬(PrespectralSpace (sp4)) :=
  have _h3299 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1442 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1444 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  have _h3303 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3304 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic52 _ _ _ _ _ Shared02.fact443 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  have _h3307 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3308 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared02.fact458 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h3311 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3312 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared00.fact257 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : ¬(Finite (sp4)) :=
  have _h3315 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared00.fact245 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1448 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ Shared02.fact383 Shared01.fact83 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1449 : Countable (sp4) :=
  propLogic46 _ _ _ fact1448 Shared02.fact531 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1450 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3324 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic34 _ _ Shared02.fact366 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1451 : ¬(FirstCountableTopology (sp4)) :=
  have _h3326 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic34 _ _ fact1450 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3330 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic34 _ _ Shared01.fact518 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1453 : ¬(SecondCountableTopology (sp4)) :=
  have _h3332 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic34 _ _ fact1452 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3336 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3337 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic78 _ _ _ _ _ _ _ Shared02.fact347 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1455 : ¬(BaireSpace (sp4)) :=
  have _h3339 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1417
  have _h3340 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic45 _ _ _ _ _ _ _ fact1454 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ Shared02.fact377 Shared01.fact87 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1457 : T0Space (sp4) :=
  propLogic46 _ _ _ fact1456 Shared02.fact463 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3348 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3349 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1459 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3352 : Nonempty (CofiniteTopology ℕ) := condition1158
  let : Nonempty (CofiniteTopology ℕ) := h3352
  have h3353 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3353
  have h3351 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3351
private theorem fact1460 : ¬(TopologyByExample.TDSpace (sp20)) :=
  have _h3354 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3355 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1458 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : ¬(T1Space (sp20)) :=
  have _h3358 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3359 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared02.fact554 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3362 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3363 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic53 _ _ _ Shared00.fact247 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1463 : ¬(T2Space (sp20)) :=
  have _h3366 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3367 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared00.fact254 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3371 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3372 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic47 _ _ _ Shared01.fact85 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1465 : ¬(TopologyByExample.DSpace (sp20)) :=
  have _h3374 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3375 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1464 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3379 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3380 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic51 _ _ _ _ _ Shared03.fact277 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1467 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  have _h3382 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3383 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic51 _ _ _ _ _ fact1466 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1468 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3387 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3388 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic44 _ _ _ Shared03.fact278 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1469 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  have _h3390 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3391 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1468 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1470 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3395 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3396 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic44 _ _ _ Shared03.fact273 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1471 : ¬(AlexandrovDiscrete (sp20)) :=
  have _h3398 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3399 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1470 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1472 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3403 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3404 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic51 _ _ _ _ _ Shared03.fact309 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1473 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  have _h3406 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3407 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic51 _ _ _ _ _ fact1472 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1474 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3411 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3412 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic44 _ _ _ Shared03.fact280 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp20)) :=
  have _h3414 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3415 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1474 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1476 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3419 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3420 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic44 _ _ _ Shared03.fact279 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1477 : ¬(TopologyByExample.CSpace (sp20)) :=
  have _h3422 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3423 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1476 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1478 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact295 Shared01.fact81 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1479 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic46 _ _ _ fact1478 Shared02.fact449 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1480 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact521 Shared01.fact76 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1481 : CompactSpace (sp20) :=
  propLogic46 _ _ _ fact1480 Shared02.fact445 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1482 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact294 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1483 : LocallyCompactSpace (sp20) :=
  propLogic46 _ _ _ fact1482 Shared02.fact434 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1484 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3439 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3440 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic47 _ _ _ Shared01.fact70 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1485 : ¬(PrespectralSpace (sp20)) :=
  have _h3442 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3443 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic44 _ _ _ fact1484 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1486 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  have _h3446 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3447 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic52 _ _ _ _ _ Shared02.fact443 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  have _h3450 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3451 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared02.fact458 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3454 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3455 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared00.fact257 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1489 : ¬(Finite (sp20)) :=
  have _h3458 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3459 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic47 _ _ _ Shared00.fact245 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1490 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact282 Shared01.fact83 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1491 : Countable (sp20) :=
  propLogic46 _ _ _ fact1490 Shared02.fact531 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1492 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact304 Shared01.fact92 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1493 : FirstCountableTopology (sp20) :=
  propLogic46 _ _ _ fact1492 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1494 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact303 Shared01.fact91 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1495 : SecondCountableTopology (sp20) :=
  propLogic46 _ _ _ fact1494 Shared02.fact548 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1496 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3475 : Nonempty (CofiniteTopology ℕ) := condition1158
  have _h3476 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1415
  propLogic45 _ _ _ _ _ _ _ Shared03.fact286 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1497 : ¬(BaireSpace (sp20)) :=
  have _h3478 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1459
  have _h3479 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition366
  propLogic45 _ _ _ _ _ _ _ fact1496 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1498 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic46 _ _ _ Shared03.fact314 Shared01.fact87 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1499 : T0Space (sp20) :=
  propLogic46 _ _ _ fact1498 Shared02.fact463 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1500 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1501 : ¬(T1Space (sp19)) :=
  propLogic44 _ _ _ Shared01.fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact95 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1503 : ¬(T2Space (sp19)) :=
  propLogic44 _ _ _ Shared01.fact107 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1504 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact108 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic44 _ _ _ Shared01.fact73 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1508 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic47 _ _ _ Shared03.fact802 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1509 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact74 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1510 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic47 _ _ _ Shared03.fact771 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1511 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic79 _ _ _ Shared01.fact82 Shared03.fact785 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1512 : CompactSpace (sp19) :=
  propLogic79 _ _ _ Shared01.fact77 Shared02.fact801 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1513 : LocallyCompactSpace (sp19) :=
  propLogic79 _ _ _ Shared01.fact96 Shared03.fact784 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1514 : ¬(PrespectralSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1515 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic47 _ _ _ Shared03.fact777 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact98 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1518 : ¬(Finite (sp19)) :=
  propLogic44 _ _ _ Shared01.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1519 : Countable (sp19) :=
  propLogic79 _ _ _ Shared01.fact84 Shared03.fact790 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1520 : FirstCountableTopology (sp19) :=
  propLogic79 _ _ _ Shared01.fact93 Shared03.fact796 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1521 : SecondCountableTopology (sp19) :=
  propLogic79 _ _ _ Shared01.fact99 Shared03.fact788 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1522 : BaireSpace (sp19) :=
  propLogic79 _ _ _ Shared01.fact75 Shared02.fact758 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1523 : T0Space (sp19) :=
  propLogic79 _ _ _ Shared01.fact105 Shared03.fact813 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1524 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic41 _ _ _ Shared01.fact103 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1525 : ¬(T1Space (sp36)) :=
  propLogic41 _ _ _ Shared00.fact816 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic43 _ _ _ Shared02.fact369 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1527 : ¬(T2Space (sp36)) :=
  propLogic43 _ _ _ Shared02.fact385 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1528 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic41 _ _ _ Shared01.fact85 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic43 _ _ _ Shared02.fact368 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic43 _ _ _ Shared02.fact372 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic43 _ _ _ Shared00.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic43 _ _ _ Shared00.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic43 _ _ _ Shared00.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic43 _ _ _ Shared00.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1535 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic42 _ _ _ Shared02.fact357 Shared01.fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1536 : CompactSpace (sp36) :=
  propLogic42 _ _ _ Shared02.fact382 Shared01.fact76 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1537 : LocallyCompactSpace (sp36) :=
  propLogic42 _ _ _ Shared02.fact356 Shared01.fact80 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1538 : ¬(PrespectralSpace (sp36)) :=
  propLogic41 _ _ _ Shared01.fact70 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic42 _ _ _ Shared00.fact6 Shared00.fact797 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic41 _ _ _ Shared01.fact97 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic43 _ _ _ Shared02.fact389 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1542 : ¬(Finite (sp36)) :=
  propLogic43 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1543 : Countable (sp36) :=
  propLogic42 _ _ _ Shared02.fact383 Shared01.fact83 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1544 : ¬(FirstCountableTopology (sp36)) :=
  propLogic43 _ _ _ Shared02.fact366 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1545 : ¬(SecondCountableTopology (sp36)) :=
  propLogic43 _ _ _ Shared01.fact518 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1546 : ¬(BaireSpace (sp36)) :=
  propLogic43 _ _ _ Shared02.fact347 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1547 : T0Space (sp36) :=
  propLogic42 _ _ _ Shared02.fact377 Shared01.fact87 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1548 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1549 : ¬(T1Space (sp58)) :=
  propLogic47 _ _ _ Shared00.fact816 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1551 : ¬(T2Space (sp58)) :=
  propLogic44 _ _ _ Shared02.fact556 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1552 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic47 _ _ _ Shared01.fact85 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact277 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1554 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact278 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic44 _ _ _ Shared03.fact273 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1556 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact309 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1557 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact280 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact279 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1559 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic79 _ _ _ Shared03.fact295 Shared01.fact81 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1560 : CompactSpace (sp58) :=
  propLogic79 _ _ _ Shared03.fact521 Shared01.fact76 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1561 : LocallyCompactSpace (sp58) :=
  propLogic79 _ _ _ Shared03.fact294 Shared01.fact80 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1562 : ¬(PrespectralSpace (sp58)) :=
  propLogic47 _ _ _ Shared01.fact70 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic79 _ _ _ Shared03.fact290 Shared00.fact797 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic47 _ _ _ Shared01.fact97 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact560 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1566 : ¬(Finite (sp58)) :=
  propLogic44 _ _ _ Shared03.fact301 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1567 : Countable (sp58) :=
  propLogic79 _ _ _ Shared03.fact282 Shared01.fact83 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1568 : FirstCountableTopology (sp58) :=
  propLogic79 _ _ _ Shared03.fact304 Shared01.fact92 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1569 : SecondCountableTopology (sp58) :=
  propLogic79 _ _ _ Shared03.fact303 Shared01.fact91 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1570 : ¬(BaireSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact286 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1571 : T0Space (sp58) :=
  propLogic79 _ _ _ Shared03.fact314 Shared01.fact87 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1572 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact103 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1573 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic44 _ _ _ fact1572 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1574 : ¬(T1Space (sp10)) :=
  propLogic47 _ _ _ Shared02.fact249 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1575 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic47 _ _ _ Shared02.fact242 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1576 : ¬(T2Space (sp10)) :=
  propLogic47 _ _ _ Shared02.fact250 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1577 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic47 _ _ _ Shared03.fact554 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1578 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic47 _ _ _ Shared03.fact807 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1579 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic47 _ _ _ Shared03.fact808 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1580 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact72 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1581 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic44 _ _ _ fact1580 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1582 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic43 _ _ _ Shared01.fact134 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic44 _ _ _ fact1582 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1584 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact71 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1585 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic44 _ _ _ fact1584 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1586 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact113 Shared01.fact79 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1587 : TopologyByExample.CSpace (sp10) :=
  propLogic79 _ _ _ fact1586 Shared03.fact868 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1588 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact124 Shared01.fact81 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1589 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic79 _ _ _ fact1588 Shared03.fact550 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1590 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact115 Shared01.fact76 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1591 : CompactSpace (sp10) :=
  propLogic79 _ _ _ fact1590 Shared03.fact544 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1592 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact123 Shared01.fact80 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1593 : LocallyCompactSpace (sp10) :=
  propLogic79 _ _ _ fact1592 Shared03.fact549 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1594 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact70 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1595 : ¬(PrespectralSpace (sp10)) :=
  propLogic44 _ _ _ fact1594 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1596 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact114 Shared00.fact797 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1597 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic79 _ _ _ fact1596 Shared03.fact871 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1598 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic43 _ _ _ Shared01.fact119 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1599 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic44 _ _ _ fact1598 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ Shared02.fact252 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1601 : ¬(Finite (sp10)) :=
  propLogic47 _ _ _ Shared02.fact240 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1602 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact127 Shared01.fact83 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1603 : Countable (sp10) :=
  propLogic79 _ _ _ fact1602 Shared03.fact552 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1604 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact131 Shared01.fact92 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1605 : FirstCountableTopology (sp10) :=
  propLogic79 _ _ _ fact1604 Shared03.fact556 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1606 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact126 Shared01.fact91 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1607 : SecondCountableTopology (sp10) :=
  propLogic79 _ _ _ fact1606 Shared03.fact560 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1608 : ¬(BaireSpace (sp10)) :=
  propLogic47 _ _ _ Shared03.fact866 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1609 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared01.fact125 Shared01.fact87 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1610 : T0Space (sp10) :=
  propLogic79 _ _ _ fact1609 Shared03.fact563 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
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
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact183, realises44⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact207, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact231, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact255, realises68⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact260, fact264, fact267, fact269, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact260) (dec_false fact264) (dec_false fact267) (dec_false fact269) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact292, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact717, Shared00.fact720, Shared00.fact708, Shared00.fact722, Shared00.fact703, Shared00.fact723, Shared00.fact716, Shared00.fact685, Shared00.fact711, Shared00.fact686, Shared00.fact689, Shared00.fact700, Shared00.fact694, Shared00.fact709, Shared00.fact696, Shared00.fact692, Shared00.fact691, Shared00.fact726, Shared00.fact705, Shared00.fact701, Shared00.fact706, Shared00.fact712, Shared00.fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared00.fact717) (dec_false Shared00.fact720) (dec_false Shared00.fact708) (dec_false Shared00.fact722) (dec_false Shared00.fact703) (dec_false Shared00.fact723) (dec_false Shared00.fact716) (dec_false Shared00.fact685) (dec_false Shared00.fact711) (dec_false Shared00.fact686) (dec_false Shared00.fact689) (dec_true Shared00.fact700) (dec_true Shared00.fact694) (dec_true Shared00.fact709) (dec_true Shared00.fact696) (dec_true Shared00.fact692) (dec_true Shared00.fact691) (dec_false Shared00.fact726) (dec_false Shared00.fact705) (dec_false Shared00.fact701) (dec_false Shared00.fact706) (dec_false Shared00.fact712) (dec_false Shared00.fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact718, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact575, Shared00.fact578, Shared00.fact569, Shared00.fact580, Shared00.fact565, Shared00.fact581, Shared00.fact574, Shared00.fact545, Shared00.fact571, Shared00.fact546, Shared00.fact552, Shared00.fact561, Shared00.fact556, Shared00.fact570, Shared00.fact558, Shared00.fact554, Shared00.fact553, Shared00.fact584, Shared00.fact566, Shared00.fact563, Shared00.fact567, Shared00.fact573, Shared00.fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared00.fact575) (dec_false Shared00.fact578) (dec_false Shared00.fact569) (dec_false Shared00.fact580) (dec_true Shared00.fact565) (dec_false Shared00.fact581) (dec_false Shared00.fact574) (dec_false Shared00.fact545) (dec_false Shared00.fact571) (dec_false Shared00.fact546) (dec_false Shared00.fact552) (dec_true Shared00.fact561) (dec_true Shared00.fact556) (dec_true Shared00.fact570) (dec_true Shared00.fact558) (dec_true Shared00.fact554) (dec_true Shared00.fact553) (dec_false Shared00.fact584) (dec_false Shared00.fact566) (dec_false Shared00.fact563) (dec_false Shared00.fact567) (dec_false Shared00.fact573) (dec_false Shared00.fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact576, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact293, fact294, fact295, fact296, fact301, fact309, fact310, fact311, fact315, fact317, fact319, fact326, fact331, fact333, fact339, fact341, fact343, fact344, fact345, fact347, fact350, fact356, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact301) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact315) (dec_false fact317) (dec_false fact319) (dec_false fact326) (dec_false fact331) (dec_false fact333) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_true fact350) (dec_false fact356) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact363, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact365, fact367, fact368, fact369, fact370, fact372, fact371, fact376, fact378, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact394, fact395, fact396, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact365) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_true fact372) (dec_true fact371) (dec_false fact376) (dec_false fact378) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact398, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact399, fact400, fact401, fact402, fact300, fact308, fact307, fact403, fact314, fact316, fact318, fact325, fact330, fact332, fact338, fact340, fact342, fact404, fact405, fact346, fact349, fact355, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_true fact300) (dec_true fact308) (dec_true fact307) (dec_false fact403) (dec_false fact314) (dec_false fact316) (dec_false fact318) (dec_false fact325) (dec_false fact330) (dec_false fact332) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact404) (dec_false fact405) (dec_false fact346) (dec_true fact349) (dec_false fact355) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact362, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact406, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact406) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact431, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact432, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact456, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact457, fact458, fact459, fact460, fact461, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact474, fact476, fact477, fact478, fact479, fact480, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_true fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact474) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact483, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact503, fact507, fact508, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact503) (dec_false fact507) (dec_false fact508) (dec_true fact511) (dec_false fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact514, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact364, fact298, fact334, fact305, fact299, fact462, fact306, fact375, fact377, fact380, fact379, fact324, fact329, fact323, fact337, fact473, fact475, fact336, fact506, fact393, fact348, fact354, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact364) (dec_true fact298) (dec_true fact334) (dec_true fact305) (dec_true fact299) (dec_true fact462) (dec_true fact306) (dec_false fact375) (dec_false fact377) (dec_false fact380) (dec_false fact379) (dec_false fact324) (dec_false fact329) (dec_false fact323) (dec_false fact337) (dec_true fact473) (dec_false fact475) (dec_false fact336) (dec_false fact506) (dec_false fact393) (dec_true fact348) (dec_false fact354) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact361, realises270⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact515, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact515) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_true fact521) (dec_true fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact539, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_true fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact563, realises277⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact582, fact584, fact586, fact587, fact588, fact590, fact591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_true fact590) (dec_false fact591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact592, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact593, fact594, fact595, fact596, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact607, fact609, fact611, fact613, fact615, fact617, fact618, fact619, fact621, fact623, fact625, fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact621) (dec_true fact623) (dec_true fact625) (dec_false fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact628, realises325⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact646, fact648, fact650, fact652, fact653, fact654, fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_true fact653) (dec_true fact654) (dec_false fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact656, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact657, fact658, fact659, fact660, fact597, fact662, fact661, fact663, fact664, fact665, fact666, fact606, fact608, fact610, fact612, fact614, fact616, fact667, fact668, fact620, fact622, fact624, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_true fact597) (dec_true fact662) (dec_true fact661) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact606) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact667) (dec_false fact668) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact627, realises330⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact670, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact670) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_true fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact694, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact695, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact695) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact720, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact722, fact724, fact725, fact726, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact736, fact738, fact740, fact742, fact744, fact746, fact747, fact748, fact750, fact752, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact722) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact736) (dec_true fact738) (dec_false fact740) (dec_false fact742) (dec_false fact744) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact750) (dec_true fact752) (dec_true fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact757, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact758, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact758) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact782, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact721, fact723, fact783, fact784, fact727, fact785, fact786, fact787, fact788, fact789, fact790, fact735, fact737, fact739, fact741, fact743, fact745, fact791, fact792, fact749, fact751, fact753, fact793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact721) (dec_false fact723) (dec_false fact783) (dec_false fact784) (dec_true fact727) (dec_true fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact735) (dec_true fact737) (dec_false fact739) (dec_false fact741) (dec_false fact743) (dec_false fact745) (dec_false fact791) (dec_false fact792) (dec_false fact749) (dec_true fact751) (dec_true fact753) (dec_false fact793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact756, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared01.fact664, Shared01.fact667, Shared01.fact654, Shared01.fact668, Shared01.fact649, Shared01.fact669, Shared01.fact662, Shared01.fact633, Shared01.fact657, Shared01.fact634, Shared01.fact637, Shared01.fact646, Shared01.fact640, Shared01.fact655, Shared01.fact642, Shared01.fact638, Shared01.fact656, Shared01.fact670, Shared01.fact650, Shared01.fact647, Shared01.fact653, Shared01.fact658, Shared01.fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared01.fact664) (dec_false Shared01.fact667) (dec_false Shared01.fact654) (dec_false Shared01.fact668) (dec_false Shared01.fact649) (dec_false Shared01.fact669) (dec_false Shared01.fact662) (dec_false Shared01.fact633) (dec_false Shared01.fact657) (dec_false Shared01.fact634) (dec_false Shared01.fact637) (dec_true Shared01.fact646) (dec_false Shared01.fact640) (dec_true Shared01.fact655) (dec_false Shared01.fact642) (dec_false Shared01.fact638) (dec_false Shared01.fact656) (dec_false Shared01.fact670) (dec_false Shared01.fact650) (dec_false Shared01.fact647) (dec_true Shared01.fact653) (dec_true Shared01.fact658) (dec_false Shared01.fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact665, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_true fact804) (dec_true fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact817, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact818, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact818) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_true fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_true fact841) (dec_false fact842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact843, realises347⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact737, Shared02.fact740, Shared02.fact732, Shared02.fact741, Shared02.fact728, Shared02.fact742, Shared02.fact736, Shared02.fact708, Shared02.fact735, Shared02.fact709, Shared02.fact714, Shared02.fact722, Shared02.fact718, Shared02.fact733, Shared02.fact719, Shared02.fact716, fact581, fact583, fact585, Shared02.fact727, Shared02.fact731, fact589, Shared02.fact710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared02.fact737) (dec_false Shared02.fact740) (dec_false Shared02.fact732) (dec_false Shared02.fact741) (dec_false Shared02.fact728) (dec_false Shared02.fact742) (dec_false Shared02.fact736) (dec_false Shared02.fact708) (dec_false Shared02.fact735) (dec_false Shared02.fact709) (dec_false Shared02.fact714) (dec_true Shared02.fact722) (dec_true Shared02.fact718) (dec_true Shared02.fact733) (dec_false Shared02.fact719) (dec_false Shared02.fact716) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false Shared02.fact727) (dec_true Shared02.fact731) (dec_true fact589) (dec_false Shared02.fact710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact739, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_true fact865) (dec_false fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact867, realises349⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact868, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact868) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_false fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact892, realises354⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact893, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact893) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact917, realises377⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact918, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact918) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact942, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_true fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact966, realises539⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_true fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact990, realises542⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact755, Shared03.fact759, Shared03.fact752, Shared03.fact761, Shared03.fact749, Shared03.fact762, Shared03.fact754, fact9, fact11, fact13, fact15, fact47, fact991, fact50, fact20, Shared03.fact744, fact23, fact25, fact27, Shared03.fact746, fact30, fact32, Shared03.fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared03.fact755) (dec_false Shared03.fact759) (dec_false Shared03.fact752) (dec_false Shared03.fact761) (dec_true Shared03.fact749) (dec_true Shared03.fact762) (dec_true Shared03.fact754) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact991) (dec_true fact50) (dec_false fact20) (dec_false Shared03.fact744) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared03.fact746) (dec_false fact30) (dec_false fact32) (dec_true Shared03.fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact757, realises544⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact992, fact993, fact995, fact996, fact997, fact999, fact998, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact992) (dec_true fact993) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact999) (dec_true fact998) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1016, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1040, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact734, Shared03.fact736, Shared03.fact730, Shared03.fact737, Shared03.fact727, Shared03.fact738, Shared03.fact732, fact1042, fact1043, fact1044, fact1045, Shared03.fact724, fact1046, Shared03.fact731, Shared03.fact722, Shared03.fact721, fact1047, Shared03.fact739, fact1048, fact1049, Shared03.fact729, fact1050, Shared03.fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared03.fact734) (dec_false Shared03.fact736) (dec_false Shared03.fact730) (dec_false Shared03.fact737) (dec_true Shared03.fact727) (dec_true Shared03.fact738) (dec_true Shared03.fact732) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true Shared03.fact724) (dec_true fact1046) (dec_true Shared03.fact731) (dec_true Shared03.fact722) (dec_false Shared03.fact721) (dec_false fact1047) (dec_false Shared03.fact739) (dec_false fact1048) (dec_false fact1049) (dec_false Shared03.fact729) (dec_false fact1050) (dec_true Shared03.fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact735, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact1051, fact1052, fact1053, fact1054, fact1055, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1069, fact1071, fact1072, fact1074, fact1075, fact1076, fact1077, fact1078⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_true fact1066) (dec_true fact1067) (dec_true fact1069) (dec_false fact1071) (dec_false fact1072) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1079, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_true fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094) (dec_true fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1103, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact531, Shared00.fact534, Shared00.fact525, Shared00.fact536, Shared00.fact519, Shared00.fact537, Shared00.fact529, Shared00.fact499, Shared00.fact527, Shared00.fact502, Shared00.fact509, Shared00.fact516, Shared00.fact513, Shared00.fact526, Shared00.fact514, Shared00.fact511, Shared00.fact510, Shared00.fact544, Shared00.fact522, Shared00.fact518, Shared00.fact523, Shared00.fact528, Shared00.fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared00.fact531) (dec_false Shared00.fact534) (dec_false Shared00.fact525) (dec_false Shared00.fact536) (dec_false Shared00.fact519) (dec_false Shared00.fact537) (dec_false Shared00.fact529) (dec_false Shared00.fact499) (dec_false Shared00.fact527) (dec_false Shared00.fact502) (dec_false Shared00.fact509) (dec_true Shared00.fact516) (dec_true Shared00.fact513) (dec_true Shared00.fact526) (dec_true Shared00.fact514) (dec_true Shared00.fact511) (dec_true Shared00.fact510) (dec_false Shared00.fact544) (dec_false Shared00.fact522) (dec_false Shared00.fact518) (dec_false Shared00.fact523) (dec_false Shared00.fact528) (dec_true Shared00.fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact533, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact733, Shared03.fact758, Shared03.fact751, Shared03.fact760, Shared03.fact726, Shared03.fact718, Shared03.fact717, Shared01.fact773, Shared01.fact790, Shared01.fact775, Shared01.fact774, Shared03.fact723, Shared02.fact586, Shared03.fact716, Shared03.fact715, Shared01.fact778, Shared03.fact714, Shared01.fact796, Shared03.fact750, Shared03.fact745, Shared03.fact728, Shared01.fact791, Shared01.fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact733) (dec_false Shared03.fact758) (dec_false Shared03.fact751) (dec_false Shared03.fact760) (dec_true Shared03.fact726) (dec_true Shared03.fact718) (dec_true Shared03.fact717) (dec_false Shared01.fact773) (dec_false Shared01.fact790) (dec_false Shared01.fact775) (dec_false Shared01.fact774) (dec_true Shared03.fact723) (dec_true Shared02.fact586) (dec_true Shared03.fact716) (dec_true Shared03.fact715) (dec_true Shared01.fact778) (dec_true Shared03.fact714) (dec_false Shared01.fact796) (dec_false Shared03.fact750) (dec_false Shared03.fact745) (dec_false Shared03.fact728) (dec_false Shared01.fact791) (dec_true Shared01.fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact725, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared02.fact1088, Shared02.fact1087, fact1056, Shared02.fact1086, Shared02.fact1106, fact1057, Shared02.fact1109, Shared02.fact1084, Shared02.fact1107, Shared02.fact1090, Shared02.fact1089, Shared02.fact1102, Shared02.fact1095, Shared02.fact1100, Shared02.fact1101, fact1068, fact1070, Shared02.fact1098, fact1073, Shared02.fact1105, Shared02.fact1083, Shared02.fact1108, Shared02.fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared02.fact1088) (dec_true Shared02.fact1087) (dec_true fact1056) (dec_true Shared02.fact1086) (dec_true Shared02.fact1106) (dec_true fact1057) (dec_true Shared02.fact1109) (dec_false Shared02.fact1084) (dec_false Shared02.fact1107) (dec_false Shared02.fact1090) (dec_false Shared02.fact1089) (dec_true Shared02.fact1102) (dec_false Shared02.fact1095) (dec_true Shared02.fact1100) (dec_true Shared02.fact1101) (dec_true fact1068) (dec_false fact1070) (dec_true Shared02.fact1098) (dec_false fact1073) (dec_false Shared02.fact1105) (dec_false Shared02.fact1083) (dec_false Shared02.fact1108) (dec_true Shared02.fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared02.fact1110, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1127, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1128, fact1129, fact1131, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1130, fact1147, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1128) (dec_false fact1129) (dec_false fact1131) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1130) (dec_false fact1147) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_true fact1154) (dec_true fact1155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1156, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1157, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1157) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_true fact1181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1182, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1206, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1207, fact1209, fact1211, fact1215, fact1208, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1210, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1207) (dec_false fact1209) (dec_false fact1211) (dec_false fact1215) (dec_false fact1208) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1210) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1233, realises915⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1234, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1234) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1258, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1259, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1259) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1283, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.fact703, Shared01.fact706, Shared01.fact696, Shared01.fact707, Shared01.fact692, Shared01.fact708, Shared01.fact702, Shared01.fact672, Shared01.fact699, Shared01.fact675, Shared01.fact682, Shared01.fact690, Shared01.fact686, Shared01.fact697, Shared01.fact687, Shared01.fact684, fact645, fact647, fact649, fact651, Shared01.fact695, Shared01.fact700, Shared01.fact677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared01.fact703) (dec_false Shared01.fact706) (dec_false Shared01.fact696) (dec_false Shared01.fact707) (dec_true Shared01.fact692) (dec_true Shared01.fact708) (dec_true Shared01.fact702) (dec_false Shared01.fact672) (dec_false Shared01.fact699) (dec_false Shared01.fact675) (dec_false Shared01.fact682) (dec_true Shared01.fact690) (dec_true Shared01.fact686) (dec_true Shared01.fact697) (dec_false Shared01.fact687) (dec_false Shared01.fact684) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_true Shared01.fact695) (dec_true Shared01.fact700) (dec_true Shared01.fact677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact705, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1304, fact1305, fact1306, fact1307, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1309, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared02.fact712, Shared03.fact747, Shared01.fact1028, Shared01.fact1030, Shared03.fact748, Shared01.fact1031, Shared03.fact753, Shared02.fact706, Shared02.fact734, Shared02.fact705, Shared02.fact713, Shared02.fact721, Shared02.fact717, Shared02.fact720, Shared02.fact704, Shared03.fact743, Shared01.fact1029, Shared01.fact1032, fact1303, Shared02.fact726, Shared02.fact730, Shared02.fact729, Shared03.fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared02.fact712) (dec_true Shared03.fact747) (dec_false Shared01.fact1028) (dec_false Shared01.fact1030) (dec_true Shared03.fact748) (dec_true Shared01.fact1031) (dec_true Shared03.fact753) (dec_false Shared02.fact706) (dec_false Shared02.fact734) (dec_false Shared02.fact705) (dec_false Shared02.fact713) (dec_true Shared02.fact721) (dec_true Shared02.fact717) (dec_true Shared02.fact720) (dec_false Shared02.fact704) (dec_false Shared03.fact743) (dec_false Shared01.fact1029) (dec_false Shared01.fact1032) (dec_false fact1303) (dec_false Shared02.fact726) (dec_true Shared02.fact730) (dec_true Shared02.fact729) (dec_true Shared03.fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact756, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1315, fact1316, fact1318, fact1319, fact1322, fact1321, fact1320, fact1314, fact1310, fact1326, fact1325, fact1323, fact1327, fact1324, fact1328, fact1329, fact1330, fact1332, fact1333, fact1313, fact1334, fact1312, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false fact1315) (dec_false fact1316) (dec_false fact1318) (dec_false fact1319) (dec_true fact1322) (dec_true fact1321) (dec_true fact1320) (dec_false fact1314) (dec_true fact1310) (dec_false fact1326) (dec_false fact1325) (dec_false fact1323) (dec_false fact1327) (dec_false fact1324) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1332) (dec_false fact1333) (dec_false fact1313) (dec_true fact1334) (dec_true fact1312) (dec_false fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, fact1311, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1336, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false fact1336) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1360, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_false fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1384, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1385, fact1386, fact1388, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false fact1385) (dec_false fact1386) (dec_false fact1388) (dec_false fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_false fact1405) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1414, realises1122⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1418, fact1419, fact1420, fact1421, fact1423, fact1425, fact1427, fact1429, fact1431, fact1433, fact1435, fact1437, fact1439, fact1441, fact1443, fact1444, fact1445, fact1446, fact1447, fact1449, fact1451, fact1453, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1423) (dec_false fact1425) (dec_false fact1427) (dec_false fact1429) (dec_false fact1431) (dec_false fact1433) (dec_false fact1435) (dec_true fact1437) (dec_true fact1439) (dec_true fact1441) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1449) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1457, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1460, fact1461, fact1462, fact1463, fact1465, fact1467, fact1469, fact1471, fact1473, fact1475, fact1477, fact1479, fact1481, fact1483, fact1485, fact1486, fact1487, fact1488, fact1489, fact1491, fact1493, fact1495, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1465) (dec_false fact1467) (dec_false fact1469) (dec_false fact1471) (dec_false fact1473) (dec_false fact1475) (dec_false fact1477) (dec_true fact1479) (dec_true fact1481) (dec_true fact1483) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1491) (dec_true fact1493) (dec_true fact1495) (dec_false fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1499, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1523, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1547, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_false fact1570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1571, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1581, fact1583, fact1585, fact1587, fact1589, fact1591, fact1593, fact1595, fact1597, fact1599, fact1600, fact1601, fact1603, fact1605, fact1607, fact1608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1581) (dec_false fact1583) (dec_false fact1585) (dec_true fact1587) (dec_true fact1589) (dec_true fact1591) (dec_true fact1593) (dec_false fact1595) (dec_true fact1597) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1603) (dec_true fact1605) (dec_true fact1607) (dec_false fact1608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1610, realises1133⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
