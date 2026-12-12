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
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp3 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp10 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp11 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp12 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp18 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp25 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp26 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp30 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp31 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp33 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp34 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp35 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp36 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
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
  propLogic69 _ _ _ Shared03.fact867 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp54)))
private theorem fact1 : ¬(T1Space (sp43)) :=
  propLogic69 _ _ _ Shared03.fact869 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp54)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic69 _ _ _ Shared03.fact865 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact3 : ¬(T2Space (sp43)) :=
  propLogic69 _ _ _ Shared03.fact871 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp54)))
private theorem fact4 : TopologyByExample.DSpace (sp43) :=
  propLogic67 _ _ _ Shared01.fact731 Shared03.fact862 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic67 _ _ _ Shared01.fact768 Shared03.fact872 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp54)))
private theorem fact6 : TopologyByExample.SoberSpace (sp43) :=
  propLogic67 _ _ _ Shared01.fact736 Shared03.fact866 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp54)))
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
  propLogic61 _ _ _ Shared02.fact398 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic69 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp54)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic80 _ _ _ _ _ Shared02.fact587 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic69 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp54)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared02.fact402 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic69 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared02.fact401 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic69 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic66 _ _ _ Shared01.fact762 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact18 : ¬(CompactSpace (sp43)) :=
  propLogic66 _ _ _ Shared01.fact754 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact19 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic66 _ _ _ Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact20 : ¬(PrespectralSpace (sp54)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic58 _ _ _ Shared03.fact806 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp43)) :=
  propLogic69 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp54)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic69 _ _ _ Shared03.fact859 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp54)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic58 _ _ _ Shared01.fact1062 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic69 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp54)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared00.fact797 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic69 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp54)))
private theorem fact27 : ¬(Finite (sp54)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared03.fact863 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp43)) :=
  propLogic69 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp54)))
private theorem fact29 : ¬(Countable (sp43)) :=
  propLogic69 _ _ _ Shared03.fact861 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact30 : ¬(FirstCountableTopology (sp54)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ _ Shared02.fact397 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp43)) :=
  propLogic69 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact32 : ¬(SecondCountableTopology (sp54)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ _ Shared02.fact502 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp43)) :=
  propLogic69 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact34 : ¬(BaireSpace (sp43)) :=
  propLogic66 _ _ _ Shared03.fact683 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp54)))
private theorem fact35 : T0Space (sp43) :=
  propLogic67 _ _ _ Shared03.fact711 Shared03.fact868 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp54)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic61 _ _ _ Shared03.fact867 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact37 : ¬(T1Space (sp23)) :=
  propLogic61 _ _ _ Shared03.fact869 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic61 _ _ _ Shared03.fact865 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact39 : ¬(T2Space (sp23)) :=
  propLogic61 _ _ _ Shared03.fact871 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic58 _ _ _ Shared03.fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic58 _ _ _ Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic58 _ _ _ Shared03.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic61 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic61 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic61 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic61 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic59 _ _ _ Shared03.fact830 Shared03.fact611 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic65 _ _ _ Shared03.fact884 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact49 : ¬(CompactSpace (sp23)) :=
  propLogic58 _ _ _ Shared03.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact50 : LocallyCompactSpace (sp54) :=
  propLogic59 _ _ _ Shared03.fact829 Shared03.fact596 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp23) :=
  propLogic65 _ _ _ Shared03.fact883 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact52 : ¬(PrespectralSpace (sp23)) :=
  propLogic61 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic61 _ _ _ Shared03.fact859 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic61 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic61 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact56 : ¬(Finite (sp23)) :=
  propLogic61 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact57 : ¬(Countable (sp23)) :=
  propLogic61 _ _ _ Shared03.fact861 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact58 : ¬(FirstCountableTopology (sp23)) :=
  propLogic61 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact59 : ¬(SecondCountableTopology (sp23)) :=
  propLogic61 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact60 : ¬(BaireSpace (sp23)) :=
  propLogic58 _ _ _ Shared03.fact879 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact61 : T0Space (sp23) :=
  propLogic65 _ _ _ Shared03.fact873 Shared03.fact868 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact591 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact63 : ¬(T1Space (sp25)) :=
  propLogic69 _ _ _ Shared02.fact593 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact585 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact65 : ¬(T2Space (sp25)) :=
  propLogic69 _ _ _ Shared02.fact594 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact582 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact595 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic69 _ _ _ Shared02.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact588 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact573 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic67 _ _ _ Shared03.fact830 Shared02.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact74 : CompactSpace (sp25) :=
  propLogic67 _ _ _ Shared03.fact824 Shared02.fact578 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact75 : LocallyCompactSpace (sp25) :=
  propLogic67 _ _ _ Shared03.fact829 Shared02.fact586 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact76 : ¬(PrespectralSpace (sp25)) :=
  propLogic66 _ _ _ Shared03.fact806 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic66 _ _ _ Shared03.fact822 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic66 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact596 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact80 : ¬(Finite (sp25)) :=
  propLogic69 _ _ _ Shared02.fact583 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact81 : ¬(Countable (sp25)) :=
  propLogic69 _ _ _ Shared02.fact581 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact82 : ¬(FirstCountableTopology (sp25)) :=
  propLogic69 _ _ _ Shared02.fact584 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact83 : ¬(SecondCountableTopology (sp25)) :=
  propLogic69 _ _ _ Shared02.fact589 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact84 : ¬(BaireSpace (sp25)) :=
  propLogic69 _ _ _ Shared02.fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact85 : T0Space (sp25) :=
  propLogic67 _ _ _ Shared03.fact851 Shared02.fact592 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp48)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact87 : ¬(T1Space (sp32)) :=
  propLogic69 _ _ _ Shared02.fact508 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact499 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact89 : ¬(T2Space (sp32)) :=
  propLogic69 _ _ _ Shared02.fact510 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact90 : TopologyByExample.DSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact833 Shared02.fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact511 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic69 _ _ _ Shared02.fact480 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact501 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact481 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact483 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact830 Shared02.fact488 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact98 : CompactSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact824 Shared02.fact486 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact99 : LocallyCompactSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact829 Shared02.fact500 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact100 : ¬(PrespectralSpace (sp32)) :=
  propLogic66 _ _ _ Shared03.fact806 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic66 _ _ _ Shared03.fact822 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact514 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact104 : ¬(Finite (sp32)) :=
  propLogic69 _ _ _ Shared02.fact496 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact105 : ¬(Countable (sp32)) :=
  propLogic69 _ _ _ Shared02.fact490 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact106 : ¬(FirstCountableTopology (sp32)) :=
  propLogic69 _ _ _ Shared02.fact497 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact107 : ¬(SecondCountableTopology (sp32)) :=
  propLogic69 _ _ _ Shared02.fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact108 : ¬(BaireSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact482 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact109 : T0Space (sp32) :=
  propLogic67 _ _ _ Shared03.fact851 Shared02.fact506 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact110 : TopologyByExample.TDSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact818 Shared02.fact620 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.TDSpace (sp14) :=
  propLogic36 _ _ fact110 («conditional_rule.open-extension-t-d» (X := (sp37)))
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
private theorem fact114 : ¬(T1Space (sp14)) :=
  have _h246 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h249 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact116 : ¬(T2Space (sp14)) :=
  have _h252 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact117 : TopologyByExample.DSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact833 Shared02.fact608 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : TopologyByExample.DSpace (sp14) :=
  propLogic36 _ _ fact117 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact119 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition7
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic80 _ _ _ _ _ Shared02.fact612 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic35 _ _ fact119 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  have _h266 : Nonempty TopologyByExample.Telophase := condition7
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact618 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic35 _ _ fact121 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact123 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h272 : Nonempty TopologyByExample.Telophase := condition7
  have _h273 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact650 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic35 _ _ fact123 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact125 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition7
  have _h279 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic80 _ _ _ _ _ Shared02.fact677 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic35 _ _ fact125 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact127 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition7
  have _h285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact654 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic35 _ _ fact127 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact129 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition7
  have _h291 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact653 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic35 _ _ fact129 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact131 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact830 Shared02.fact605 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic36 _ _ fact131 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact133 : CompactSpace (sp14) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact134 : LocallyCompactSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact829 Shared02.fact604 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : LocallyCompactSpace (sp14) :=
  propLogic36 _ _ fact134 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact136 : ¬(PrespectralSpace (sp37)) :=
  have _h306 : Nonempty TopologyByExample.Telophase := condition7
  have _h307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic58 _ _ _ Shared03.fact806 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(PrespectralSpace (sp14)) :=
  propLogic35 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h312 : Nonempty TopologyByExample.Telophase := condition7
  have _h313 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic64 _ _ _ _ _ Shared03.fact822 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic35 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition7
  have _h319 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic58 _ _ _ Shared01.fact1062 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic35 _ _ fact140 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h323 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact143 : ¬(Finite (sp37)) :=
  have _h327 : Nonempty TopologyByExample.Telophase := condition7
  have _h328 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared00.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(Finite (sp14)) :=
  propLogic35 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact145 : ¬(Countable (sp37)) :=
  have _h333 : Nonempty TopologyByExample.Telophase := condition7
  have _h334 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic58 _ _ _ Shared01.fact663 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Countable (sp14)) :=
  propLogic35 _ _ fact145 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact147 : ¬(FirstCountableTopology (sp37)) :=
  have _h339 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ _ Shared02.fact610 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp14)) :=
  propLogic35 _ _ fact147 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact149 : ¬(SecondCountableTopology (sp37)) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ _ Shared02.fact616 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(SecondCountableTopology (sp14)) :=
  propLogic35 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact151 : ¬(BaireSpace (sp37)) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition7
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic81 _ _ _ _ _ _ _ Shared02.fact597 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(BaireSpace (sp14)) :=
  propLogic35 _ _ fact151 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact153 : T0Space (sp37) :=
  propLogic59 _ _ _ Shared03.fact851 Shared02.fact622 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : T0Space (sp14) :=
  propLogic36 _ _ fact153 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact155 : T1Space (sp37) :=
  propLogic59 _ _ _ Shared03.fact817 Shared02.fact607 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h360 : Nonempty TopologyByExample.Telophase := condition7
  have _h361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic60 _ _ _ Shared02.fact613 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(T2Space (sp37)) :=
  have _h364 : Nonempty TopologyByExample.Telophase := condition7
  have _h365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact629 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : CompactSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact824 Shared02.fact626 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h370 : Nonempty TopologyByExample.Telophase := condition7
  have _h371 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic61 _ _ _ Shared02.fact633 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T1Space (sp12)) :=
  propLogic69 _ _ _ Shared03.fact428 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(T2Space (sp12)) :=
  propLogic69 _ _ _ Shared03.fact430 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact416 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact388 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact611 Shared03.fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : CompactSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact605 Shared03.fact396 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : LocallyCompactSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact596 Shared03.fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : PrespectralSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact595 Shared03.fact399 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact432 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(Finite (sp12)) :=
  propLogic69 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(Countable (sp12)) :=
  propLogic69 _ _ _ Shared03.fact406 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(FirstCountableTopology (sp12)) :=
  propLogic66 _ _ _ Shared02.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(SecondCountableTopology (sp12)) :=
  propLogic66 _ _ _ Shared02.fact502 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(BaireSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact390 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : T0Space (sp12) :=
  propLogic67 _ _ _ Shared03.fact617 Shared03.fact426 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic66 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(T1Space (sp26)) :=
  propLogic66 _ _ _ Shared03.fact636 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic69 _ _ _ Shared00.fact578 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : ¬(T2Space (sp26)) :=
  propLogic69 _ _ _ Shared00.fact590 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : TopologyByExample.DSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact618 Shared03.fact322 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact357 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact345 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic69 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact339 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact303 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact312 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact611 Shared00.fact568 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : CompactSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact605 Shared00.fact566 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : LocallyCompactSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact596 Shared00.fact579 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : PrespectralSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact595 Shared00.fact567 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact315 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic69 _ _ _ Shared00.fact592 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(Finite (sp26)) :=
  propLogic69 _ _ _ Shared03.fact325 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(Countable (sp26)) :=
  propLogic69 _ _ _ Shared03.fact318 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(FirstCountableTopology (sp26)) :=
  propLogic66 _ _ _ Shared02.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(SecondCountableTopology (sp26)) :=
  propLogic66 _ _ _ Shared02.fact502 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(BaireSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact310 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : T0Space (sp26) :=
  propLogic67 _ _ _ Shared03.fact617 Shared03.fact353 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact209 : ¬(T1Space (sp63)) :=
  propLogic61 _ _ _ Shared03.fact636 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact864 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact211 : ¬(T2Space (sp63)) :=
  propLogic61 _ _ _ Shared03.fact870 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact212 : TopologyByExample.DSpace (sp63) :=
  propLogic65 _ _ _ Shared01.fact731 Shared03.fact618 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic65 _ _ _ Shared01.fact768 Shared03.fact598 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact214 : TopologyByExample.SoberSpace (sp63) :=
  propLogic65 _ _ _ Shared01.fact736 Shared03.fact597 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic58 _ _ _ Shared01.fact749 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact766 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact751 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact750 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact762 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact220 : ¬(CompactSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact754 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact221 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact222 : ¬(PrespectralSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact755 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic65 _ _ _ Shared01.fact753 Shared00.fact779 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact765 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic61 _ _ _ Shared00.fact797 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact226 : ¬(Finite (sp63)) :=
  propLogic58 _ _ _ Shared01.fact763 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact227 : ¬(Countable (sp63)) :=
  propLogic61 _ _ _ Shared03.fact860 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp63)) :=
  propLogic61 _ _ _ Shared02.fact397 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp63)) :=
  propLogic61 _ _ _ Shared02.fact502 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact230 : ¬(BaireSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact683 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact231 : T0Space (sp63) :=
  propLogic65 _ _ _ Shared03.fact711 Shared03.fact617 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact232 : T0Space Prop := inferInstance
private theorem fact233 : Finite Prop := inferInstance
private theorem fact234 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact235 : TopologyByExample.TDSpace Prop :=
  propLogic8 _ _ _ fact232 fact234 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact236 : TopologyByExample.TDSpace (sp61) :=
  propLogic59 _ _ _ Shared03.fact235 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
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
private theorem fact240 : ¬(T1Space (sp61)) :=
  have _h525 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h527 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact241 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact242 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h534 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h535 : Nonempty Prop := condition239
  propLogic60 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact244 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact245 : ¬(T2Space (sp61)) :=
  have _h540 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h541 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact246 : TopologyByExample.SoberSpace Prop :=
  propLogic17 _ _ _ fact233 fact232 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact247 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact248 : TopologyByExample.DSpace Prop :=
  propLogic49 _ _ _ fact232 fact247 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact249 : TopologyByExample.DSpace (sp61) :=
  propLogic59 _ _ _ Shared03.fact256 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact250 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h552 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h553 : Nonempty Prop := condition239
  propLogic132 _ _ _ _ _ Shared03.fact266 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact251 : TopologyByExample.SoberSpace (sp61) :=
  propLogic59 _ _ _ Shared03.fact251 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h558 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h559 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact232 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h562 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h563 : Nonempty Prop := condition239
  propLogic62 _ _ _ _ _ Shared03.fact261 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h566 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h567 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact237 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h570 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h571 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact236 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h574 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h575 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact252 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact257 : ¬(CompactSpace (sp61)) :=
  have _h578 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h579 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact245 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact258 : ¬(LocallyCompactSpace (sp61)) :=
  have _h582 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h583 : Nonempty Prop := condition239
  propLogic100 _ _ _ Shared03.fact249 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact259 : ¬(PrespectralSpace (sp61)) :=
  have _h586 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h587 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact250 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact260 : TopologyByExample.CoherentSpace (sp61) :=
  have _h590 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h591 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ Shared03.fact242 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h594 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h595 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact260 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h598 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h599 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact267 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact263 : ¬(Finite (sp61)) :=
  have _h602 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h603 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact258 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact264 : ¬(Countable (sp61)) :=
  have _h606 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h607 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared03.fact255 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact265 : ¬(FirstCountableTopology (sp61)) :=
  have _h610 : Nonempty Prop := condition239
  propLogic32 _ _ Shared03.fact259 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact266 : ¬(SecondCountableTopology (sp61)) :=
  have _h613 : Nonempty Prop := condition239
  propLogic32 _ _ Shared03.fact262 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact267 : ¬(BaireSpace (sp61)) :=
  have _h616 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h617 : Nonempty Prop := condition239
  propLogic79 _ _ _ _ _ _ _ Shared03.fact240 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact268 : T0Space (sp61) :=
  propLogic59 _ _ _ Shared03.fact263 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact801 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact270 : ¬(T1Space (sp15)) :=
  propLogic58 _ _ _ Shared03.fact853 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact842 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact272 : ¬(T2Space (sp15)) :=
  propLogic58 _ _ _ Shared03.fact855 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact273 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact274 : T1Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact275 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact276 : TopologyByExample.DSpace (sp45) :=
  propLogic59 _ _ _ fact275 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact277 : TopologyByExample.DSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact813 fact276 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact278 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact279 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact280 : T25Space TopologyByExample.Tangora :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact281 : T2Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact282 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact283 : TopologyByExample.SoberSpace (sp45) :=
  propLogic59 _ _ _ fact282 Shared03.fact646 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact284 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact285 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact815 fact284 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact286 : TopologyByExample.SoberSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact814 fact283 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic58 _ _ _ Shared03.fact802 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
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
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h658 : Nonempty TopologyByExample.Tangora := condition288
  have _h660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic80 _ _ _ _ _ Shared03.fact338 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic61 _ _ _ fact290 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h665 : Nonempty TopologyByExample.Tangora := condition288
  have _h666 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact302 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact293 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic61 _ _ _ fact292 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact294 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h671 : Nonempty TopologyByExample.Tangora := condition288
  have _h672 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact301 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic61 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact296 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact297 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact298 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic22 _ _ _ fact281 fact297 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact299 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact300 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic11 _ _ _ fact282 fact299 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact301 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  have _h685 : Nonempty TopologyByExample.Tangora := condition288
  have _h686 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic58 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact302 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic61 _ _ _ fact301 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact303 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact304 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact305 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact306 : ¬(CompactSpace (sp45)) :=
  have _h695 : Nonempty TopologyByExample.Tangora := condition288
  have _h696 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic58 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact307 : ¬(CompactSpace (sp15)) :=
  propLogic61 _ _ _ fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact308 : ¬(LocallyCompactSpace (sp45)) :=
  have _h701 : Nonempty TopologyByExample.Tangora := condition288
  have _h702 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic100 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact309 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic61 _ _ _ fact308 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact310 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact311 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact312 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact313 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact314 : ¬(PrespectralSpace (sp45)) :=
  have _h715 : Nonempty TopologyByExample.Tangora := condition288
  have _h716 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic58 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact315 : ¬(PrespectralSpace (sp15)) :=
  propLogic61 _ _ _ fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h721 : Nonempty TopologyByExample.Tangora := condition288
  have _h722 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic57 _ _ _ _ _ Shared03.fact314 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact317 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic61 _ _ _ fact316 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h727 : Nonempty TopologyByExample.Tangora := condition288
  have _h728 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact335 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic61 _ _ _ fact318 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact1024 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact321 : ¬(Finite (sp15)) :=
  propLogic58 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact322 : ¬(Countable (sp45)) :=
  have _h737 : Nonempty TopologyByExample.Tangora := condition288
  have _h738 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact317 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact323 : ¬(Countable (sp15)) :=
  propLogic61 _ _ _ fact322 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact324 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact325 : FirstCountableTopology (sp45) :=
  propLogic59 _ _ _ fact324 Shared03.fact330 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : FirstCountableTopology (sp15) :=
  propLogic65 _ _ _ Shared03.fact839 fact325 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact327 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact328 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic92 _ _ fact327 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact329 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact330 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact331 : ¬(SecondCountableTopology (sp45)) :=
  have _h753 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic32 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact332 : ¬(SecondCountableTopology (sp15)) :=
  propLogic61 _ _ _ fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact333 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact334 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h759 : Nonempty TopologyByExample.Tangora := condition288
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact335 : ¬(BaireSpace (sp45)) :=
  have _h761 : Nonempty TopologyByExample.Tangora := condition288
  have _h762 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic79 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact336 : ¬(BaireSpace (sp15)) :=
  propLogic61 _ _ _ fact335 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact337 : T0Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact338 : T0Space (sp45) :=
  propLogic59 _ _ _ fact337 Shared03.fact352 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact339 : T0Space (sp15) :=
  propLogic65 _ _ _ Shared03.fact800 fact338 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact340 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact341 : TopologyByExample.TDSpace (sp39) :=
  propLogic59 _ _ _ fact340 Shared03.fact488 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition342 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h777
private theorem fact343 : ¬(T1Space (sp39)) :=
  have _h776 : Nonempty TopologyByExample.Tangora := condition288
  have _h778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic61 _ _ _ Shared03.fact573 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact344 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h781 : Nonempty TopologyByExample.Tangora := condition288
  have _h782 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic60 _ _ _ Shared02.fact207 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact345 : ¬(T2Space (sp39)) :=
  have _h785 : Nonempty TopologyByExample.Tangora := condition288
  have _h786 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic61 _ _ _ Shared02.fact214 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact346 : TopologyByExample.DSpace (sp39) :=
  propLogic59 _ _ _ fact275 Shared03.fact442 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : TopologyByExample.SoberSpace (sp39) :=
  propLogic59 _ _ _ fact282 Shared03.fact443 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact348 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact349 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact350 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact351 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h799 : Nonempty TopologyByExample.Tangora := condition288
  have _h800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact351 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact340 fact351 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h805 : Nonempty TopologyByExample.Tangora := condition288
  have _h806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic62 _ _ _ _ _ fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact355 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact340 fact351 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact356 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h813 : Nonempty TopologyByExample.Tangora := condition288
  have _h814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h817 : Nonempty TopologyByExample.Tangora := condition288
  have _h818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact355 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact359 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  have _h821 : Nonempty TopologyByExample.Tangora := condition288
  have _h822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact360 : ¬(CompactSpace (sp39)) :=
  have _h825 : Nonempty TopologyByExample.Tangora := condition288
  have _h826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact361 : ¬(LocallyCompactSpace (sp39)) :=
  have _h829 : Nonempty TopologyByExample.Tangora := condition288
  have _h830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic100 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact362 : ¬(PrespectralSpace (sp39)) :=
  have _h833 : Nonempty TopologyByExample.Tangora := condition288
  have _h834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h837 : Nonempty TopologyByExample.Tangora := condition288
  have _h838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic57 _ _ _ _ _ Shared03.fact450 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h841 : Nonempty TopologyByExample.Tangora := condition288
  have _h842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic61 _ _ _ Shared03.fact479 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h845 : Nonempty TopologyByExample.Tangora := condition288
  have _h846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic61 _ _ _ Shared02.fact217 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact366 : ¬(Finite (sp39)) :=
  have _h849 : Nonempty TopologyByExample.Tangora := condition288
  have _h850 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic61 _ _ _ Shared02.fact205 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact367 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact368 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic92 _ _ fact367 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact369 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact370 : ¬(Countable (sp39)) :=
  have _h857 : Nonempty TopologyByExample.Tangora := condition288
  have _h858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ fact369 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact371 : FirstCountableTopology (sp39) :=
  propLogic59 _ _ _ fact324 Shared03.fact472 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact372 : ¬(SecondCountableTopology (sp39)) :=
  have _h863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic32 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact373 : ¬(BaireSpace (sp39)) :=
  have _h866 : Nonempty TopologyByExample.Tangora := condition288
  have _h867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic79 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact374 : T0Space (sp39) :=
  propLogic59 _ _ _ fact337 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact375 : TopologyByExample.TDSpace (sp45) :=
  propLogic59 _ _ _ fact340 Shared03.fact348 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact376 : T1Space (sp45) :=
  propLogic59 _ _ _ fact274 Shared03.fact293 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h876 : Nonempty TopologyByExample.Tangora := condition288
  have _h877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic60 _ _ _ Shared03.fact412 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : ¬(T2Space (sp45)) :=
  have _h880 : Nonempty TopologyByExample.Tangora := condition288
  have _h881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact429 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h884 : Nonempty TopologyByExample.Tangora := condition288
  have _h885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact296 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h888 : Nonempty TopologyByExample.Tangora := condition288
  have _h889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact294 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact381 : ¬(Finite (sp45)) :=
  have _h892 : Nonempty TopologyByExample.Tangora := condition288
  have _h893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact324 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact382 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic35 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h899 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h899
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition384 : Nonempty (sp15) := by
  have h900 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  let : Nonempty TopologyByExample.NatTopScottSpace := h900
  have h898 : Nonempty (sp15) := inferInstance
  exact h898
private theorem fact385 : ¬(T1Space (sp1)) :=
  have _h901 : Nonempty (sp15) := condition384
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h904 : Nonempty (sp15) := condition384
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact387 : ¬(T2Space (sp1)) :=
  have _h907 : Nonempty (sp15) := condition384
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact388 : TopologyByExample.DSpace (sp1) :=
  propLogic36 _ _ fact277 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact389 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic36 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact390 : TopologyByExample.SoberSpace (sp1) :=
  propLogic36 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact391 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic35 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact392 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic35 _ _ fact291 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic35 _ _ fact293 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact394 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic35 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact395 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic35 _ _ fact302 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact396 : CompactSpace (sp1) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact397 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic35 _ _ fact309 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact398 : ¬(PrespectralSpace (sp1)) :=
  propLogic35 _ _ fact315 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact399 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic35 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic35 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h936 : Nonempty (sp15) := condition384
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact402 : ¬(Finite (sp1)) :=
  propLogic35 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact403 : ¬(Countable (sp1)) :=
  propLogic35 _ _ fact323 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact404 : FirstCountableTopology (sp1) :=
  propLogic36 _ _ fact326 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact405 : ¬(SecondCountableTopology (sp1)) :=
  propLogic35 _ _ fact332 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact406 : ¬(BaireSpace (sp1)) :=
  propLogic35 _ _ fact336 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact407 : T0Space (sp1) :=
  propLogic36 _ _ fact339 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact408 : TopologyByExample.TDSpace (sp22) :=
  propLogic36 _ _ fact375 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition409 : Nonempty (sp45) := by
  have h954 : Nonempty TopologyByExample.Tangora := condition288
  let : Nonempty TopologyByExample.Tangora := h954
  have h955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h955
  have h953 : Nonempty (sp45) := inferInstance
  exact h953
private theorem fact410 : ¬(T1Space (sp22)) :=
  have _h956 : Nonempty (sp45) := condition409
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact411 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h959 : Nonempty (sp45) := condition409
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact412 : ¬(T2Space (sp22)) :=
  have _h962 : Nonempty (sp45) := condition409
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact413 : TopologyByExample.DSpace (sp22) :=
  propLogic36 _ _ fact276 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact414 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic36 _ _ fact284 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact415 : TopologyByExample.SoberSpace (sp22) :=
  propLogic36 _ _ fact283 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact416 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic35 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact417 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic35 _ _ fact290 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact418 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic35 _ _ fact292 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact419 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic35 _ _ fact294 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact420 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic35 _ _ fact301 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact421 : CompactSpace (sp22) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact422 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic35 _ _ fact308 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact423 : ¬(PrespectralSpace (sp22)) :=
  propLogic35 _ _ fact314 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact424 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic35 _ _ fact316 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact425 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic35 _ _ fact318 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact426 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h991 : Nonempty (sp45) := condition409
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact427 : ¬(Finite (sp22)) :=
  propLogic35 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact428 : ¬(Countable (sp22)) :=
  propLogic35 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact429 : FirstCountableTopology (sp22) :=
  propLogic36 _ _ fact325 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact430 : ¬(SecondCountableTopology (sp22)) :=
  propLogic35 _ _ fact331 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact431 : ¬(BaireSpace (sp22)) :=
  propLogic35 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact432 : T0Space (sp22) :=
  propLogic36 _ _ fact338 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact433 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic41 _ _ _ Shared03.fact801 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact434 : ¬(T1Space (sp52)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic41 _ _ _ Shared03.fact842 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact436 : ¬(T2Space (sp52)) :=
  propLogic41 _ _ _ Shared03.fact855 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact437 : TopologyByExample.DSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact813 fact275 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact438 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact439 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact815 fact438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact440 : TopologyByExample.SoberSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact814 fact282 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic41 _ _ _ Shared03.fact802 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic40 _ _ _ fact353 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic40 _ _ _ fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic40 _ _ _ fact355 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic40 _ _ _ fact300 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact446 : ¬(CompactSpace (sp52)) :=
  propLogic40 _ _ _ fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact447 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic40 _ _ _ fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact448 : ¬(PrespectralSpace (sp52)) :=
  propLogic40 _ _ _ fact313 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact449 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact450 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact980 fact449 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic40 _ _ _ fact451 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic41 _ _ _ Shared03.fact1024 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact454 : ¬(Finite (sp52)) :=
  propLogic41 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact455 : ¬(Countable (sp52)) :=
  propLogic40 _ _ _ fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact456 : FirstCountableTopology (sp52) :=
  propLogic42 _ _ _ Shared03.fact839 fact324 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact457 : ¬(SecondCountableTopology (sp52)) :=
  propLogic40 _ _ _ fact330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact458 : ¬(BaireSpace (sp52)) :=
  propLogic40 _ _ _ fact334 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact459 : T0Space (sp52) :=
  propLogic42 _ _ _ Shared03.fact800 fact337 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact460 : TopologyByExample.TDSpace (sp64) :=
  propLogic59 _ _ _ fact340 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact461 : ¬(T1Space (sp64)) :=
  have _h1062 : Nonempty TopologyByExample.Tangora := condition288
  have _h1063 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1066 : Nonempty TopologyByExample.Tangora := condition288
  have _h1067 : Nonempty Prop := condition239
  propLogic60 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact463 : ¬(T2Space (sp64)) :=
  have _h1070 : Nonempty TopologyByExample.Tangora := condition288
  have _h1071 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact464 : TopologyByExample.DSpace (sp64) :=
  propLogic59 _ _ _ fact275 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact465 : TopologyByExample.WellFilteredSpace (sp64) :=
  have _h1076 : Nonempty TopologyByExample.Tangora := condition288
  have _h1077 : Nonempty Prop := condition239
  propLogic132 _ _ _ _ _ fact438 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact466 : TopologyByExample.SoberSpace (sp64) :=
  propLogic59 _ _ _ fact282 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h1082 : Nonempty TopologyByExample.Tangora := condition288
  have _h1083 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact351 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h1086 : Nonempty TopologyByExample.Tangora := condition288
  have _h1087 : Nonempty Prop := condition239
  propLogic62 _ _ _ _ _ fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h1090 : Nonempty TopologyByExample.Tangora := condition288
  have _h1091 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h1094 : Nonempty TopologyByExample.Tangora := condition288
  have _h1095 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact355 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact471 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h1098 : Nonempty TopologyByExample.Tangora := condition288
  have _h1099 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact472 : ¬(CompactSpace (sp64)) :=
  have _h1102 : Nonempty TopologyByExample.Tangora := condition288
  have _h1103 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact473 : ¬(LocallyCompactSpace (sp64)) :=
  have _h1106 : Nonempty TopologyByExample.Tangora := condition288
  have _h1107 : Nonempty Prop := condition239
  propLogic100 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact474 : ¬(PrespectralSpace (sp64)) :=
  have _h1110 : Nonempty TopologyByExample.Tangora := condition288
  have _h1111 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp64) :=
  have _h1114 : Nonempty TopologyByExample.Tangora := condition288
  have _h1115 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ fact449 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h1118 : Nonempty TopologyByExample.Tangora := condition288
  have _h1119 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact451 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact477 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact478 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic5 _ _ _ fact232 fact477 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1126 : Nonempty TopologyByExample.Tangora := condition288
  have _h1127 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact478 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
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
  have h1131 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact480 fact349 h1132
  exact h1131
private theorem fact482 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic15 _ _ _ fact274 fact481 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact483 : ¬(Finite (sp64)) :=
  have _h1134 : Nonempty TopologyByExample.Tangora := condition288
  have _h1135 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact482 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact484 : ¬(Countable (sp64)) :=
  have _h1138 : Nonempty TopologyByExample.Tangora := condition288
  have _h1139 : Nonempty Prop := condition239
  propLogic58 _ _ _ fact369 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact485 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact486 : FirstCountableTopology Prop :=
  propLogic1 _ _ fact485 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact487 : FirstCountableTopology (sp64) :=
  propLogic59 _ _ _ fact324 fact486 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact488 : ¬(SecondCountableTopology (sp64)) :=
  have _h1148 : Nonempty Prop := condition239
  propLogic32 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact489 : ¬(BaireSpace (sp64)) :=
  have _h1151 : Nonempty TopologyByExample.Tangora := condition288
  have _h1152 : Nonempty Prop := condition239
  propLogic79 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact490 : T0Space (sp64) :=
  propLogic59 _ _ _ fact337 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact491 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic35 _ _ fact433 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition492 : Nonempty (sp52) := by
  have h1160 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  let : Nonempty TopologyByExample.NatTopScottSpace := h1160
  have h1159 : Nonempty (sp52) := inferInstance
  exact h1159
private theorem fact493 : ¬(T1Space (sp29)) :=
  have _h1161 : Nonempty (sp52) := condition492
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1164 : Nonempty (sp52) := condition492
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact495 : ¬(T2Space (sp29)) :=
  have _h1167 : Nonempty (sp52) := condition492
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact496 : TopologyByExample.DSpace (sp29) :=
  propLogic36 _ _ fact437 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact497 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic36 _ _ fact439 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact498 : TopologyByExample.SoberSpace (sp29) :=
  propLogic36 _ _ fact440 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic35 _ _ fact441 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic35 _ _ fact442 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic35 _ _ fact443 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact502 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic35 _ _ fact444 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact503 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic35 _ _ fact445 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact504 : CompactSpace (sp29) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact505 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic35 _ _ fact447 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact506 : ¬(PrespectralSpace (sp29)) :=
  propLogic35 _ _ fact448 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact507 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic36 _ _ fact450 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic35 _ _ fact452 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1196 : Nonempty (sp52) := condition492
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact510 : ¬(Finite (sp29)) :=
  propLogic35 _ _ fact454 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact511 : ¬(Countable (sp29)) :=
  propLogic35 _ _ fact455 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact512 : FirstCountableTopology (sp29) :=
  propLogic36 _ _ fact456 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact513 : ¬(SecondCountableTopology (sp29)) :=
  propLogic35 _ _ fact457 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact514 : ¬(BaireSpace (sp29)) :=
  propLogic35 _ _ fact458 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact515 : T0Space (sp29) :=
  propLogic36 _ _ fact459 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact516 : TopologyByExample.TDSpace (sp59) :=
  propLogic30 _ _ fact340 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(T1Space (sp59)) :=
  have _h1213 : Nonempty TopologyByExample.Tangora := condition288
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1216 : Nonempty TopologyByExample.Tangora := condition288
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact519 : ¬(T2Space (sp59)) :=
  have _h1219 : Nonempty TopologyByExample.Tangora := condition288
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact520 : TopologyByExample.DSpace (sp59) :=
  propLogic30 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact521 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic30 _ _ fact438 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact522 : TopologyByExample.SoberSpace (sp59) :=
  propLogic30 _ _ fact282 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic31 _ _ fact351 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic31 _ _ fact353 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic31 _ _ fact356 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic31 _ _ fact355 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic31 _ _ fact300 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact528 : CompactSpace (sp59) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact529 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic31 _ _ fact299 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact530 : ¬(PrespectralSpace (sp59)) :=
  propLogic31 _ _ fact313 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic30 _ _ fact449 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic31 _ _ fact451 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1248 : Nonempty TopologyByExample.Tangora := condition288
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact534 : ¬(Finite (sp59)) :=
  propLogic31 _ _ fact482 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact535 : ¬(Countable (sp59)) :=
  propLogic31 _ _ fact369 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact536 : FirstCountableTopology (sp59) :=
  propLogic30 _ _ fact324 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact537 : ¬(SecondCountableTopology (sp59)) :=
  propLogic31 _ _ fact330 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact538 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ fact334 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact539 : T0Space (sp59) :=
  propLogic30 _ _ fact337 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact540 : TopologyByExample.TDSpace (sp42) :=
  propLogic67 _ _ _ Shared01.fact738 Shared01.fact678 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp53)))
private theorem fact541 : ¬(T1Space (sp42)) :=
  propLogic69 _ _ _ Shared01.fact681 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp53)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact671 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact543 : ¬(T2Space (sp42)) :=
  propLogic69 _ _ _ Shared01.fact683 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp53)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact665 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact684 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp53)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact677 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp53)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic69 _ _ _ Shared01.fact645 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp53)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact674 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp53)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact646 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact651 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic66 _ _ _ Shared01.fact762 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact552 : ¬(CompactSpace (sp42)) :=
  propLogic66 _ _ _ Shared01.fact754 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact553 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic66 _ _ _ Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact554 : ¬(PrespectralSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact656 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp53)))
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact653 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1297 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1297
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1296 : Nonempty TopologyByExample.Telophase := condition7
  have _h1298 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic58 _ _ _ Shared01.fact1062 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic69 _ _ _ fact557 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp53)))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1303 : Nonempty TopologyByExample.Telophase := condition7
  have _h1304 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic61 _ _ _ Shared02.fact194 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic69 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp53)))
private theorem fact561 : ¬(Finite (sp53)) :=
  have _h1309 : Nonempty TopologyByExample.Telophase := condition7
  have _h1310 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic61 _ _ _ Shared02.fact182 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(Finite (sp42)) :=
  propLogic69 _ _ _ fact561 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp53)))
private theorem fact563 : ¬(Countable (sp42)) :=
  propLogic69 _ _ _ Shared01.fact664 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact564 : FirstCountableTopology (sp42) :=
  propLogic67 _ _ _ Shared01.fact764 Shared01.fact668 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact565 : SecondCountableTopology (sp53) :=
  propLogic59 _ _ _ Shared03.fact835 Shared03.fact418 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : SecondCountableTopology (sp42) :=
  propLogic67 _ _ _ Shared01.fact767 fact565 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact567 : ¬(BaireSpace (sp42)) :=
  propLogic69 _ _ _ Shared01.fact647 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp53)))
private theorem fact568 : T0Space (sp42) :=
  propLogic67 _ _ _ Shared03.fact711 Shared01.fact680 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp53)))
private theorem fact569 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic61 _ _ _ Shared03.fact954 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(T1Space (sp27)) :=
  propLogic61 _ _ _ Shared01.fact530 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact523 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(T2Space (sp27)) :=
  propLogic61 _ _ _ Shared01.fact531 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : TopologyByExample.DSpace (sp66) :=
  propLogic49 _ _ _ Shared03.fact833 Shared01.fact731 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact574 : TopologyByExample.DSpace (sp27) :=
  propLogic65 _ _ _ fact573 Shared03.fact935 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic61 _ _ _ Shared03.fact958 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic61 _ _ _ Shared03.fact952 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic61 _ _ _ Shared01.fact510 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact525 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact511 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact513 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition581 : Nonempty ℚ := by
  have h1352 : Nonempty ℚ := inferInstance
  exact h1352
private theorem fact582 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  have _h1351 : Nonempty TopologyByExample.Telophase := condition7
  have _h1353 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact762 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact583 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic58 _ _ _ fact582 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(CompactSpace (sp66)) :=
  have _h1358 : Nonempty TopologyByExample.Telophase := condition7
  have _h1359 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact754 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact585 : ¬(CompactSpace (sp27)) :=
  propLogic58 _ _ _ fact584 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : ¬(LocallyCompactSpace (sp66)) :=
  have _h1364 : Nonempty TopologyByExample.Telophase := condition7
  have _h1365 : Nonempty ℚ := condition581
  propLogic54 _ _ _ Shared03.fact682 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact587 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic58 _ _ _ fact586 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(PrespectralSpace (sp66)) :=
  have _h1370 : Nonempty TopologyByExample.Telophase := condition7
  have _h1371 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact755 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact589 : ¬(PrespectralSpace (sp27)) :=
  propLogic58 _ _ _ fact588 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  have _h1376 : Nonempty TopologyByExample.Telophase := condition7
  have _h1377 : Nonempty ℚ := condition581
  propLogic63 _ _ _ _ _ Shared03.fact822 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic58 _ _ _ fact590 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h1382 : Nonempty TopologyByExample.Telophase := condition7
  have _h1383 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact765 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact593 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic58 _ _ _ fact592 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact533 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(Finite (sp27)) :=
  propLogic61 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(Countable (sp66)) :=
  have _h1392 : Nonempty TopologyByExample.Telophase := condition7
  have _h1393 : Nonempty ℚ := condition581
  propLogic41 _ _ _ Shared01.fact663 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact597 : ¬(Countable (sp27)) :=
  propLogic58 _ _ _ fact596 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : FirstCountableTopology (sp66) :=
  propLogic49 _ _ _ Shared03.fact836 Shared01.fact764 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact599 : FirstCountableTopology (sp27) :=
  propLogic65 _ _ _ fact598 Shared03.fact940 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : SecondCountableTopology (sp66) :=
  propLogic49 _ _ _ Shared03.fact835 Shared01.fact767 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact601 : SecondCountableTopology (sp27) :=
  propLogic65 _ _ _ fact600 Shared03.fact950 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(BaireSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact512 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : T0Space (sp66) :=
  propLogic49 _ _ _ Shared03.fact851 Shared03.fact711 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact604 : T0Space (sp27) :=
  propLogic65 _ _ _ fact603 Shared03.fact956 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact850 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact606 : ¬(T1Space (sp40)) :=
  propLogic69 _ _ _ Shared03.fact854 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact607 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact843 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact608 : ¬(T2Space (sp40)) :=
  propLogic69 _ _ _ Shared03.fact856 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact609 : TopologyByExample.DSpace (sp40) :=
  propLogic67 _ _ _ Shared01.fact731 Shared03.fact834 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact610 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic67 _ _ _ Shared01.fact768 Shared03.fact857 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact611 : TopologyByExample.SoberSpace (sp40) :=
  propLogic67 _ _ _ Shared01.fact736 Shared03.fact849 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
private theorem fact612 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic69 _ _ _ Shared03.fact805 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact846 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact808 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact821 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact616 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact762 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact617 : ¬(CompactSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact754 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact618 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact619 : ¬(PrespectralSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact828 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact620 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact823 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
private theorem fact621 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1444 : Nonempty TopologyByExample.Telophase := condition7
  have _h1445 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic58 _ _ _ Shared01.fact1062 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact622 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic69 _ _ _ fact621 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact623 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1450 : Nonempty TopologyByExample.Telophase := condition7
  have _h1451 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic61 _ _ _ Shared03.fact1024 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact624 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic69 _ _ _ fact623 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact625 : ¬(Finite (sp51)) :=
  have _h1456 : Nonempty TopologyByExample.Telophase := condition7
  have _h1457 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic61 _ _ _ Shared03.fact841 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact626 : ¬(Finite (sp40)) :=
  propLogic69 _ _ _ fact625 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact627 : ¬(Countable (sp51)) :=
  have _h1462 : Nonempty TopologyByExample.Telophase := condition7
  have _h1463 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic58 _ _ _ Shared01.fact663 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact628 : ¬(Countable (sp40)) :=
  propLogic69 _ _ _ fact627 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact629 : FirstCountableTopology (sp40) :=
  propLogic67 _ _ _ Shared01.fact764 Shared03.fact840 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact630 : SecondCountableTopology (sp40) :=
  propLogic67 _ _ _ Shared01.fact767 Shared03.fact847 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact631 : ¬(BaireSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact683 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact632 : T0Space (sp40) :=
  propLogic67 _ _ _ Shared03.fact711 Shared03.fact852 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact633 : TopologyByExample.TDSpace (sp66) :=
  propLogic49 _ _ _ Shared03.fact818 Shared01.fact738 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact634 : T1Space (sp66) :=
  propLogic49 _ _ _ Shared03.fact817 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1479 : Nonempty TopologyByExample.Telophase := condition7
  have _h1480 : Nonempty ℚ := condition581
  propLogic50 _ _ _ Shared01.fact1061 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact636 : ¬(T2Space (sp66)) :=
  have _h1483 : Nonempty TopologyByExample.Telophase := condition7
  have _h1484 : Nonempty ℚ := condition581
  propLogic41 _ _ _ Shared01.fact1064 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact637 : TopologyByExample.SoberSpace (sp66) :=
  propLogic49 _ _ _ Shared03.fact848 Shared01.fact736 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact638 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ fact637 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp66)) :=
  have _h1491 : Nonempty TopologyByExample.Telophase := condition7
  have _h1492 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact749 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  have _h1495 : Nonempty TopologyByExample.Telophase := condition7
  have _h1496 : Nonempty ℚ := condition581
  propLogic55 _ _ _ _ _ Shared01.fact766 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp66)) :=
  have _h1499 : Nonempty TopologyByExample.Telophase := condition7
  have _h1500 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact751 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact642 : ¬(TopologyByExample.CSpace (sp66)) :=
  have _h1503 : Nonempty TopologyByExample.Telophase := condition7
  have _h1504 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact750 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1507 : Nonempty TopologyByExample.Telophase := condition7
  have _h1508 : Nonempty ℚ := condition581
  propLogic41 _ _ _ Shared01.fact1066 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact644 : ¬(Finite (sp66)) :=
  have _h1511 : Nonempty TopologyByExample.Telophase := condition7
  have _h1512 : Nonempty ℚ := condition581
  propLogic40 _ _ _ Shared01.fact763 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact645 : ¬(BaireSpace (sp66)) :=
  have _h1515 : Nonempty TopologyByExample.Telophase := condition7
  have _h1516 : Nonempty ℚ := condition581
  propLogic78 _ _ _ _ _ _ _ Shared03.fact683 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact646 : TopologyByExample.TDSpace (sp20) :=
  propLogic36 _ _ fact540 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition647 : Nonempty (sp42) := by
  have h1522 : Nonempty ℚ := condition581
  let : Nonempty ℚ := h1522
  have h1521 : Nonempty (sp42) := inferInstance
  exact h1521
private theorem fact648 : ¬(T1Space (sp20)) :=
  have _h1523 : Nonempty (sp42) := condition647
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1526 : Nonempty (sp42) := condition647
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact650 : ¬(T2Space (sp20)) :=
  have _h1529 : Nonempty (sp42) := condition647
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact651 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic35 _ _ fact544 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic35 _ _ fact545 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic35 _ _ fact546 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic35 _ _ fact547 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact655 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic35 _ _ fact548 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic35 _ _ fact549 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact657 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic35 _ _ fact550 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact658 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic35 _ _ fact551 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact659 : CompactSpace (sp20) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact660 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic35 _ _ fact553 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact661 : ¬(PrespectralSpace (sp20)) :=
  propLogic35 _ _ fact554 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact662 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic35 _ _ fact555 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact663 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic35 _ _ fact558 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1558 : Nonempty (sp42) := condition647
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact665 : ¬(Finite (sp20)) :=
  propLogic35 _ _ fact562 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact666 : ¬(Countable (sp20)) :=
  propLogic35 _ _ fact563 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact667 : FirstCountableTopology (sp20) :=
  propLogic36 _ _ fact564 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact668 : SecondCountableTopology (sp20) :=
  propLogic36 _ _ fact566 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact669 : ¬(BaireSpace (sp20)) :=
  propLogic35 _ _ fact567 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact670 : T0Space (sp20) :=
  propLogic36 _ _ fact568 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact671 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic35 _ _ fact569 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition672 : Nonempty (sp66) := by
  have h1577 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1577
  have h1578 : Nonempty ℚ := condition581
  let : Nonempty ℚ := h1578
  have h1576 : Nonempty (sp66) := inferInstance
  exact h1576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition673 : Nonempty (sp27) := by
  have h1579 : Nonempty (sp66) := condition672
  let : Nonempty (sp66) := h1579
  have h1575 : Nonempty (sp27) := inferInstance
  exact h1575
private theorem fact674 : ¬(T1Space (sp5)) :=
  have _h1580 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1583 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact676 : ¬(T2Space (sp5)) :=
  have _h1586 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact677 : TopologyByExample.DSpace (sp5) :=
  propLogic36 _ _ fact574 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic35 _ _ fact575 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic35 _ _ fact576 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic35 _ _ fact577 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic35 _ _ fact578 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic35 _ _ fact579 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic35 _ _ fact580 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact684 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic35 _ _ fact583 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact685 : CompactSpace (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact686 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic35 _ _ fact587 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact687 : ¬(PrespectralSpace (sp5)) :=
  propLogic35 _ _ fact589 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact688 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic35 _ _ fact591 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic35 _ _ fact593 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1615 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact691 : ¬(Finite (sp5)) :=
  propLogic35 _ _ fact595 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact692 : ¬(Countable (sp5)) :=
  propLogic35 _ _ fact597 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact693 : FirstCountableTopology (sp5) :=
  propLogic36 _ _ fact599 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact694 : SecondCountableTopology (sp5) :=
  propLogic36 _ _ fact601 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact695 : ¬(BaireSpace (sp5)) :=
  propLogic35 _ _ fact602 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact696 : T0Space (sp5) :=
  propLogic36 _ _ fact604 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact697 : TopologyByExample.TDSpace (sp50) :=
  propLogic36 _ _ fact633 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact698 : TopologyByExample.TDSpace (sp30) :=
  propLogic42 _ _ _ Shared03.fact347 fact697 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact699 : ¬(T1Space (sp50)) :=
  have _h1635 : Nonempty (sp66) := condition672
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact700 : ¬(T1Space (sp30)) :=
  propLogic40 _ _ _ fact699 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact701 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact562 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact702 : ¬(T2Space (sp30)) :=
  propLogic41 _ _ _ Shared03.fact575 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact703 : TopologyByExample.DSpace (sp50) :=
  propLogic36 _ _ fact573 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact704 : TopologyByExample.DSpace (sp30) :=
  propLogic42 _ _ _ Shared03.fact320 fact703 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact343 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact707 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic41 _ _ _ Shared03.fact538 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact566 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact541 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact540 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact711 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic35 _ _ fact582 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact712 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic40 _ _ _ fact711 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact713 : CompactSpace (sp50) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact714 : CompactSpace (sp30) :=
  propLogic42 _ _ _ Shared03.fact546 fact713 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact715 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic35 _ _ fact586 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact716 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic40 _ _ _ fact715 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact717 : ¬(PrespectralSpace (sp50)) :=
  propLogic35 _ _ fact588 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact718 : ¬(PrespectralSpace (sp30)) :=
  propLogic40 _ _ _ fact717 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact719 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic35 _ _ fact590 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact720 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic40 _ _ _ fact719 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ fact592 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact722 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic40 _ _ _ fact721 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact724 : ¬(Finite (sp30)) :=
  propLogic41 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact725 : ¬(Countable (sp50)) :=
  propLogic35 _ _ fact596 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact726 : ¬(Countable (sp30)) :=
  propLogic40 _ _ _ fact725 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact727 : FirstCountableTopology (sp50) :=
  propLogic36 _ _ fact598 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact728 : FirstCountableTopology (sp30) :=
  propLogic42 _ _ _ Shared03.fact328 fact727 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact729 : SecondCountableTopology (sp50) :=
  propLogic36 _ _ fact600 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact730 : SecondCountableTopology (sp30) :=
  propLogic42 _ _ _ Shared03.fact327 fact729 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact731 : ¬(BaireSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact309 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact732 : T0Space (sp50) :=
  propLogic36 _ _ fact603 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact733 : T0Space (sp30) :=
  propLogic42 _ _ _ Shared03.fact351 fact732 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp50)))
private theorem fact734 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic35 _ _ fact605 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition735 : Nonempty (sp40) := by
  have h1708 : Nonempty ℚ := condition581
  let : Nonempty ℚ := h1708
  have h1707 : Nonempty (sp40) := inferInstance
  exact h1707
private theorem fact736 : ¬(T1Space (sp19)) :=
  have _h1709 : Nonempty (sp40) := condition735
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1712 : Nonempty (sp40) := condition735
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact738 : ¬(T2Space (sp19)) :=
  have _h1715 : Nonempty (sp40) := condition735
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact739 : TopologyByExample.DSpace (sp19) :=
  propLogic36 _ _ fact609 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact740 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic36 _ _ fact610 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact741 : TopologyByExample.SoberSpace (sp19) :=
  propLogic36 _ _ fact611 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact742 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic35 _ _ fact612 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact743 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic35 _ _ fact613 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact744 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic35 _ _ fact614 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact745 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic35 _ _ fact615 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic35 _ _ fact616 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact747 : CompactSpace (sp19) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact748 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic35 _ _ fact618 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact749 : ¬(PrespectralSpace (sp19)) :=
  propLogic35 _ _ fact619 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact750 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic35 _ _ fact620 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact751 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic35 _ _ fact622 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact752 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1744 : Nonempty (sp40) := condition735
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact753 : ¬(Finite (sp19)) :=
  propLogic35 _ _ fact626 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact754 : ¬(Countable (sp19)) :=
  propLogic35 _ _ fact628 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact755 : FirstCountableTopology (sp19) :=
  propLogic36 _ _ fact629 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact756 : SecondCountableTopology (sp19) :=
  propLogic36 _ _ fact630 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact757 : ¬(BaireSpace (sp19)) :=
  propLogic35 _ _ fact631 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact758 : T0Space (sp19) :=
  propLogic36 _ _ fact632 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1759 : Nonempty (sp66) := condition672
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact760 : ¬(T2Space (sp50)) :=
  have _h1762 : Nonempty (sp66) := condition672
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact761 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic36 _ _ fact638 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact762 : TopologyByExample.SoberSpace (sp50) :=
  propLogic36 _ _ fact637 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact763 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic35 _ _ fact639 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact764 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic35 _ _ fact640 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic35 _ _ fact641 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic35 _ _ fact642 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1777 : Nonempty (sp66) := condition672
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact768 : ¬(Finite (sp50)) :=
  propLogic35 _ _ fact644 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact769 : ¬(BaireSpace (sp50)) :=
  propLogic35 _ _ fact645 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact770 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact893 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact771 : ¬(T1Space (sp46)) :=
  propLogic61 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact773 : ¬(T2Space (sp46)) :=
  propLogic61 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact774 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic58 _ _ _ Shared03.fact876 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact778 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact891 Shared02.fact357 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact878 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact780 : TopologyByExample.CSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact880 Shared03.fact725 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact884 Shared03.fact734 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact782 : ¬(CompactSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact783 : LocallyCompactSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact883 Shared03.fact733 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact784 : ¬(PrespectralSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact785 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact746 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact788 : ¬(Finite (sp46)) :=
  propLogic61 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact789 : ¬(Countable (sp46)) :=
  propLogic58 _ _ _ Shared03.fact875 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact790 : FirstCountableTopology (sp46) :=
  propLogic65 _ _ _ Shared03.fact887 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact791 : SecondCountableTopology (sp46) :=
  propLogic65 _ _ _ Shared03.fact874 Shared03.fact750 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact792 : ¬(BaireSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact879 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact793 : T0Space (sp46) :=
  propLogic65 _ _ _ Shared03.fact873 Shared03.fact755 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition794 : Nonempty TopologyByExample.RealScottSpace := by
  have h1833 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition795 : Nonempty (sp38) := by
  have h1834 : Nonempty TopologyByExample.RealScottSpace := condition794
  let : Nonempty TopologyByExample.RealScottSpace := h1834
  have h1835 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1835
  have h1832 : Nonempty (sp38) := inferInstance
  exact h1832
private theorem fact796 : ¬(T1Space (sp16)) :=
  have _h1836 : Nonempty (sp38) := condition795
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact797 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1839 : Nonempty (sp38) := condition795
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact798 : ¬(T2Space (sp16)) :=
  have _h1842 : Nonempty (sp38) := condition795
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1845 : Nonempty (sp38) := condition795
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact800 : ¬(BaireSpace (sp16)) :=
  propLogic35 _ _ Shared01.fact606 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact801 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic69 _ _ _ Shared03.fact954 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(T1Space (sp31)) :=
  propLogic69 _ _ _ Shared01.fact530 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic69 _ _ _ Shared01.fact523 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(T2Space (sp31)) :=
  propLogic69 _ _ _ Shared01.fact531 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : TopologyByExample.DSpace (sp31) :=
  propLogic67 _ _ _ Shared03.fact833 Shared03.fact935 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic69 _ _ _ Shared03.fact958 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic69 _ _ _ Shared03.fact952 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic69 _ _ _ Shared01.fact510 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic69 _ _ _ Shared01.fact525 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic69 _ _ _ Shared01.fact511 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic69 _ _ _ Shared01.fact513 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic67 _ _ _ Shared03.fact830 Shared03.fact930 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : CompactSpace (sp31) :=
  propLogic67 _ _ _ Shared03.fact824 Shared03.fact917 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : LocallyCompactSpace (sp31) :=
  propLogic67 _ _ _ Shared03.fact829 Shared03.fact942 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(PrespectralSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact806 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact822 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic66 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic69 _ _ _ Shared01.fact533 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact819 : ¬(Finite (sp31)) :=
  propLogic69 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : ¬(Countable (sp31)) :=
  propLogic66 _ _ _ Shared01.fact663 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : FirstCountableTopology (sp31) :=
  propLogic67 _ _ _ Shared03.fact836 Shared03.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : SecondCountableTopology (sp31) :=
  propLogic67 _ _ _ Shared03.fact835 Shared03.fact950 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact823 : ¬(BaireSpace (sp31)) :=
  propLogic69 _ _ _ Shared01.fact512 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact824 : T0Space (sp31) :=
  propLogic67 _ _ _ Shared03.fact851 Shared03.fact956 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact825 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic35 _ _ fact770 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition826 : Nonempty (sp46) := by
  have h1901 : Nonempty TopologyByExample.RealScottSpace := condition794
  let : Nonempty TopologyByExample.RealScottSpace := h1901
  have h1900 : Nonempty (sp46) := inferInstance
  exact h1900
private theorem fact827 : ¬(T1Space (sp24)) :=
  have _h1902 : Nonempty (sp46) := condition826
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact828 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1905 : Nonempty (sp46) := condition826
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact829 : ¬(T2Space (sp24)) :=
  have _h1908 : Nonempty (sp46) := condition826
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact830 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic35 _ _ fact774 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact831 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic35 _ _ fact775 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact832 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic35 _ _ fact776 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact833 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic35 _ _ fact777 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact834 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic36 _ _ fact778 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact835 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic35 _ _ fact779 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact836 : TopologyByExample.CSpace (sp24) :=
  propLogic36 _ _ fact780 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact837 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic36 _ _ fact781 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact838 : CompactSpace (sp24) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact839 : LocallyCompactSpace (sp24) :=
  propLogic36 _ _ fact783 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact840 : ¬(PrespectralSpace (sp24)) :=
  propLogic35 _ _ fact784 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact841 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic35 _ _ fact785 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact842 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic35 _ _ fact786 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact843 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1937 : Nonempty (sp46) := condition826
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact844 : ¬(Finite (sp24)) :=
  propLogic35 _ _ fact788 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact845 : ¬(Countable (sp24)) :=
  propLogic35 _ _ fact789 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact846 : FirstCountableTopology (sp24) :=
  propLogic36 _ _ fact790 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact847 : SecondCountableTopology (sp24) :=
  propLogic36 _ _ fact791 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact848 : ¬(BaireSpace (sp24)) :=
  propLogic35 _ _ fact792 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact849 : T0Space (sp24) :=
  propLogic36 _ _ fact793 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact850 : TopologyByExample.TDSpace (sp62) :=
  propLogic59 _ _ _ Shared00.fact124 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition851 : Nonempty TopologyByExample.ErdosSpace := by
  have h1954 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1954
private theorem fact852 : ¬(T1Space (sp62)) :=
  have _h1955 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1956 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1959 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1960 : Nonempty Prop := condition239
  propLogic60 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact854 : ¬(T2Space (sp62)) :=
  have _h1963 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1964 : Nonempty Prop := condition239
  propLogic61 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact855 : TopologyByExample.DSpace (sp62) :=
  propLogic59 _ _ _ Shared00.fact120 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact856 : TopologyByExample.WellFilteredSpace (sp62) :=
  have _h1969 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1970 : Nonempty Prop := condition239
  propLogic132 _ _ _ _ _ Shared00.fact127 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact857 : TopologyByExample.SoberSpace (sp62) :=
  propLogic59 _ _ _ Shared00.fact117 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact858 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1975 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1976 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact102 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact859 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1979 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1980 : Nonempty Prop := condition239
  propLogic62 _ _ _ _ _ Shared00.fact125 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1983 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1984 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact105 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1987 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1988 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact114 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact862 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1991 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1992 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact118 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact863 : ¬(CompactSpace (sp62)) :=
  have _h1995 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h1996 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact116 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact864 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1999 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2000 : Nonempty Prop := condition239
  propLogic100 _ _ _ Shared00.fact113 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact865 : ¬(PrespectralSpace (sp62)) :=
  have _h2003 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2004 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact104 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact866 : TopologyByExample.CoherentSpace (sp62) :=
  have _h2007 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2008 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ Shared00.fact115 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h2011 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2012 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact123 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2015 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2016 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact100 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact869 : ¬(Finite (sp62)) :=
  have _h2019 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2020 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact870 : ¬(Countable (sp62)) :=
  have _h2023 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2024 : Nonempty Prop := condition239
  propLogic58 _ _ _ Shared00.fact119 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact871 : FirstCountableTopology (sp62) :=
  propLogic59 _ _ _ Shared00.fact122 fact486 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact872 : SecondCountableTopology (sp62) :=
  propLogic59 _ _ _ Shared00.fact109 fact485 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact873 : ¬(BaireSpace (sp62)) :=
  have _h2031 : Nonempty TopologyByExample.ErdosSpace := condition851
  have _h2032 : Nonempty Prop := condition239
  propLogic79 _ _ _ _ _ _ _ Shared00.fact108 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact874 : T0Space (sp62) :=
  propLogic59 _ _ _ Shared00.fact126 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact875 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic35 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition876 : Nonempty (sp23) := by
  have h2040 : Nonempty TopologyByExample.RealScottSpace := condition794
  let : Nonempty TopologyByExample.RealScottSpace := h2040
  have h2039 : Nonempty (sp23) := inferInstance
  exact h2039
private theorem fact877 : ¬(T1Space (sp2)) :=
  have _h2041 : Nonempty (sp23) := condition876
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact878 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2044 : Nonempty (sp23) := condition876
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact879 : ¬(T2Space (sp2)) :=
  have _h2047 : Nonempty (sp23) := condition876
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact880 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic35 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic35 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact882 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic35 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic84 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact884 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic97 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact885 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic35 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact886 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic35 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact887 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic36 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact888 : ¬(CompactSpace (sp2)) :=
  propLogic35 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact889 : LocallyCompactSpace (sp2) :=
  propLogic36 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact890 : ¬(PrespectralSpace (sp2)) :=
  propLogic35 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact891 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic35 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact892 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic35 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2076 : Nonempty (sp23) := condition876
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact894 : ¬(Finite (sp2)) :=
  propLogic35 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact895 : ¬(Countable (sp2)) :=
  propLogic35 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact896 : ¬(FirstCountableTopology (sp2)) :=
  propLogic35 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact897 : ¬(SecondCountableTopology (sp2)) :=
  propLogic35 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact898 : BaireSpace (sp2) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact899 : T0Space (sp2) :=
  propLogic36 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact900 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact901 : ¬(T1Space (sp10)) :=
  propLogic69 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact902 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact903 : ¬(T2Space (sp10)) :=
  propLogic69 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact904 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact905 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact906 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact907 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic69 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact908 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact909 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact910 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact911 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact830 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact912 : CompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact824 Shared02.fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact913 : LocallyCompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact829 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact914 : ¬(PrespectralSpace (sp10)) :=
  propLogic66 _ _ _ Shared03.fact806 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact915 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic66 _ _ _ Shared03.fact822 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact916 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic66 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact917 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact918 : ¬(Finite (sp10)) :=
  propLogic69 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact919 : ¬(Countable (sp10)) :=
  propLogic69 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact920 : ¬(FirstCountableTopology (sp10)) :=
  propLogic69 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact921 : ¬(SecondCountableTopology (sp10)) :=
  propLogic69 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact922 : BaireSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact809 Shared02.fact409 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact923 : T0Space (sp10) :=
  propLogic67 _ _ _ Shared03.fact851 Shared02.fact430 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact924 : TopologyByExample.TDSpace (sp13) :=
  propLogic36 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact925 : ¬(T1Space (sp13)) :=
  have _h2141 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact926 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2144 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact927 : ¬(T2Space (sp13)) :=
  have _h2147 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact928 : TopologyByExample.DSpace (sp13) :=
  propLogic36 _ _ fact117 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact929 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic35 _ _ fact119 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact930 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic35 _ _ fact121 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact931 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic84 _ _ fact123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic97 _ _ _ fact125 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact933 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic35 _ _ fact127 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact934 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic35 _ _ fact129 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact935 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic36 _ _ fact131 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact936 : CompactSpace (sp13) :=
  propLogic36 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact937 : LocallyCompactSpace (sp13) :=
  propLogic36 _ _ fact134 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact938 : ¬(PrespectralSpace (sp13)) :=
  propLogic35 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact939 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic35 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact940 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic35 _ _ fact140 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact941 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2176 : Nonempty (sp37) := condition113
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact942 : ¬(Finite (sp13)) :=
  propLogic35 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact943 : ¬(Countable (sp13)) :=
  propLogic35 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact944 : ¬(FirstCountableTopology (sp13)) :=
  propLogic35 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact945 : ¬(SecondCountableTopology (sp13)) :=
  propLogic35 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact946 : BaireSpace (sp13) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact947 : T0Space (sp13) :=
  propLogic36 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact948 : CompactSpace (sp54) :=
  propLogic59 _ _ _ Shared03.fact824 Shared03.fact605 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact949 : TopologyByExample.TDSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact963 Shared03.fact348 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact950 : T1Space (sp41) :=
  propLogic59 _ _ _ Shared02.fact962 Shared03.fact293 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition951 : Nonempty TopologyByExample.ThomasPlank := by
  have h2197 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h2197
private theorem fact952 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h2198 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic60 _ _ _ Shared03.fact412 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact953 : ¬(T2Space (sp41)) :=
  have _h2202 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact429 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact954 : TopologyByExample.DSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact981 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact955 : TopologyByExample.SoberSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact984 Shared03.fact646 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact956 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic2 _ _ fact955 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact957 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h2212 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact296 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact958 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h2216 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic80 _ _ _ _ _ Shared03.fact338 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact959 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h2220 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2221 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact302 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact960 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h2224 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2225 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact301 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact961 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact977 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact962 : ¬(CompactSpace (sp41)) :=
  have _h2230 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic58 _ _ _ Shared02.fact970 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact963 : LocallyCompactSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact975 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact964 : PrespectralSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact976 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact965 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h2238 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2239 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic57 _ _ _ _ _ Shared03.fact314 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact966 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h2242 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2243 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact335 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact967 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2246 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2247 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact294 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact968 : ¬(Finite (sp41)) :=
  have _h2250 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2251 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact324 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact969 : ¬(Countable (sp41)) :=
  have _h2254 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2255 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic61 _ _ _ Shared03.fact317 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact970 : ¬(FirstCountableTopology (sp41)) :=
  have _h2258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic32 _ _ Shared02.fact958 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact971 : ¬(SecondCountableTopology (sp41)) :=
  have _h2261 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic32 _ _ Shared02.fact983 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact972 : BaireSpace (sp41) :=
  have _h2264 : Nonempty TopologyByExample.ThomasPlank := condition951
  have _h2265 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic56 _ _ _ _ _ _ _ Shared02.fact967 Shared03.fact400 Shared03.fact647 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact973 : T0Space (sp41) :=
  propLogic59 _ _ _ Shared02.fact985 Shared03.fact352 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact974 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic66 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(T1Space (sp6)) :=
  propLogic69 _ _ _ Shared02.fact392 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(T2Space (sp6)) :=
  propLogic69 _ _ _ Shared02.fact394 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact379 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact395 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact388 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic69 _ _ _ Shared02.fact367 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact386 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact368 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact372 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared03.fact611 Shared02.fact377 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : CompactSpace (sp6) :=
  propLogic67 _ _ _ Shared03.fact605 Shared02.fact375 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : LocallyCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared03.fact596 Shared02.fact384 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact988 : PrespectralSpace (sp6) :=
  propLogic67 _ _ _ Shared03.fact595 Shared02.fact376 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact373 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact991 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact992 : ¬(Finite (sp6)) :=
  propLogic69 _ _ _ Shared02.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact993 : ¬(Countable (sp6)) :=
  propLogic69 _ _ _ Shared02.fact378 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact994 : ¬(FirstCountableTopology (sp6)) :=
  propLogic66 _ _ _ Shared02.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact995 : ¬(SecondCountableTopology (sp6)) :=
  propLogic69 _ _ _ Shared02.fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact996 : BaireSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact777 Shared02.fact371 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact997 : T0Space (sp6) :=
  propLogic67 _ _ _ Shared03.fact617 Shared02.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition998 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2318 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2318
private theorem fact999 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2319 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2320 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic40 _ _ _ Shared02.fact398 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2323 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2324 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic55 _ _ _ _ _ Shared02.fact587 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1001 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2327 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2328 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic40 _ _ _ Shared02.fact402 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2331 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2332 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic40 _ _ _ Shared02.fact401 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1003 : CompactSpace (sp49) :=
  propLogic49 _ _ _ Shared03.fact729 Shared03.fact605 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1004 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2337 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2338 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared03.fact746 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1005 : ¬(Finite (sp49)) :=
  have _h2341 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2342 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ Shared03.fact739 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1006 : ¬(Countable (sp49)) :=
  have _h2345 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  have _h2346 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic40 _ _ _ Shared03.fact860 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1007 : ¬(SecondCountableTopology (sp49)) :=
  have _h2349 : Nonempty TopologyByExample.PosetTwoZeros := condition998
  propLogic32 _ _ Shared02.fact502 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1008 : TopologyByExample.TDSpace (sp55) :=
  propLogic30 _ _ Shared02.fact963 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1009 : ¬(T1Space (sp55)) :=
  have _h2354 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1010 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2357 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1011 : ¬(T2Space (sp55)) :=
  have _h2360 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1012 : TopologyByExample.DSpace (sp55) :=
  propLogic30 _ _ Shared02.fact981 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1013 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ Shared02.fact961 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1014 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic2 _ _ fact1013 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1015 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic30 _ _ fact1014 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1016 : TopologyByExample.SoberSpace (sp55) :=
  propLogic30 _ _ Shared02.fact984 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1017 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic32 _ _ Shared02.fact959 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1018 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic98 _ _ _ Shared02.fact982 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1019 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic31 _ _ Shared02.fact965 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1020 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic31 _ _ Shared02.fact964 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1021 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic30 _ _ Shared02.fact977 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1022 : ¬(CompactSpace (sp55)) :=
  propLogic31 _ _ Shared02.fact970 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1023 : LocallyCompactSpace (sp55) :=
  propLogic30 _ _ Shared02.fact975 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1024 : PrespectralSpace (sp55) :=
  propLogic30 _ _ Shared02.fact976 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1025 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1026 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic30 _ _ fact1025 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ Shared02.fact970 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1028 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic31 _ _ fact1027 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1029 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2397 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1030 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ Shared02.fact983 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1031 : ¬(Finite (sp55)) :=
  propLogic31 _ _ fact1030 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1032 : ¬(Countable (sp55)) :=
  propLogic31 _ _ Shared02.fact980 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1033 : ¬(FirstCountableTopology (sp55)) :=
  propLogic31 _ _ Shared02.fact958 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1034 : ¬(SecondCountableTopology (sp55)) :=
  propLogic31 _ _ Shared02.fact983 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1035 : BaireSpace (sp55) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1036 : T0Space (sp55) :=
  propLogic30 _ _ Shared02.fact985 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1037 : TopologyByExample.TDSpace (sp56) :=
  propLogic30 _ _ Shared02.fact963 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1038 : ¬(T1Space (sp56)) :=
  have _h2416 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2419 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1040 : ¬(T2Space (sp56)) :=
  have _h2422 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1041 : TopologyByExample.DSpace (sp56) :=
  propLogic30 _ _ Shared02.fact981 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1042 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic30 _ _ fact1014 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1043 : TopologyByExample.SoberSpace (sp56) :=
  propLogic30 _ _ Shared02.fact984 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic31 _ _ Shared02.fact959 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic31 _ _ Shared02.fact982 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic31 _ _ Shared02.fact965 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic31 _ _ Shared02.fact964 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1048 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic30 _ _ Shared02.fact977 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1049 : CompactSpace (sp56) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1050 : LocallyCompactSpace (sp56) :=
  propLogic30 _ _ Shared02.fact975 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1051 : PrespectralSpace (sp56) :=
  propLogic30 _ _ Shared02.fact976 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1052 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic30 _ _ fact1025 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1053 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic31 _ _ fact1027 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1054 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2451 : Nonempty TopologyByExample.ThomasPlank := condition951
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1055 : ¬(Finite (sp56)) :=
  propLogic31 _ _ fact1030 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1056 : ¬(Countable (sp56)) :=
  propLogic31 _ _ Shared02.fact980 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1057 : ¬(FirstCountableTopology (sp56)) :=
  propLogic31 _ _ Shared02.fact958 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1058 : ¬(SecondCountableTopology (sp56)) :=
  propLogic31 _ _ Shared02.fact983 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1059 : BaireSpace (sp56) :=
  propLogic30 _ _ Shared02.fact967 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1060 : T0Space (sp56) :=
  propLogic30 _ _ Shared02.fact985 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1061 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic35 _ _ fact569 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1062 : ¬(T1Space (sp4)) :=
  have _h2468 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2471 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1064 : ¬(T2Space (sp4)) :=
  have _h2474 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1065 : TopologyByExample.DSpace (sp4) :=
  propLogic36 _ _ fact574 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1066 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic35 _ _ fact575 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1067 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic35 _ _ fact576 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1068 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic84 _ _ fact577 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact578 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic35 _ _ fact579 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic35 _ _ fact580 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1072 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic35 _ _ fact583 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1073 : ¬(CompactSpace (sp4)) :=
  propLogic35 _ _ fact585 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1074 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic35 _ _ fact587 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1075 : ¬(PrespectralSpace (sp4)) :=
  propLogic35 _ _ fact589 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1076 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic35 _ _ fact591 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1077 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic35 _ _ fact593 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1078 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2503 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1079 : ¬(Finite (sp4)) :=
  propLogic35 _ _ fact595 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1080 : ¬(Countable (sp4)) :=
  propLogic35 _ _ fact597 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1081 : FirstCountableTopology (sp4) :=
  propLogic36 _ _ fact599 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1082 : SecondCountableTopology (sp4) :=
  propLogic36 _ _ fact601 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1083 : BaireSpace (sp4) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1084 : T0Space (sp4) :=
  propLogic36 _ _ fact604 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1085 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic31 _ _ fact671 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact1086 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1085 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1087 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ fact688 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1087 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1089 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact1090 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h2530 : Nonempty (sp27) := condition673
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp27)))
private theorem fact1091 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic32 _ _ fact1090 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact1092 : ¬(T2Space (sp0)) :=
  propLogic20 _ _ _ fact1089 fact1091 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1093 : TopologyByExample.DSpace (sp0) :=
  propLogic30 _ _ fact677 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ fact678 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ fact679 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic32 _ _ fact680 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact681 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ fact682 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ fact683 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1100 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic31 _ _ fact684 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1101 : CompactSpace (sp0) :=
  propLogic30 _ _ fact685 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1102 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ fact686 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1103 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ fact687 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1104 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ fact689 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1105 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact1089 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1106 : ¬(IndiscreteTopology (sp0)) :=
  propLogic0 _ _ fact1104 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1107 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic16 _ _ _ fact1105 fact1106 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1108 : ¬(Finite (sp0)) :=
  propLogic31 _ _ fact691 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1109 : ¬(Countable (sp0)) :=
  propLogic31 _ _ fact692 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1110 : FirstCountableTopology (sp0) :=
  propLogic30 _ _ fact693 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1111 : SecondCountableTopology (sp0) :=
  propLogic30 _ _ fact694 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1112 : BaireSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1113 : T0Space (sp0) :=
  propLogic30 _ _ fact696 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1114 : TopologyByExample.TDSpace (sp7) :=
  propLogic36 _ _ fact698 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1115 : Nonempty (CofiniteTopology ℕ) := by
  have h2581 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2581
  have h2580 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2581
    exact (inferInstance))
  exact h2580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1116 : Nonempty (sp30) := by
  have h2582 : Nonempty (CofiniteTopology ℕ) := condition1115
  let : Nonempty (CofiniteTopology ℕ) := h2582
  have h2579 : Nonempty (sp30) := inferInstance
  exact h2579
private theorem fact1117 : ¬(T1Space (sp7)) :=
  have _h2583 : Nonempty (sp30) := condition1116
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2586 : Nonempty (sp30) := condition1116
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1119 : ¬(T2Space (sp7)) :=
  have _h2589 : Nonempty (sp30) := condition1116
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1120 : TopologyByExample.DSpace (sp7) :=
  propLogic36 _ _ fact704 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1121 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic35 _ _ fact705 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1122 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic35 _ _ fact706 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic84 _ _ fact707 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1124 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic97 _ _ _ fact708 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1125 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic35 _ _ fact709 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1126 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic35 _ _ fact710 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1127 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic35 _ _ fact712 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1128 : CompactSpace (sp7) :=
  propLogic36 _ _ fact714 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1129 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic35 _ _ fact716 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1130 : ¬(PrespectralSpace (sp7)) :=
  propLogic35 _ _ fact718 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1131 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic35 _ _ fact720 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic35 _ _ fact722 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2618 : Nonempty (sp30) := condition1116
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1134 : ¬(Finite (sp7)) :=
  propLogic35 _ _ fact724 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1135 : ¬(Countable (sp7)) :=
  propLogic35 _ _ fact726 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1136 : FirstCountableTopology (sp7) :=
  propLogic36 _ _ fact728 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1137 : SecondCountableTopology (sp7) :=
  propLogic36 _ _ fact730 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1138 : BaireSpace (sp7) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1139 : T0Space (sp7) :=
  propLogic36 _ _ fact733 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1140 : TopologyByExample.TDSpace (sp28) :=
  propLogic36 _ _ Shared01.fact678 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1141 : Nonempty (sp53) := by
  have h2636 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2636
  have h2637 : Nonempty TopologyByExample.NatUpperSpace := condition556
  let : Nonempty TopologyByExample.NatUpperSpace := h2637
  have h2635 : Nonempty (sp53) := inferInstance
  exact h2635
private theorem fact1142 : ¬(T1Space (sp28)) :=
  have _h2638 : Nonempty (sp53) := condition1141
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2641 : Nonempty (sp53) := condition1141
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1144 : ¬(T2Space (sp28)) :=
  have _h2644 : Nonempty (sp53) := condition1141
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1145 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact665 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1146 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact684 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact677 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic84 _ _ Shared01.fact645 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ Shared01.fact674 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact646 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact651 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1152 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic36 _ _ Shared01.fact659 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1153 : CompactSpace (sp28) :=
  propLogic36 _ _ Shared01.fact655 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1154 : LocallyCompactSpace (sp28) :=
  propLogic36 _ _ Shared01.fact672 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1155 : ¬(PrespectralSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact656 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1156 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic35 _ _ Shared01.fact653 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic35 _ _ fact557 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1158 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2673 : Nonempty (sp53) := condition1141
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1159 : ¬(Finite (sp28)) :=
  propLogic35 _ _ fact561 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1160 : ¬(Countable (sp28)) :=
  propLogic35 _ _ Shared01.fact664 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1161 : FirstCountableTopology (sp28) :=
  propLogic36 _ _ Shared01.fact668 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1162 : SecondCountableTopology (sp28) :=
  propLogic36 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1163 : BaireSpace (sp28) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1164 : T0Space (sp28) :=
  propLogic36 _ _ Shared01.fact680 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic35 _ _ fact801 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1166 : Nonempty (sp31) := by
  have h2691 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2691
  have h2690 : Nonempty (sp31) := inferInstance
  exact h2690
private theorem fact1167 : ¬(T1Space (sp8)) :=
  have _h2692 : Nonempty (sp31) := condition1166
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1168 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2695 : Nonempty (sp31) := condition1166
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1169 : ¬(T2Space (sp8)) :=
  have _h2698 : Nonempty (sp31) := condition1166
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1170 : TopologyByExample.DSpace (sp8) :=
  propLogic36 _ _ fact805 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1171 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic35 _ _ fact806 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1172 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic35 _ _ fact807 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1173 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic84 _ _ fact808 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1174 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact809 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1175 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic35 _ _ fact810 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1176 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic35 _ _ fact811 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1177 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic36 _ _ fact812 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1178 : CompactSpace (sp8) :=
  propLogic36 _ _ fact813 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1179 : LocallyCompactSpace (sp8) :=
  propLogic36 _ _ fact814 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1180 : ¬(PrespectralSpace (sp8)) :=
  propLogic35 _ _ fact815 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1181 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic35 _ _ fact816 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1182 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic35 _ _ fact817 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1183 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2727 : Nonempty (sp31) := condition1166
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1184 : ¬(Finite (sp8)) :=
  propLogic35 _ _ fact819 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1185 : ¬(Countable (sp8)) :=
  propLogic35 _ _ fact820 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1186 : FirstCountableTopology (sp8) :=
  propLogic36 _ _ fact821 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1187 : SecondCountableTopology (sp8) :=
  propLogic36 _ _ fact822 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1188 : BaireSpace (sp8) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1189 : T0Space (sp8) :=
  propLogic36 _ _ fact824 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1190 : TopologyByExample.TDSpace (sp57) :=
  propLogic30 _ _ Shared03.fact818 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1191 : ¬(T1Space (sp57)) :=
  have _h2744 : Nonempty TopologyByExample.Telophase := condition7
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1192 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2747 : Nonempty TopologyByExample.Telophase := condition7
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1193 : ¬(T2Space (sp57)) :=
  have _h2750 : Nonempty TopologyByExample.Telophase := condition7
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1194 : TopologyByExample.DSpace (sp57) :=
  propLogic30 _ _ Shared03.fact833 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1195 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic30 _ _ Shared01.fact1065 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1196 : TopologyByExample.SoberSpace (sp57) :=
  propLogic30 _ _ Shared03.fact848 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1197 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ Shared03.fact819 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1198 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic31 _ _ Shared03.fact845 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1199 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact807 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1200 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact820 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1201 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic30 _ _ Shared03.fact830 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1202 : CompactSpace (sp57) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1203 : LocallyCompactSpace (sp57) :=
  propLogic30 _ _ Shared03.fact829 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1204 : ¬(PrespectralSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact806 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1205 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact822 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1206 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic31 _ _ Shared01.fact1062 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1207 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2779 : Nonempty TopologyByExample.Telophase := condition7
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1208 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic38 _ _ _ Shared01.fact660 Shared01.fact662 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1209 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic15 _ _ _ Shared03.fact851 fact1208 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1210 : ¬(Finite (sp57)) :=
  propLogic31 _ _ fact1209 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1211 : ¬(Countable (sp57)) :=
  propLogic31 _ _ Shared01.fact663 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1212 : FirstCountableTopology (sp57) :=
  propLogic30 _ _ Shared03.fact836 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1213 : SecondCountableTopology (sp57) :=
  propLogic30 _ _ Shared03.fact835 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1214 : BaireSpace (sp57) :=
  propLogic30 _ _ Shared03.fact809 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1215 : T0Space (sp57) :=
  propLogic30 _ _ Shared03.fact851 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1216 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic134 _ _ Shared03.fact679 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
private theorem fact1217 : T0Space (sp65) :=
  propLogic26 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
private theorem fact1218 : SecondCountableTopology (sp65) :=
  propLogic1 _ _ Shared01.fact767 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
private theorem fact1219 : ¬(Countable (sp65)) := TopologyByExample.SmythPowerdomain.not_countable
private theorem fact1220 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic83 _ _ _ _ fact1217 fact1218 fact1219 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (sp65)))
private theorem fact1221 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic20 _ _ _ fact1216 fact1220 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact1222 : ¬(T1Space (sp65)) :=
  propLogic3 _ _ fact1221 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact1223 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp65)) :=
  propLogic3 _ _ fact1222 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp65)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic0 _ _ fact1223 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp65)))
private theorem fact1225 : ¬(T2Space (sp65)) :=
  propLogic3 _ _ fact1222 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp65)))
private theorem fact1226 : TopologyByExample.SoberSpace (sp65) :=
  propLogic102 _ _ _ Shared03.fact680 Shared01.fact759 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic2 _ _ fact1226 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp65)))
private theorem fact1228 : TopologyByExample.DSpace (sp65) :=
  propLogic49 _ _ _ fact1217 fact1227 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (sp65)))
private theorem fact1229 : ¬(TopologyByExample.CoreCompactSpace (sp65)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
private theorem fact1230 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic3 _ _ fact1229 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp65)))
private theorem fact1231 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic0 _ _ fact1230 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp65)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact1231 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact1233 : ¬(CompactSpace (sp65)) := TopologyByExample.SmythPowerdomain.not_compactSpace
private theorem fact1234 : ¬(PrespectralSpace (sp65)) :=
  propLogic0 _ _ fact1230 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact1235 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic76 _ _ Shared03.fact680 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic3 _ _ fact1233 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp65)))
private theorem fact1237 : ¬(TotallySeparatedSpace (sp65)) :=
  propLogic3 _ _ fact1225 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp65)))
private theorem fact1238 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic5 _ _ _ fact1217 fact1237 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp65)))
private theorem fact1239 : ¬(Finite (sp65)) :=
  propLogic3 _ _ fact1233 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (sp65)))
private theorem fact1240 : FirstCountableTopology (sp65) :=
  propLogic1 _ _ fact1218 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp65)))
private theorem fact1241 : ¬(BaireSpace (sp65)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
private theorem fact1242 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic31 _ _ fact1221 («conditional_rule.closed-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1243 : Nonempty (sp65) := by
  have h2844 : Nonempty (sp65) := inferInstance
  exact h2844
private theorem fact1244 : ¬(T1Space (sp44)) :=
  have _h2845 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2848 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1246 : ¬(T2Space (sp44)) :=
  have _h2851 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1247 : TopologyByExample.DSpace (sp44) :=
  propLogic30 _ _ fact1228 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1248 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic30 _ _ fact1227 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1249 : TopologyByExample.SoberSpace (sp44) :=
  propLogic30 _ _ fact1226 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic32 _ _ fact1220 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1251 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic73 _ _ _ fact1216 fact1228 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ fact1232 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ fact1231 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1254 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic31 _ _ fact1229 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1255 : ¬(CompactSpace (sp44)) :=
  propLogic31 _ _ fact1233 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1256 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic31 _ _ fact1230 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1257 : ¬(PrespectralSpace (sp44)) :=
  propLogic31 _ _ fact1234 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic30 _ _ fact1235 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic31 _ _ fact1236 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2880 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1261 : ¬(Finite (sp44)) :=
  propLogic31 _ _ fact1239 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1262 : ¬(Countable (sp44)) :=
  propLogic31 _ _ fact1219 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1263 : FirstCountableTopology (sp44) :=
  propLogic30 _ _ fact1240 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1264 : SecondCountableTopology (sp44) :=
  propLogic30 _ _ fact1218 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1265 : BaireSpace (sp44) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1266 : T0Space (sp44) :=
  propLogic30 _ _ fact1217 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1267 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic31 _ _ fact1221 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact1268 : ¬(T1Space (sp47)) :=
  have _h2897 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1269 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2900 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1270 : ¬(T2Space (sp47)) :=
  have _h2903 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1271 : TopologyByExample.DSpace (sp47) :=
  propLogic30 _ _ fact1228 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1272 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic30 _ _ fact1227 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1273 : TopologyByExample.SoberSpace (sp47) :=
  propLogic30 _ _ fact1226 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1274 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic31 _ _ fact1220 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1275 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic30 _ _ fact1216 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1276 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ fact1232 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1277 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic31 _ _ fact1231 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1278 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic31 _ _ fact1229 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1279 : CompactSpace (sp47) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1280 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic31 _ _ fact1230 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1281 : ¬(PrespectralSpace (sp47)) :=
  propLogic31 _ _ fact1234 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1282 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic30 _ _ fact1235 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic31 _ _ fact1236 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2932 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1285 : ¬(Finite (sp47)) :=
  propLogic31 _ _ fact1239 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1286 : ¬(Countable (sp47)) :=
  propLogic31 _ _ fact1219 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1287 : FirstCountableTopology (sp47) :=
  propLogic30 _ _ fact1240 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1288 : SecondCountableTopology (sp47) :=
  propLogic30 _ _ fact1218 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1289 : ¬(BaireSpace (sp47)) :=
  propLogic31 _ _ fact1241 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1290 : T0Space (sp47) :=
  propLogic30 _ _ fact1217 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1291 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic31 _ _ fact1267 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1292 : ¬(T1Space (sp21)) :=
  propLogic3 _ _ fact1291 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp21)))
private theorem fact1293 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp21)) :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp21)))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1293 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp21)))
private theorem fact1295 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1296 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have _h2959 : Nonempty (sp65) := condition1243
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1297 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic32 _ _ fact1296 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1298 : ¬(T2Space (sp21)) :=
  propLogic20 _ _ _ fact1295 fact1297 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1299 : TopologyByExample.DSpace (sp21) :=
  propLogic30 _ _ fact1271 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1300 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic30 _ _ fact1272 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1301 : TopologyByExample.SoberSpace (sp21) :=
  propLogic30 _ _ fact1273 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1302 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic32 _ _ fact1274 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1303 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic73 _ _ _ fact1275 fact1271 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1304 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact1276 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1305 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact1277 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1306 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic31 _ _ fact1278 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1307 : CompactSpace (sp21) :=
  propLogic30 _ _ fact1279 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1308 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic31 _ _ fact1280 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1309 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ fact1281 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1310 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic30 _ _ fact1282 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1311 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact1283 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1312 : PreconnectedSpace (sp21) :=
  propLogic1 _ _ fact1295 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1313 : ¬(IndiscreteTopology (sp21)) :=
  propLogic0 _ _ fact1311 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp21)))
private theorem fact1314 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic16 _ _ _ fact1312 fact1313 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1315 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact1285 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1316 : ¬(Countable (sp21)) :=
  propLogic31 _ _ fact1286 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1317 : FirstCountableTopology (sp21) :=
  propLogic30 _ _ fact1287 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1318 : SecondCountableTopology (sp21) :=
  propLogic30 _ _ fact1288 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1319 : BaireSpace (sp21) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1320 : T0Space (sp21) :=
  propLogic30 _ _ fact1290 («conditional_rule.closed-extension-t0» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1321 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3011 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3012 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3011
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3012
  have h3010 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3011
    let h_nonempty := h3012
    exact (inferInstance))
  exact h3010
private theorem fact1322 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3009 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3013 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic61 _ _ _ Shared02.fact35 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1323 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3016 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3016
  have h3017 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3017
  have h3015 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3015
private theorem fact1324 : ¬(TopologyByExample.TDSpace (sp3)) :=
  have _h3018 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3019 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1322 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1325 : ¬(T1Space (sp3)) :=
  have _h3022 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3023 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared03.fact573 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1326 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3026 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3027 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic54 _ _ _ Shared02.fact207 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1327 : ¬(T2Space (sp3)) :=
  have _h3030 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3031 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared02.fact214 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1328 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3035 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3036 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic61 _ _ _ Shared02.fact17 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1329 : ¬(TopologyByExample.DSpace (sp3)) :=
  have _h3038 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3039 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1328 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3043 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3044 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic62 _ _ _ _ _ Shared02.fact612 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1331 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  have _h3046 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic51 _ _ _ _ _ fact1330 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1332 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3051 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3052 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic58 _ _ _ Shared02.fact618 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1333 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  have _h3054 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1332 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1334 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3059 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3060 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic58 _ _ _ Shared02.fact650 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp3)) :=
  have _h3062 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3063 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1334 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1336 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3067 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3068 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic62 _ _ _ _ _ Shared02.fact677 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1337 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  have _h3070 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3071 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic51 _ _ _ _ _ fact1336 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1338 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3075 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3076 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic58 _ _ _ Shared02.fact654 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp3)) :=
  have _h3078 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3079 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1338 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1340 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3083 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3084 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic58 _ _ _ Shared02.fact653 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1341 : ¬(TopologyByExample.CSpace (sp3)) :=
  have _h3086 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1340 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1342 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic59 _ _ _ Shared02.fact605 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1343 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic49 _ _ _ fact1342 Shared03.fact461 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1344 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic59 _ _ _ Shared02.fact626 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1345 : CompactSpace (sp3) :=
  propLogic49 _ _ _ fact1344 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1346 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic59 _ _ _ Shared02.fact604 Shared02.fact12 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1347 : LocallyCompactSpace (sp3) :=
  propLogic49 _ _ _ fact1346 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1348 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3103 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3104 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic61 _ _ _ Shared02.fact0 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1349 : ¬(PrespectralSpace (sp3)) :=
  have _h3106 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3107 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1348 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1350 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  have _h3110 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3111 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic48 _ _ _ _ _ Shared03.fact450 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  have _h3114 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3115 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared03.fact479 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3118 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3119 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared02.fact217 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1353 : ¬(Finite (sp3)) :=
  have _h3122 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3123 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared02.fact205 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1354 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic59 _ _ _ Shared02.fact627 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1355 : Countable (sp3) :=
  propLogic49 _ _ _ fact1354 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1356 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3131 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic32 _ _ Shared02.fact610 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1357 : ¬(FirstCountableTopology (sp3)) :=
  have _h3133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic32 _ _ fact1356 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1358 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3137 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic32 _ _ Shared02.fact616 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1359 : ¬(SecondCountableTopology (sp3)) :=
  have _h3139 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic32 _ _ fact1358 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1360 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3143 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h3144 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic79 _ _ _ _ _ _ _ Shared02.fact597 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1361 : ¬(BaireSpace (sp3)) :=
  have _h3146 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1323
  have _h3147 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic47 _ _ _ _ _ _ _ fact1360 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1362 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic59 _ _ _ Shared02.fact622 Shared02.fact19 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1363 : T0Space (sp3) :=
  propLogic49 _ _ _ fact1362 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1364 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3155 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3156 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic40 _ _ _ Shared02.fact35 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1365 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3159 : Nonempty (CofiniteTopology ℕ) := condition1115
  let : Nonempty (CofiniteTopology ℕ) := h3159
  have h3160 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3160
  have h3158 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3158
private theorem fact1366 : ¬(TopologyByExample.TDSpace (sp18)) :=
  have _h3161 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3162 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1364 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1367 : ¬(T1Space (sp18)) :=
  have _h3165 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3166 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared03.fact573 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1368 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3169 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3170 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic54 _ _ _ Shared02.fact207 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1369 : ¬(T2Space (sp18)) :=
  have _h3173 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3174 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared02.fact214 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1370 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3178 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3179 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic40 _ _ _ Shared02.fact17 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1371 : ¬(TopologyByExample.DSpace (sp18)) :=
  have _h3181 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3182 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1370 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3186 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3187 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic51 _ _ _ _ _ Shared03.fact343 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1373 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  have _h3189 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic51 _ _ _ _ _ fact1372 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1374 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3194 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3195 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1375 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  have _h3197 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1374 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1376 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3202 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3203 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic41 _ _ _ Shared03.fact538 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp18)) :=
  have _h3205 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3206 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1376 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3210 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3211 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic51 _ _ _ _ _ Shared03.fact566 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1379 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  have _h3213 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3214 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic51 _ _ _ _ _ fact1378 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1380 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3218 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3219 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic41 _ _ _ Shared03.fact541 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp18)) :=
  have _h3221 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3222 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1380 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3226 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3227 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic41 _ _ _ Shared03.fact540 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp18)) :=
  have _h3229 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3230 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1382 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact552 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic49 _ _ _ fact1384 Shared03.fact461 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1386 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact546 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1387 : CompactSpace (sp18) :=
  propLogic49 _ _ _ fact1386 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1388 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact551 Shared02.fact12 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1389 : LocallyCompactSpace (sp18) :=
  propLogic49 _ _ _ fact1388 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1390 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3246 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3247 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic40 _ _ _ Shared02.fact0 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1391 : ¬(PrespectralSpace (sp18)) :=
  have _h3249 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3250 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic41 _ _ _ fact1390 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1392 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  have _h3253 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3254 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic48 _ _ _ _ _ Shared03.fact450 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  have _h3257 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared03.fact479 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3261 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3262 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared02.fact217 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1395 : ¬(Finite (sp18)) :=
  have _h3265 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic40 _ _ _ Shared02.fact205 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1396 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact305 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1397 : Countable (sp18) :=
  propLogic49 _ _ _ fact1396 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1398 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact328 Shared02.fact24 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1399 : FirstCountableTopology (sp18) :=
  propLogic49 _ _ _ fact1398 Shared03.fact472 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1400 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact327 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1401 : SecondCountableTopology (sp18) :=
  propLogic49 _ _ _ fact1400 Shared03.fact568 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1402 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3282 : Nonempty (CofiniteTopology ℕ) := condition1115
  have _h3283 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1321
  propLogic47 _ _ _ _ _ _ _ Shared03.fact309 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1403 : ¬(BaireSpace (sp18)) :=
  have _h3285 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1365
  have _h3286 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic47 _ _ _ _ _ _ _ fact1402 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1404 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic49 _ _ _ Shared03.fact351 Shared02.fact19 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1405 : T0Space (sp18) :=
  propLogic49 _ _ _ fact1404 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1406 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1407 : ¬(T1Space (sp17)) :=
  propLogic41 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1409 : ¬(T2Space (sp17)) :=
  propLogic41 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1410 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1411 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1412 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1413 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic41 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1414 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic40 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic40 _ _ _ Shared02.fact697 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1417 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic42 _ _ _ Shared02.fact14 Shared02.fact665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1418 : CompactSpace (sp17) :=
  propLogic42 _ _ _ Shared02.fact9 Shared02.fact660 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1419 : LocallyCompactSpace (sp17) :=
  propLogic42 _ _ _ Shared02.fact28 Shared02.fact664 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1420 : ¬(PrespectralSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact10 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1421 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic40 _ _ _ Shared02.fact658 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic41 _ _ _ Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1424 : ¬(Finite (sp17)) :=
  propLogic41 _ _ _ Shared02.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1425 : Countable (sp17) :=
  propLogic42 _ _ _ Shared02.fact16 Shared02.fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1426 : FirstCountableTopology (sp17) :=
  propLogic42 _ _ _ Shared02.fact25 Shared02.fact717 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1427 : SecondCountableTopology (sp17) :=
  propLogic42 _ _ _ Shared02.fact31 Shared02.fact667 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1428 : BaireSpace (sp17) :=
  propLogic42 _ _ _ Shared02.fact5 Shared02.fact700 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1429 : T0Space (sp17) :=
  propLogic42 _ _ _ Shared02.fact37 Shared02.fact683 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1430 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact35 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1431 : ¬(T1Space (sp35)) :=
  propLogic61 _ _ _ Shared02.fact734 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1432 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact613 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1433 : ¬(T2Space (sp35)) :=
  propLogic58 _ _ _ Shared02.fact629 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1434 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact17 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1435 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact612 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1436 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact618 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1437 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic58 _ _ _ Shared02.fact650 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1438 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact677 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1439 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact654 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1440 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact653 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1441 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic65 _ _ _ Shared02.fact605 Shared02.fact13 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1442 : CompactSpace (sp35) :=
  propLogic65 _ _ _ Shared02.fact626 Shared02.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1443 : LocallyCompactSpace (sp35) :=
  propLogic65 _ _ _ Shared02.fact604 Shared02.fact12 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1444 : ¬(PrespectralSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact0 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1445 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic65 _ _ _ Shared00.fact6 Shared02.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1446 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact29 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1447 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact633 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1448 : ¬(Finite (sp35)) :=
  propLogic58 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1449 : Countable (sp35) :=
  propLogic65 _ _ _ Shared02.fact627 Shared02.fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1450 : ¬(FirstCountableTopology (sp35)) :=
  propLogic58 _ _ _ Shared02.fact610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1451 : ¬(SecondCountableTopology (sp35)) :=
  propLogic58 _ _ _ Shared02.fact616 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1452 : ¬(BaireSpace (sp35)) :=
  propLogic58 _ _ _ Shared02.fact597 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1453 : T0Space (sp35) :=
  propLogic65 _ _ _ Shared02.fact622 Shared02.fact19 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1454 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic40 _ _ _ Shared02.fact35 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1455 : ¬(T1Space (sp58)) :=
  propLogic40 _ _ _ Shared02.fact734 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact562 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1457 : ¬(T2Space (sp58)) :=
  propLogic41 _ _ _ Shared03.fact575 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1458 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic40 _ _ _ Shared02.fact17 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact343 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic41 _ _ _ Shared03.fact538 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact566 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact541 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact540 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1465 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic42 _ _ _ Shared03.fact552 Shared02.fact13 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1466 : CompactSpace (sp58) :=
  propLogic42 _ _ _ Shared03.fact546 Shared02.fact8 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1467 : LocallyCompactSpace (sp58) :=
  propLogic42 _ _ _ Shared03.fact551 Shared02.fact12 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1468 : ¬(PrespectralSpace (sp58)) :=
  propLogic40 _ _ _ Shared02.fact0 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1469 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic42 _ _ _ Shared01.fact158 Shared02.fact6 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic40 _ _ _ Shared02.fact29 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1472 : ¬(Finite (sp58)) :=
  propLogic41 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1473 : Countable (sp58) :=
  propLogic42 _ _ _ Shared03.fact305 Shared02.fact15 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1474 : FirstCountableTopology (sp58) :=
  propLogic42 _ _ _ Shared03.fact328 Shared02.fact24 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1475 : SecondCountableTopology (sp58) :=
  propLogic42 _ _ _ Shared03.fact327 Shared02.fact23 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1476 : ¬(BaireSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact309 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1477 : T0Space (sp58) :=
  propLogic42 _ _ _ Shared03.fact351 Shared02.fact19 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1478 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic61 _ _ _ Shared02.fact35 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1479 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic41 _ _ _ fact1478 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1480 : ¬(T1Space (sp9)) :=
  propLogic40 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1481 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic40 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1482 : ¬(T2Space (sp9)) :=
  propLogic40 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1483 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact407 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1484 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact421 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1485 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1486 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic61 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1487 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic41 _ _ _ fact1486 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1488 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic58 _ _ _ Shared01.fact136 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1489 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic41 _ _ _ fact1488 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1490 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic61 _ _ _ Shared02.fact1 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic41 _ _ _ fact1490 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1492 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact115 Shared02.fact11 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1493 : TopologyByExample.CSpace (sp9) :=
  propLogic42 _ _ _ fact1492 Shared03.fact1001 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1494 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact126 Shared02.fact13 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1495 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic42 _ _ _ fact1494 Shared03.fact404 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1496 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact117 Shared02.fact8 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1497 : CompactSpace (sp9) :=
  propLogic42 _ _ _ fact1496 Shared03.fact395 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1498 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact125 Shared02.fact12 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1499 : LocallyCompactSpace (sp9) :=
  propLogic42 _ _ _ fact1498 Shared03.fact403 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1500 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic61 _ _ _ Shared02.fact0 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1501 : ¬(PrespectralSpace (sp9)) :=
  propLogic41 _ _ _ fact1500 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1502 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact116 Shared02.fact6 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1503 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic42 _ _ _ fact1502 Shared03.fact1003 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1504 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic58 _ _ _ Shared01.fact121 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1505 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ _ fact1504 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1506 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic40 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1507 : ¬(Finite (sp9)) :=
  propLogic40 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1508 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact129 Shared02.fact15 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1509 : Countable (sp9) :=
  propLogic42 _ _ _ fact1508 Shared03.fact417 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1510 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact133 Shared02.fact24 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1511 : FirstCountableTopology (sp9) :=
  propLogic42 _ _ _ fact1510 Shared03.fact410 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1512 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact128 Shared02.fact23 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1513 : SecondCountableTopology (sp9) :=
  propLogic42 _ _ _ fact1512 Shared03.fact418 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1514 : ¬(BaireSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact389 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1515 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ Shared01.fact127 Shared02.fact19 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1516 : T0Space (sp9) :=
  propLogic42 _ _ _ fact1515 Shared03.fact420 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1517 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1518 : ¬(T1Space (sp11)) :=
  propLogic58 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1519 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1520 : ¬(T2Space (sp11)) :=
  propLogic58 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1521 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1522 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1523 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1524 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic58 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1525 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact136 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1526 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1527 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic36 _ _ Shared02.fact11 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1528 : TopologyByExample.CSpace (sp11) :=
  propLogic65 _ _ _ fact1527 Shared01.fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1529 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact14 Shared01.fact126 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1530 : CompactSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact9 Shared01.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1531 : LocallyCompactSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact28 Shared01.fact125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1532 : ¬(PrespectralSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact10 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1533 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact7 Shared01.fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1534 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic58 _ _ _ Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1536 : ¬(Finite (sp11)) :=
  propLogic58 _ _ _ Shared02.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1537 : Countable (sp11) :=
  propLogic65 _ _ _ Shared02.fact16 Shared01.fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1538 : FirstCountableTopology (sp11) :=
  propLogic65 _ _ _ Shared02.fact25 Shared01.fact133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1539 : SecondCountableTopology (sp11) :=
  propLogic65 _ _ _ Shared02.fact31 Shared01.fact128 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1540 : BaireSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact5 Shared01.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1541 : T0Space (sp11) :=
  propLogic65 _ _ _ Shared02.fact37 Shared01.fact127 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic40 _ _ _ fact1221 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1543 : ¬(T1Space (sp33)) :=
  propLogic41 _ _ _ Shared02.fact265 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1544 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact259 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1545 : ¬(T2Space (sp33)) :=
  propLogic41 _ _ _ Shared02.fact266 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1546 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact256 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1547 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact263 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1548 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact264 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1549 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic40 _ _ _ fact1220 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1550 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic42 _ _ _ Shared02.fact260 fact1216 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1551 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ _ fact1232 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1552 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic40 _ _ _ fact1231 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1553 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic40 _ _ _ fact1229 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1554 : ¬(CompactSpace (sp33)) :=
  propLogic40 _ _ _ fact1233 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1555 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic40 _ _ _ fact1230 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1556 : ¬(PrespectralSpace (sp33)) :=
  propLogic40 _ _ _ fact1234 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1557 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic42 _ _ _ Shared02.fact254 fact1235 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1558 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ _ fact1236 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact268 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1560 : ¬(Finite (sp33)) :=
  propLogic41 _ _ _ Shared02.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1561 : ¬(Countable (sp33)) :=
  propLogic41 _ _ _ Shared02.fact255 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1562 : FirstCountableTopology (sp33) :=
  propLogic42 _ _ _ Shared02.fact258 fact1240 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1563 : ¬(SecondCountableTopology (sp33)) :=
  propLogic41 _ _ _ Shared02.fact262 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1564 : ¬(BaireSpace (sp33)) :=
  propLogic40 _ _ _ fact1241 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1565 : T0Space (sp33) :=
  propLogic42 _ _ _ Shared02.fact261 fact1217 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp65)))
private theorem fact1566 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic40 _ _ _ fact1221 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1567 : ¬(T1Space (sp36)) :=
  propLogic41 _ _ _ Shared03.fact289 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1568 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact282 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1569 : ¬(T2Space (sp36)) :=
  propLogic41 _ _ _ Shared03.fact290 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1570 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact279 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1571 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact286 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1572 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact287 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1573 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic40 _ _ _ fact1220 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1574 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic42 _ _ _ Shared03.fact283 fact1216 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1575 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic40 _ _ _ fact1232 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1576 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic40 _ _ _ fact1231 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1577 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic40 _ _ _ fact1229 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1578 : ¬(CompactSpace (sp36)) :=
  propLogic40 _ _ _ fact1233 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1579 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic40 _ _ _ fact1230 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1580 : ¬(PrespectralSpace (sp36)) :=
  propLogic40 _ _ _ fact1234 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1581 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic42 _ _ _ Shared03.fact273 fact1235 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1582 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic40 _ _ _ fact1236 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1583 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact292 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1584 : ¬(Finite (sp36)) :=
  propLogic41 _ _ _ Shared03.fact280 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1585 : ¬(Countable (sp36)) :=
  propLogic40 _ _ _ fact1219 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1586 : FirstCountableTopology (sp36) :=
  propLogic42 _ _ _ Shared03.fact281 fact1240 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1587 : SecondCountableTopology (sp36) :=
  propLogic42 _ _ _ Shared03.fact284 fact1218 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1588 : ¬(BaireSpace (sp36)) :=
  propLogic40 _ _ _ fact1241 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
private theorem fact1589 : T0Space (sp36) :=
  propLogic42 _ _ _ Shared03.fact285 fact1217 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp65)))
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
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact591, Shared02.fact593, Shared02.fact585, Shared02.fact594, Shared02.fact582, Shared02.fact595, Shared02.fact590, Shared02.fact572, Shared02.fact588, Shared02.fact573, Shared02.fact575, Shared02.fact580, Shared02.fact578, Shared02.fact586, Shared02.fact579, Shared02.fact577, Shared02.fact576, Shared02.fact596, Shared02.fact583, Shared02.fact581, Shared02.fact584, Shared02.fact589, Shared02.fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared02.fact591) (dec_false Shared02.fact593) (dec_false Shared02.fact585) (dec_false Shared02.fact594) (dec_false Shared02.fact582) (dec_false Shared02.fact595) (dec_false Shared02.fact590) (dec_false Shared02.fact572) (dec_false Shared02.fact588) (dec_false Shared02.fact573) (dec_false Shared02.fact575) (dec_true Shared02.fact580) (dec_true Shared02.fact578) (dec_true Shared02.fact586) (dec_true Shared02.fact579) (dec_true Shared02.fact577) (dec_true Shared02.fact576) (dec_false Shared02.fact596) (dec_false Shared02.fact583) (dec_false Shared02.fact581) (dec_false Shared02.fact584) (dec_false Shared02.fact589) (dec_false Shared02.fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact592, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact505, Shared02.fact508, Shared02.fact499, Shared02.fact510, Shared02.fact492, Shared02.fact511, Shared02.fact504, Shared02.fact480, Shared02.fact501, Shared02.fact481, Shared02.fact483, Shared02.fact488, Shared02.fact486, Shared02.fact500, Shared02.fact487, Shared02.fact485, Shared02.fact484, Shared02.fact514, Shared02.fact496, Shared02.fact490, Shared02.fact497, Shared02.fact503, Shared02.fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared02.fact505) (dec_false Shared02.fact508) (dec_false Shared02.fact499) (dec_false Shared02.fact510) (dec_true Shared02.fact492) (dec_false Shared02.fact511) (dec_false Shared02.fact504) (dec_false Shared02.fact480) (dec_false Shared02.fact501) (dec_false Shared02.fact481) (dec_false Shared02.fact483) (dec_true Shared02.fact488) (dec_true Shared02.fact486) (dec_true Shared02.fact500) (dec_true Shared02.fact487) (dec_true Shared02.fact485) (dec_true Shared02.fact484) (dec_false Shared02.fact514) (dec_false Shared02.fact496) (dec_false Shared02.fact490) (dec_false Shared02.fact497) (dec_false Shared02.fact503) (dec_false Shared02.fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact506, realises124⟩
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
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact558, fact560, fact562, fact563, fact564, fact566, fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_true fact566) (dec_false fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact568, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact569, fact570, fact571, fact572, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact583, fact585, fact587, fact589, fact591, fact593, fact594, fact595, fact597, fact599, fact601, fact602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact597) (dec_true fact599) (dec_true fact601) (dec_false fact602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact604, realises325⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact622, fact624, fact626, fact628, fact629, fact630, fact631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_false fact631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact632, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact633, fact634, fact635, fact636, fact573, fact638, fact637, fact639, fact640, fact641, fact642, fact582, fact584, fact586, fact588, fact590, fact592, fact643, fact644, fact596, fact598, fact600, fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_true fact573) (dec_true fact638) (dec_true fact637) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_false fact643) (dec_false fact644) (dec_false fact596) (dec_true fact598) (dec_true fact600) (dec_false fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact603, realises330⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact646, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact646) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_true fact668) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact670, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact671, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact671) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_false fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact696, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact698, fact700, fact701, fact702, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact712, fact714, fact716, fact718, fact720, fact722, fact723, fact724, fact726, fact728, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact698) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact712) (dec_true fact714) (dec_false fact716) (dec_false fact718) (dec_false fact720) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact726) (dec_true fact728) (dec_true fact730) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact733, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact734, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact734) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_true fact756) (dec_false fact757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact758, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact697, fact699, fact759, fact760, fact703, fact761, fact762, fact763, fact764, fact765, fact766, fact711, fact713, fact715, fact717, fact719, fact721, fact767, fact768, fact725, fact727, fact729, fact769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact697) (dec_false fact699) (dec_false fact759) (dec_false fact760) (dec_true fact703) (dec_true fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact711) (dec_true fact713) (dec_false fact715) (dec_false fact717) (dec_false fact719) (dec_false fact721) (dec_false fact767) (dec_false fact768) (dec_false fact725) (dec_true fact727) (dec_true fact729) (dec_false fact769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact732, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact329, Shared01.fact637, Shared01.fact624, Shared01.fact638, Shared02.fact302, Shared02.fact334, Shared02.fact326, Shared02.fact275, Shared02.fact319, Shared02.fact279, Shared02.fact281, Shared02.fact296, Shared01.fact610, Shared02.fact313, Shared02.fact288, Shared02.fact284, Shared02.fact316, Shared01.fact640, Shared02.fact305, Shared02.fact299, Shared02.fact311, Shared02.fact321, Shared01.fact606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared02.fact329) (dec_false Shared01.fact637) (dec_false Shared01.fact624) (dec_false Shared01.fact638) (dec_false Shared02.fact302) (dec_false Shared02.fact334) (dec_false Shared02.fact326) (dec_false Shared02.fact275) (dec_false Shared02.fact319) (dec_false Shared02.fact279) (dec_false Shared02.fact281) (dec_true Shared02.fact296) (dec_false Shared01.fact610) (dec_true Shared02.fact313) (dec_false Shared02.fact288) (dec_false Shared02.fact284) (dec_false Shared02.fact316) (dec_false Shared01.fact640) (dec_false Shared02.fact305) (dec_false Shared02.fact299) (dec_true Shared02.fact311) (dec_true Shared02.fact321) (dec_false Shared01.fact606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact332, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_false fact779) (dec_true fact780) (dec_true fact781) (dec_false fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact793, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact330, fact796, fact797, fact798, Shared02.fact303, Shared02.fact335, Shared02.fact327, Shared02.fact276, Shared02.fact320, Shared02.fact280, Shared02.fact282, Shared02.fact297, Shared02.fact286, Shared02.fact314, Shared02.fact289, Shared02.fact285, Shared02.fact317, fact799, Shared02.fact306, Shared02.fact300, Shared02.fact312, Shared02.fact322, fact800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false Shared02.fact330) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false Shared02.fact303) (dec_false Shared02.fact335) (dec_false Shared02.fact327) (dec_false Shared02.fact276) (dec_false Shared02.fact320) (dec_false Shared02.fact280) (dec_false Shared02.fact282) (dec_true Shared02.fact297) (dec_true Shared02.fact286) (dec_true Shared02.fact314) (dec_false Shared02.fact289) (dec_false Shared02.fact285) (dec_false Shared02.fact317) (dec_false fact799) (dec_false Shared02.fact306) (dec_false Shared02.fact300) (dec_true Shared02.fact312) (dec_true Shared02.fact322) (dec_false fact800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact333, realises347⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact678, Shared01.fact681, Shared01.fact671, Shared01.fact683, Shared01.fact665, Shared01.fact684, Shared01.fact677, Shared01.fact645, Shared01.fact674, Shared01.fact646, Shared01.fact651, Shared01.fact659, Shared01.fact655, Shared01.fact672, Shared01.fact656, Shared01.fact653, fact557, fact559, fact561, Shared01.fact664, Shared01.fact668, fact565, Shared01.fact647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared01.fact678) (dec_false Shared01.fact681) (dec_false Shared01.fact671) (dec_false Shared01.fact683) (dec_false Shared01.fact665) (dec_false Shared01.fact684) (dec_false Shared01.fact677) (dec_false Shared01.fact645) (dec_false Shared01.fact674) (dec_false Shared01.fact646) (dec_false Shared01.fact651) (dec_true Shared01.fact659) (dec_true Shared01.fact655) (dec_true Shared01.fact672) (dec_false Shared01.fact656) (dec_false Shared01.fact653) (dec_false fact557) (dec_false fact559) (dec_false fact561) (dec_false Shared01.fact664) (dec_true Shared01.fact668) (dec_true fact565) (dec_false Shared01.fact647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact680, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact824, realises349⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact825, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact825) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_false fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact849, realises354⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact850, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact850) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_true fact872) (dec_false fact873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact874, realises377⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact875, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact875) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact899, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact923, realises539⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_true fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact947, realises542⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact867, Shared03.fact869, Shared03.fact865, Shared03.fact871, Shared03.fact862, Shared03.fact872, Shared03.fact866, fact9, fact11, fact13, fact15, fact47, fact948, fact50, fact20, Shared03.fact859, fact23, fact25, fact27, Shared03.fact861, fact30, fact32, Shared03.fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared03.fact867) (dec_false Shared03.fact869) (dec_false Shared03.fact865) (dec_false Shared03.fact871) (dec_true Shared03.fact862) (dec_true Shared03.fact872) (dec_true Shared03.fact866) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact948) (dec_true fact50) (dec_false fact20) (dec_false Shared03.fact859) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared03.fact861) (dec_false fact30) (dec_false fact32) (dec_true Shared03.fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact868, realises544⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact949, fact950, fact952, fact953, fact954, fact956, fact955, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact949) (dec_true fact950) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_true fact956) (dec_true fact955) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_true fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact973, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_true fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact997, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact644, Shared02.fact646, Shared02.fact641, Shared02.fact647, Shared02.fact639, Shared02.fact648, Shared02.fact643, fact999, fact1000, fact1001, fact1002, Shared02.fact638, fact1003, Shared02.fact642, Shared02.fact637, Shared02.fact636, fact1004, Shared02.fact649, fact1005, fact1006, Shared02.fact640, fact1007, Shared02.fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared02.fact644) (dec_false Shared02.fact646) (dec_false Shared02.fact641) (dec_false Shared02.fact647) (dec_true Shared02.fact639) (dec_true Shared02.fact648) (dec_true Shared02.fact643) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true Shared02.fact638) (dec_true fact1003) (dec_true Shared02.fact642) (dec_true Shared02.fact637) (dec_false Shared02.fact636) (dec_false fact1004) (dec_false Shared02.fact649) (dec_false fact1005) (dec_false fact1006) (dec_false Shared02.fact640) (dec_false fact1007) (dec_true Shared02.fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact645, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact1008, fact1009, fact1010, fact1011, fact1012, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1026, fact1028, fact1029, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_true fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1026) (dec_false fact1028) (dec_false fact1029) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1036, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_true fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1060, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact428, Shared02.fact431, Shared02.fact422, Shared02.fact432, Shared02.fact419, Shared02.fact433, Shared02.fact426, Shared02.fact400, Shared02.fact424, Shared02.fact403, Shared02.fact410, Shared02.fact417, Shared02.fact414, Shared02.fact423, Shared02.fact415, Shared02.fact412, Shared02.fact411, Shared02.fact434, Shared02.fact420, Shared02.fact418, Shared02.fact421, Shared02.fact425, Shared02.fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared02.fact428) (dec_false Shared02.fact431) (dec_false Shared02.fact422) (dec_false Shared02.fact432) (dec_false Shared02.fact419) (dec_false Shared02.fact433) (dec_false Shared02.fact426) (dec_false Shared02.fact400) (dec_false Shared02.fact424) (dec_false Shared02.fact403) (dec_false Shared02.fact410) (dec_true Shared02.fact417) (dec_true Shared02.fact414) (dec_true Shared02.fact423) (dec_true Shared02.fact415) (dec_true Shared02.fact412) (dec_true Shared02.fact411) (dec_false Shared02.fact434) (dec_false Shared02.fact420) (dec_false Shared02.fact418) (dec_false Shared02.fact421) (dec_false Shared02.fact425) (dec_true Shared02.fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact430, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact632, Shared03.fact636, Shared03.fact864, Shared03.fact870, Shared03.fact618, Shared03.fact598, Shared03.fact597, Shared02.fact398, Shared02.fact587, Shared02.fact402, Shared02.fact401, Shared03.fact611, Shared03.fact605, Shared03.fact596, Shared03.fact595, Shared00.fact779, Shared03.fact594, Shared00.fact797, Shared03.fact863, Shared03.fact860, Shared02.fact397, Shared02.fact502, Shared00.fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact632) (dec_false Shared03.fact636) (dec_false Shared03.fact864) (dec_false Shared03.fact870) (dec_true Shared03.fact618) (dec_true Shared03.fact598) (dec_true Shared03.fact597) (dec_false Shared02.fact398) (dec_false Shared02.fact587) (dec_false Shared02.fact402) (dec_false Shared02.fact401) (dec_true Shared03.fact611) (dec_true Shared03.fact605) (dec_true Shared03.fact596) (dec_true Shared03.fact595) (dec_true Shared00.fact779) (dec_true Shared03.fact594) (dec_false Shared00.fact797) (dec_false Shared03.fact863) (dec_false Shared03.fact860) (dec_false Shared02.fact397) (dec_false Shared02.fact502) (dec_true Shared00.fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact617, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared02.fact963, Shared02.fact962, fact1013, Shared02.fact961, Shared02.fact981, fact1014, Shared02.fact984, Shared02.fact959, Shared02.fact982, Shared02.fact965, Shared02.fact964, Shared02.fact977, Shared02.fact970, Shared02.fact975, Shared02.fact976, fact1025, fact1027, Shared02.fact973, fact1030, Shared02.fact980, Shared02.fact958, Shared02.fact983, Shared02.fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared02.fact963) (dec_true Shared02.fact962) (dec_true fact1013) (dec_true Shared02.fact961) (dec_true Shared02.fact981) (dec_true fact1014) (dec_true Shared02.fact984) (dec_false Shared02.fact959) (dec_false Shared02.fact982) (dec_false Shared02.fact965) (dec_false Shared02.fact964) (dec_true Shared02.fact977) (dec_false Shared02.fact970) (dec_true Shared02.fact975) (dec_true Shared02.fact976) (dec_true fact1025) (dec_false fact1027) (dec_true Shared02.fact973) (dec_false fact1030) (dec_false Shared02.fact980) (dec_false Shared02.fact958) (dec_false Shared02.fact983) (dec_true Shared02.fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared02.fact985, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_true fact1082) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1084, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1085, fact1086, fact1088, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1087, fact1104, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1085) (dec_false fact1086) (dec_false fact1088) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1087) (dec_false fact1104) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_true fact1111) (dec_true fact1112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1113, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1114, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1114) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1139, realises899⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1140, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1140) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1164, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1165, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1165) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1189, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact850, Shared03.fact854, Shared03.fact843, Shared03.fact856, Shared03.fact834, Shared03.fact857, Shared03.fact849, Shared03.fact805, Shared03.fact846, Shared03.fact808, Shared03.fact821, Shared03.fact832, Shared03.fact827, Shared03.fact844, Shared03.fact828, Shared03.fact823, fact621, fact623, fact625, fact627, Shared03.fact840, Shared03.fact847, Shared03.fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared03.fact850) (dec_false Shared03.fact854) (dec_false Shared03.fact843) (dec_false Shared03.fact856) (dec_true Shared03.fact834) (dec_true Shared03.fact857) (dec_true Shared03.fact849) (dec_false Shared03.fact805) (dec_false Shared03.fact846) (dec_false Shared03.fact808) (dec_false Shared03.fact821) (dec_true Shared03.fact832) (dec_true Shared03.fact827) (dec_true Shared03.fact844) (dec_false Shared03.fact828) (dec_false Shared03.fact823) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_true Shared03.fact840) (dec_true Shared03.fact847) (dec_true Shared03.fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact852, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_true fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1215, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared03.fact818, Shared03.fact817, Shared01.fact1061, Shared01.fact1064, Shared03.fact833, Shared01.fact1065, Shared03.fact848, Shared03.fact819, Shared03.fact845, Shared03.fact807, Shared03.fact820, Shared03.fact830, Shared03.fact824, Shared03.fact829, Shared03.fact806, Shared03.fact822, Shared01.fact1062, Shared01.fact1066, fact1209, Shared01.fact663, Shared03.fact836, Shared03.fact835, Shared03.fact809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared03.fact818) (dec_true Shared03.fact817) (dec_false Shared01.fact1061) (dec_false Shared01.fact1064) (dec_true Shared03.fact833) (dec_true Shared01.fact1065) (dec_true Shared03.fact848) (dec_false Shared03.fact819) (dec_false Shared03.fact845) (dec_false Shared03.fact807) (dec_false Shared03.fact820) (dec_true Shared03.fact830) (dec_true Shared03.fact824) (dec_true Shared03.fact829) (dec_false Shared03.fact806) (dec_false Shared03.fact822) (dec_false Shared01.fact1062) (dec_false Shared01.fact1066) (dec_false fact1209) (dec_false Shared01.fact663) (dec_true Shared03.fact836) (dec_true Shared03.fact835) (dec_true Shared03.fact809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact851, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1221, fact1222, fact1224, fact1225, fact1228, fact1227, fact1226, fact1220, fact1216, fact1232, fact1231, fact1229, fact1233, fact1230, fact1234, fact1235, fact1236, fact1238, fact1239, fact1219, fact1240, fact1218, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false fact1221) (dec_false fact1222) (dec_false fact1224) (dec_false fact1225) (dec_true fact1228) (dec_true fact1227) (dec_true fact1226) (dec_false fact1220) (dec_true fact1216) (dec_false fact1232) (dec_false fact1231) (dec_false fact1229) (dec_false fact1233) (dec_false fact1230) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1238) (dec_false fact1239) (dec_false fact1219) (dec_true fact1240) (dec_true fact1218) (dec_false fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, fact1217, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1242, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false fact1242) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1266, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_false fact1289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1290, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1291, fact1292, fact1294, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false fact1291) (dec_false fact1292) (dec_false fact1294) (dec_false fact1298) (dec_true fact1299) (dec_true fact1300) (dec_true fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1320, realises1122⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1324, fact1325, fact1326, fact1327, fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1349, fact1350, fact1351, fact1352, fact1353, fact1355, fact1357, fact1359, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1329) (dec_false fact1331) (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_true fact1343) (dec_true fact1345) (dec_true fact1347) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1355) (dec_false fact1357) (dec_false fact1359) (dec_false fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1363, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1366, fact1367, fact1368, fact1369, fact1371, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1392, fact1393, fact1394, fact1395, fact1397, fact1399, fact1401, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_false fact1377) (dec_false fact1379) (dec_false fact1381) (dec_false fact1383) (dec_true fact1385) (dec_true fact1387) (dec_true fact1389) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1397) (dec_true fact1399) (dec_true fact1401) (dec_false fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1405, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1429, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1453, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1477, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1487, fact1489, fact1491, fact1493, fact1495, fact1497, fact1499, fact1501, fact1503, fact1505, fact1506, fact1507, fact1509, fact1511, fact1513, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1487) (dec_false fact1489) (dec_false fact1491) (dec_true fact1493) (dec_true fact1495) (dec_true fact1497) (dec_true fact1499) (dec_false fact1501) (dec_true fact1503) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1509) (dec_true fact1511) (dec_true fact1513) (dec_false fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1516, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530) (dec_true fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1541, realises1134⟩
-- 00000000100000010000100: sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1135 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1135 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  Core.mk_realises 1081600 (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1565, realises1135⟩
-- 00000000100000010000110: sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1136 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  Core.mk_realises 3178752 (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1589, realises1136⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
