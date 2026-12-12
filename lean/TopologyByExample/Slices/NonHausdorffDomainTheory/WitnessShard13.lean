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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp2 := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp4 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp7 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp14 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp15 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp16 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp21 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp27 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp28 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp32 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp33 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp35 := (TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp36 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp37 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp38 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp39 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp40 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp41 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp42 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp47 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp49 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp50 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp52 := (TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp54 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp55 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp59 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp61 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp62 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp63 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp64 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp65 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp66 := TopologyByExample.SmythPowerdomain ℚ
private noncomputable abbrev sp67 := (TopologyByExample.Telophase) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic59 _ _ _ Shared02.fact848 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp55)))
private theorem fact1 : ¬(T1Space (sp45)) :=
  propLogic59 _ _ _ Shared02.fact851 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp55)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic59 _ _ _ Shared02.fact845 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact3 : ¬(T2Space (sp45)) :=
  propLogic59 _ _ _ Shared02.fact853 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp55)))
private theorem fact4 : TopologyByExample.DSpace (sp45) :=
  propLogic60 _ _ _ Shared03.fact896 Shared02.fact842 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic60 _ _ _ Shared03.fact904 Shared02.fact854 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp55)))
private theorem fact6 : TopologyByExample.SoberSpace (sp45) :=
  propLogic60 _ _ _ Shared03.fact893 Shared02.fact847 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp55)))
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
private theorem fact9 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic12 _ _ _ Shared03.fact680 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic59 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp55)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic55 _ _ _ _ _ Shared03.fact708 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic59 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp55)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic12 _ _ _ Shared03.fact684 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic59 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic12 _ _ _ Shared03.fact683 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic59 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic61 _ _ _ Shared03.fact894 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact18 : ¬(CompactSpace (sp45)) :=
  propLogic61 _ _ _ Shared03.fact885 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact19 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic61 _ _ _ Shared03.fact872 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact20 : ¬(PrespectralSpace (sp55)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic17 _ _ _ Shared03.fact793 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp45)) :=
  propLogic59 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp55)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic59 _ _ _ Shared02.fact838 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp55)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic17 _ _ _ Shared00.fact1063 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp55)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic12 _ _ _ Shared00.fact812 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic59 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp55)))
private theorem fact27 : ¬(Finite (sp55)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic12 _ _ _ Shared02.fact843 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp45)) :=
  propLogic59 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp55)))
private theorem fact29 : ¬(Countable (sp45)) :=
  propLogic59 _ _ _ Shared02.fact839 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact30 : ¬(FirstCountableTopology (sp55)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic23 _ _ Shared03.fact679 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp45)) :=
  propLogic59 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact32 : ¬(SecondCountableTopology (sp55)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic23 _ _ Shared03.fact710 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp45)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact34 : ¬(BaireSpace (sp45)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp55)))
private theorem fact35 : T0Space (sp45) :=
  propLogic60 _ _ _ Shared03.fact903 Shared02.fact850 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp55)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic12 _ _ _ Shared02.fact848 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact37 : ¬(T1Space (sp26)) :=
  propLogic12 _ _ _ Shared02.fact851 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic12 _ _ _ Shared02.fact845 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact39 : ¬(T2Space (sp26)) :=
  propLogic12 _ _ _ Shared02.fact853 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic17 _ _ _ Shared03.fact1104 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic17 _ _ _ Shared03.fact1114 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic17 _ _ _ Shared03.fact1115 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic12 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic12 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic12 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic12 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact809 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic20 _ _ _ Shared03.fact1099 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact49 : ¬(CompactSpace (sp26)) :=
  propLogic17 _ _ _ Shared03.fact1094 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact50 : LocallyCompactSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact808 Shared03.fact696 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp26) :=
  propLogic20 _ _ _ Shared03.fact1098 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact52 : ¬(PrespectralSpace (sp26)) :=
  propLogic12 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic12 _ _ _ Shared02.fact838 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic12 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic12 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact56 : ¬(Finite (sp26)) :=
  propLogic12 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact57 : ¬(Countable (sp26)) :=
  propLogic12 _ _ _ Shared02.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact58 : ¬(FirstCountableTopology (sp26)) :=
  propLogic12 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact59 : ¬(SecondCountableTopology (sp26)) :=
  propLogic12 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact60 : ¬(BaireSpace (sp26)) :=
  propLogic17 _ _ _ Shared03.fact1086 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact61 : T0Space (sp26) :=
  propLogic20 _ _ _ Shared03.fact1078 Shared02.fact850 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact716 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact63 : ¬(T1Space (sp27)) :=
  propLogic59 _ _ _ Shared03.fact719 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact706 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact65 : ¬(T2Space (sp27)) :=
  propLogic59 _ _ _ Shared03.fact721 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact701 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact714 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic59 _ _ _ Shared03.fact682 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact709 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact685 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact688 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic60 _ _ _ Shared03.fact809 Shared03.fact698 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact74 : CompactSpace (sp27) :=
  propLogic60 _ _ _ Shared03.fact805 Shared03.fact693 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact75 : LocallyCompactSpace (sp27) :=
  propLogic60 _ _ _ Shared03.fact808 Shared03.fact707 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact76 : ¬(PrespectralSpace (sp27)) :=
  propLogic61 _ _ _ Shared03.fact793 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic61 _ _ _ Shared03.fact803 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic61 _ _ _ Shared00.fact1063 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact725 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact80 : ¬(Finite (sp27)) :=
  propLogic59 _ _ _ Shared03.fact703 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact81 : ¬(Countable (sp27)) :=
  propLogic59 _ _ _ Shared03.fact700 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact82 : ¬(FirstCountableTopology (sp27)) :=
  propLogic59 _ _ _ Shared03.fact704 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact83 : ¬(SecondCountableTopology (sp27)) :=
  propLogic59 _ _ _ Shared03.fact711 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact84 : ¬(BaireSpace (sp27)) :=
  propLogic59 _ _ _ Shared03.fact687 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact85 : T0Space (sp27) :=
  propLogic60 _ _ _ Shared03.fact825 Shared03.fact718 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact777 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact87 : ¬(T1Space (sp34)) :=
  propLogic59 _ _ _ Shared02.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact770 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact89 : ¬(T2Space (sp34)) :=
  propLogic59 _ _ _ Shared02.fact782 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact90 : TopologyByExample.DSpace (sp34) :=
  propLogic60 _ _ _ Shared03.fact811 Shared02.fact763 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact783 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact776 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic59 _ _ _ Shared02.fact744 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact773 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact747 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact749 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic60 _ _ _ Shared03.fact809 Shared02.fact759 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact98 : CompactSpace (sp34) :=
  propLogic60 _ _ _ Shared03.fact805 Shared02.fact754 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact99 : LocallyCompactSpace (sp34) :=
  propLogic60 _ _ _ Shared03.fact808 Shared02.fact771 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact100 : ¬(PrespectralSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact793 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact803 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic61 _ _ _ Shared00.fact1063 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact104 : ¬(Finite (sp34)) :=
  propLogic59 _ _ _ Shared02.fact767 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact105 : ¬(Countable (sp34)) :=
  propLogic59 _ _ _ Shared02.fact761 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact106 : ¬(FirstCountableTopology (sp34)) :=
  propLogic59 _ _ _ Shared02.fact768 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact107 : ¬(SecondCountableTopology (sp34)) :=
  propLogic59 _ _ _ Shared02.fact775 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact108 : ¬(BaireSpace (sp34)) :=
  propLogic59 _ _ _ Shared02.fact748 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact109 : T0Space (sp34) :=
  propLogic60 _ _ _ Shared03.fact825 Shared02.fact778 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact110 : TopologyByExample.TDSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact799 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.TDSpace (sp18) :=
  propLogic21 _ _ fact110 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty (sp40) := by
  have h243 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h243
  have h245 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h245
  have h242 : Nonempty (sp40) := inferInstance
  exact h242
private theorem fact114 : ¬(T1Space (sp18)) :=
  have _h246 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h249 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact116 : ¬(T2Space (sp18)) :=
  have _h252 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact117 : TopologyByExample.DSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact811 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : TopologyByExample.DSpace (sp18) :=
  propLogic21 _ _ fact117 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact119 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition7
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic55 _ _ _ _ _ Shared03.fact180 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic14 _ _ fact119 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  have _h266 : Nonempty TopologyByExample.Telophase := condition7
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact181 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic14 _ _ fact121 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact123 : ¬(AlexandrovDiscrete (sp40)) :=
  have _h272 : Nonempty TopologyByExample.Telophase := condition7
  have _h273 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact481 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic14 _ _ fact123 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact125 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition7
  have _h279 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic55 _ _ _ _ _ Shared03.fact170 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic14 _ _ fact125 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact127 : ¬(TopologyByExample.BSpace (sp40)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition7
  have _h285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact87 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic14 _ _ fact127 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact129 : ¬(TopologyByExample.CSpace (sp40)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition7
  have _h291 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact86 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic14 _ _ fact129 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact131 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact809 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic21 _ _ fact131 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact133 : CompactSpace (sp18) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact134 : LocallyCompactSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact808 Shared03.fact125 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : LocallyCompactSpace (sp18) :=
  propLogic21 _ _ fact134 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact136 : ¬(PrespectralSpace (sp40)) :=
  have _h306 : Nonempty TopologyByExample.Telophase := condition7
  have _h307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic17 _ _ _ Shared03.fact793 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(PrespectralSpace (sp18)) :=
  propLogic14 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  have _h312 : Nonempty TopologyByExample.Telophase := condition7
  have _h313 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic16 _ _ _ _ _ Shared03.fact803 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic14 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition7
  have _h319 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic17 _ _ _ Shared00.fact1063 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic14 _ _ fact140 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h323 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact143 : ¬(Finite (sp40)) :=
  have _h327 : Nonempty TopologyByExample.Telophase := condition7
  have _h328 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact492 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(Finite (sp18)) :=
  propLogic14 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact145 : ¬(Countable (sp40)) :=
  have _h333 : Nonempty TopologyByExample.Telophase := condition7
  have _h334 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic17 _ _ _ Shared00.fact722 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Countable (sp18)) :=
  propLogic14 _ _ fact145 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact147 : ¬(FirstCountableTopology (sp40)) :=
  have _h339 : Nonempty TopologyByExample.Telophase := condition7
  propLogic23 _ _ Shared03.fact152 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp18)) :=
  propLogic14 _ _ fact147 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact149 : ¬(SecondCountableTopology (sp40)) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition7
  propLogic23 _ _ Shared03.fact175 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(SecondCountableTopology (sp18)) :=
  propLogic14 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact151 : ¬(BaireSpace (sp40)) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition7
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic53 _ _ _ _ _ _ _ Shared03.fact483 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(BaireSpace (sp18)) :=
  propLogic14 _ _ fact151 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact153 : T0Space (sp40) :=
  propLogic18 _ _ _ Shared03.fact825 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : T0Space (sp18) :=
  propLogic21 _ _ fact153 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact155 : T1Space (sp40) :=
  propLogic18 _ _ _ Shared03.fact798 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h360 : Nonempty TopologyByExample.Telophase := condition7
  have _h361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic54 _ _ _ Shared03.fact494 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(T2Space (sp40)) :=
  have _h364 : Nonempty TopologyByExample.Telophase := condition7
  have _h365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact502 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : CompactSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact805 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h370 : Nonempty TopologyByExample.Telophase := condition7
  have _h371 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic12 _ _ _ Shared03.fact505 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T1Space (sp16)) :=
  propLogic59 _ _ _ Shared01.fact460 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact441 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(T2Space (sp16)) :=
  propLogic59 _ _ _ Shared01.fact462 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact463 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact453 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic59 _ _ _ Shared01.fact408 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact411 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact414 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic60 _ _ _ Shared03.fact697 Shared01.fact429 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : CompactSpace (sp16) :=
  propLogic60 _ _ _ Shared03.fact692 Shared01.fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : LocallyCompactSpace (sp16) :=
  propLogic60 _ _ _ Shared03.fact696 Shared01.fact442 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : PrespectralSpace (sp16) :=
  propLogic60 _ _ _ Shared03.fact694 Shared01.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact416 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact464 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(Finite (sp16)) :=
  propLogic59 _ _ _ Shared01.fact435 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(Countable (sp16)) :=
  propLogic59 _ _ _ Shared01.fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(FirstCountableTopology (sp16)) :=
  propLogic61 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(SecondCountableTopology (sp16)) :=
  propLogic61 _ _ _ Shared03.fact710 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(BaireSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact413 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : T0Space (sp16) :=
  propLogic60 _ _ _ Shared03.fact717 Shared01.fact458 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(T1Space (sp28)) :=
  propLogic61 _ _ _ Shared02.fact779 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact595 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : ¬(T2Space (sp28)) :=
  propLogic59 _ _ _ Shared03.fact608 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : TopologyByExample.DSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact779 Shared03.fact590 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic59 _ _ _ Shared03.fact570 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact598 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact571 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact578 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact697 Shared03.fact587 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : CompactSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact692 Shared03.fact581 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : LocallyCompactSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact696 Shared03.fact596 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : PrespectralSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact694 Shared03.fact584 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact579 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact597 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact610 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(Finite (sp28)) :=
  propLogic59 _ _ _ Shared03.fact591 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(Countable (sp28)) :=
  propLogic59 _ _ _ Shared03.fact588 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(FirstCountableTopology (sp28)) :=
  propLogic61 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(SecondCountableTopology (sp28)) :=
  propLogic61 _ _ _ Shared03.fact710 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(BaireSpace (sp28)) :=
  propLogic59 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : T0Space (sp28) :=
  propLogic60 _ _ _ Shared03.fact717 Shared03.fact606 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic12 _ _ _ Shared03.fact715 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact209 : ¬(T1Space (sp64)) :=
  propLogic12 _ _ _ Shared02.fact779 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic12 _ _ _ Shared02.fact844 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact211 : ¬(T2Space (sp64)) :=
  propLogic12 _ _ _ Shared02.fact852 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact212 : TopologyByExample.DSpace (sp64) :=
  propLogic20 _ _ _ Shared03.fact896 Shared03.fact779 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic20 _ _ _ Shared03.fact904 Shared03.fact774 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact214 : TopologyByExample.SoberSpace (sp64) :=
  propLogic20 _ _ _ Shared03.fact893 Shared03.fact773 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ _ Shared03.fact873 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact901 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact875 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact874 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact894 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact220 : ¬(CompactSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact885 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact221 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact872 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact222 : ¬(PrespectralSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic20 _ _ _ Shared03.fact884 Shared00.fact794 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact899 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic12 _ _ _ Shared00.fact812 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact226 : ¬(Finite (sp64)) :=
  propLogic17 _ _ _ Shared03.fact897 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact227 : ¬(Countable (sp64)) :=
  propLogic12 _ _ _ Shared03.fact699 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp64)) :=
  propLogic12 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp64)) :=
  propLogic12 _ _ _ Shared03.fact710 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact230 : ¬(BaireSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact882 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact231 : T0Space (sp64) :=
  propLogic20 _ _ _ Shared03.fact903 Shared03.fact717 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact232 : T0Space Prop := inferInstance
private theorem fact233 : Finite Prop := inferInstance
private theorem fact234 : AlexandrovDiscrete Prop :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact235 : TopologyByExample.TDSpace Prop :=
  propLogic5 _ _ _ fact232 fact234 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact236 : TopologyByExample.TDSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact327 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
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
private theorem fact240 : ¬(T1Space (sp62)) :=
  have _h525 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h527 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact241 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact242 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h534 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h535 : Nonempty Prop := condition239
  propLogic54 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact244 : ¬(T2Space Prop) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact245 : ¬(T2Space (sp62)) :=
  have _h540 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h541 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact246 : TopologyByExample.SoberSpace Prop :=
  propLogic31 _ _ _ fact233 fact232 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact247 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact248 : TopologyByExample.DSpace Prop :=
  propLogic19 _ _ _ fact232 fact247 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact249 : TopologyByExample.DSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact348 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact250 : TopologyByExample.WellFilteredSpace (sp62) :=
  have _h552 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h553 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ Shared03.fact358 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact251 : TopologyByExample.SoberSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact343 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h558 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h559 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact324 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h562 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h563 : Nonempty Prop := condition239
  propLogic44 _ _ _ _ _ Shared03.fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h566 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h567 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact329 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h570 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h571 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact328 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h574 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h575 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact344 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact257 : ¬(CompactSpace (sp62)) :=
  have _h578 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h579 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact337 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact258 : ¬(LocallyCompactSpace (sp62)) :=
  have _h582 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h583 : Nonempty Prop := condition239
  propLogic100 _ _ _ Shared03.fact341 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact259 : ¬(PrespectralSpace (sp62)) :=
  have _h586 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h587 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact342 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact260 : TopologyByExample.CoherentSpace (sp62) :=
  have _h590 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h591 : Nonempty Prop := condition239
  propLogic134 _ _ _ _ _ Shared03.fact334 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h594 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h595 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact352 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h598 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h599 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact359 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact263 : ¬(Finite (sp62)) :=
  have _h602 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h603 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact350 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact264 : ¬(Countable (sp62)) :=
  have _h606 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h607 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared03.fact347 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact265 : ¬(FirstCountableTopology (sp62)) :=
  have _h610 : Nonempty Prop := condition239
  propLogic23 _ _ Shared03.fact351 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact266 : ¬(SecondCountableTopology (sp62)) :=
  have _h613 : Nonempty Prop := condition239
  propLogic23 _ _ Shared03.fact354 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact267 : ¬(BaireSpace (sp62)) :=
  have _h616 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition238
  have _h617 : Nonempty Prop := condition239
  propLogic58 _ _ _ _ _ _ _ Shared03.fact332 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact268 : T0Space (sp62) :=
  propLogic18 _ _ _ Shared03.fact355 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic17 _ _ _ Shared03.fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact270 : ¬(T1Space (sp19)) :=
  propLogic17 _ _ _ Shared03.fact827 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic17 _ _ _ Shared03.fact816 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact272 : ¬(T2Space (sp19)) :=
  propLogic17 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact273 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact274 : T1Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact273 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact275 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact276 : TopologyByExample.DSpace (sp47) :=
  propLogic18 _ _ _ fact275 Shared03.fact29 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact277 : TopologyByExample.DSpace (sp19) :=
  propLogic20 _ _ _ Shared03.fact513 fact276 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact278 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact279 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact280 : T25Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact281 : T2Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact280 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact282 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact283 : TopologyByExample.SoberSpace (sp47) :=
  propLogic18 _ _ _ fact282 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact284 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact285 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic20 _ _ _ Shared03.fact515 fact284 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact286 : TopologyByExample.SoberSpace (sp19) :=
  propLogic20 _ _ _ Shared03.fact514 fact283 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic17 _ _ _ Shared03.fact83 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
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
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h658 : Nonempty TopologyByExample.Tangora := condition288
  have _h660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic55 _ _ _ _ _ Shared03.fact35 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic12 _ _ _ fact290 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h665 : Nonempty TopologyByExample.Tangora := condition288
  have _h666 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact19 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact293 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic12 _ _ _ fact292 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact294 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h671 : Nonempty TopologyByExample.Tangora := condition288
  have _h672 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact18 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic12 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact296 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact297 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact298 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic27 _ _ _ fact281 fact297 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact299 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact300 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic9 _ _ _ fact282 fact299 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact301 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  have _h685 : Nonempty TopologyByExample.Tangora := condition288
  have _h686 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic17 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact302 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic12 _ _ _ fact301 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact303 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact304 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact305 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact306 : ¬(CompactSpace (sp47)) :=
  have _h695 : Nonempty TopologyByExample.Tangora := condition288
  have _h696 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic17 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact307 : ¬(CompactSpace (sp19)) :=
  propLogic12 _ _ _ fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact308 : ¬(LocallyCompactSpace (sp47)) :=
  have _h701 : Nonempty TopologyByExample.Tangora := condition288
  have _h702 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic100 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact309 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic12 _ _ _ fact308 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact310 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact311 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact312 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact313 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic2 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact314 : ¬(PrespectralSpace (sp47)) :=
  have _h715 : Nonempty TopologyByExample.Tangora := condition288
  have _h716 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic17 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact315 : ¬(PrespectralSpace (sp19)) :=
  propLogic12 _ _ _ fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h721 : Nonempty TopologyByExample.Tangora := condition288
  have _h722 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic43 _ _ _ _ _ Shared03.fact25 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact317 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic12 _ _ _ fact316 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h727 : Nonempty TopologyByExample.Tangora := condition288
  have _h728 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact34 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic12 _ _ _ fact318 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic17 _ _ _ Shared01.fact1183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact321 : ¬(Finite (sp19)) :=
  propLogic17 _ _ _ Shared03.fact149 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact322 : ¬(Countable (sp47)) :=
  have _h737 : Nonempty TopologyByExample.Tangora := condition288
  have _h738 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact28 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact323 : ¬(Countable (sp19)) :=
  propLogic12 _ _ _ fact322 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact324 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact325 : FirstCountableTopology (sp47) :=
  propLogic18 _ _ _ fact324 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : FirstCountableTopology (sp19) :=
  propLogic20 _ _ _ Shared03.fact542 fact325 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact327 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact328 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic65 _ _ fact327 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact329 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact330 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact331 : ¬(SecondCountableTopology (sp47)) :=
  have _h753 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic23 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact332 : ¬(SecondCountableTopology (sp19)) :=
  propLogic12 _ _ _ fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact333 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact334 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h759 : Nonempty TopologyByExample.Tangora := condition288
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact335 : ¬(BaireSpace (sp47)) :=
  have _h761 : Nonempty TopologyByExample.Tangora := condition288
  have _h762 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic58 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact336 : ¬(BaireSpace (sp19)) :=
  propLogic12 _ _ _ fact335 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact337 : T0Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact338 : T0Space (sp47) :=
  propLogic18 _ _ _ fact337 Shared03.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact339 : T0Space (sp19) :=
  propLogic20 _ _ _ Shared03.fact81 fact338 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact340 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact341 : TopologyByExample.TDSpace (sp41) :=
  propLogic18 _ _ _ fact340 Shared02.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition342 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h777
private theorem fact343 : ¬(T1Space (sp41)) :=
  have _h776 : Nonempty TopologyByExample.Tangora := condition288
  have _h778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic12 _ _ _ Shared02.fact405 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact344 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h781 : Nonempty TopologyByExample.Tangora := condition288
  have _h782 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic54 _ _ _ Shared02.fact399 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact345 : ¬(T2Space (sp41)) :=
  have _h785 : Nonempty TopologyByExample.Tangora := condition288
  have _h786 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic12 _ _ _ Shared02.fact406 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact346 : TopologyByExample.DSpace (sp41) :=
  propLogic18 _ _ _ fact275 Shared02.fact396 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : TopologyByExample.SoberSpace (sp41) :=
  propLogic18 _ _ _ fact282 Shared02.fact402 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact348 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact349 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact350 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact351 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h799 : Nonempty TopologyByExample.Tangora := condition288
  have _h800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact351 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact340 fact351 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h805 : Nonempty TopologyByExample.Tangora := condition288
  have _h806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic44 _ _ _ _ _ fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact355 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact340 fact351 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact356 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h813 : Nonempty TopologyByExample.Tangora := condition288
  have _h814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h817 : Nonempty TopologyByExample.Tangora := condition288
  have _h818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact355 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact359 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  have _h821 : Nonempty TopologyByExample.Tangora := condition288
  have _h822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact360 : ¬(CompactSpace (sp41)) :=
  have _h825 : Nonempty TopologyByExample.Tangora := condition288
  have _h826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact361 : ¬(LocallyCompactSpace (sp41)) :=
  have _h829 : Nonempty TopologyByExample.Tangora := condition288
  have _h830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic100 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact362 : ¬(PrespectralSpace (sp41)) :=
  have _h833 : Nonempty TopologyByExample.Tangora := condition288
  have _h834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h837 : Nonempty TopologyByExample.Tangora := condition288
  have _h838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic43 _ _ _ _ _ Shared03.fact99 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h841 : Nonempty TopologyByExample.Tangora := condition288
  have _h842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic12 _ _ _ Shared02.fact400 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h845 : Nonempty TopologyByExample.Tangora := condition288
  have _h846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic12 _ _ _ Shared02.fact409 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact366 : ¬(Finite (sp41)) :=
  have _h849 : Nonempty TopologyByExample.Tangora := condition288
  have _h850 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic12 _ _ _ Shared02.fact397 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact367 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact368 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic65 _ _ fact367 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact369 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic1 _ _ fact368 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact370 : ¬(Countable (sp41)) :=
  have _h857 : Nonempty TopologyByExample.Tangora := condition288
  have _h858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic17 _ _ _ fact369 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact371 : FirstCountableTopology (sp41) :=
  propLogic18 _ _ _ fact324 Shared02.fact398 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact372 : ¬(SecondCountableTopology (sp41)) :=
  have _h863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic23 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact373 : ¬(BaireSpace (sp41)) :=
  have _h866 : Nonempty TopologyByExample.Tangora := condition288
  have _h867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic58 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact374 : T0Space (sp41) :=
  propLogic18 _ _ _ fact337 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact375 : TopologyByExample.TDSpace (sp47) :=
  propLogic18 _ _ _ fact340 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact376 : T1Space (sp47) :=
  propLogic18 _ _ _ fact274 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h876 : Nonempty TopologyByExample.Tangora := condition288
  have _h877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : ¬(T2Space (sp47)) :=
  have _h880 : Nonempty TopologyByExample.Tangora := condition288
  have _h881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact38 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h884 : Nonempty TopologyByExample.Tangora := condition288
  have _h885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact17 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h888 : Nonempty TopologyByExample.Tangora := condition288
  have _h889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact15 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact381 : ¬(Finite (sp47)) :=
  have _h892 : Nonempty TopologyByExample.Tangora := condition288
  have _h893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact30 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact382 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic14 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h899 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h899
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition384 : Nonempty (sp19) := by
  have h900 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  let : Nonempty TopologyByExample.NatTopScottSpace := h900
  have h898 : Nonempty (sp19) := inferInstance
  exact h898
private theorem fact385 : ¬(T1Space (sp5)) :=
  have _h901 : Nonempty (sp19) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h904 : Nonempty (sp19) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact387 : ¬(T2Space (sp5)) :=
  have _h907 : Nonempty (sp19) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact388 : TopologyByExample.DSpace (sp5) :=
  propLogic21 _ _ fact277 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact389 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic21 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact390 : TopologyByExample.SoberSpace (sp5) :=
  propLogic21 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact391 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact392 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic14 _ _ fact291 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic14 _ _ fact293 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact394 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic14 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact395 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic14 _ _ fact302 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact396 : CompactSpace (sp5) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact397 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic14 _ _ fact309 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact398 : ¬(PrespectralSpace (sp5)) :=
  propLogic14 _ _ fact315 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact399 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic14 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic14 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h936 : Nonempty (sp19) := condition384
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact402 : ¬(Finite (sp5)) :=
  propLogic14 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact403 : ¬(Countable (sp5)) :=
  propLogic14 _ _ fact323 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact404 : FirstCountableTopology (sp5) :=
  propLogic21 _ _ fact326 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact405 : ¬(SecondCountableTopology (sp5)) :=
  propLogic14 _ _ fact332 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact406 : ¬(BaireSpace (sp5)) :=
  propLogic14 _ _ fact336 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact407 : T0Space (sp5) :=
  propLogic21 _ _ fact339 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact408 : TopologyByExample.TDSpace (sp25) :=
  propLogic21 _ _ fact375 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition409 : Nonempty (sp47) := by
  have h954 : Nonempty TopologyByExample.Tangora := condition288
  let : Nonempty TopologyByExample.Tangora := h954
  have h955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h955
  have h953 : Nonempty (sp47) := inferInstance
  exact h953
private theorem fact410 : ¬(T1Space (sp25)) :=
  have _h956 : Nonempty (sp47) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact411 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h959 : Nonempty (sp47) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact412 : ¬(T2Space (sp25)) :=
  have _h962 : Nonempty (sp47) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact413 : TopologyByExample.DSpace (sp25) :=
  propLogic21 _ _ fact276 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact414 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic21 _ _ fact284 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact415 : TopologyByExample.SoberSpace (sp25) :=
  propLogic21 _ _ fact283 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact416 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic14 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact417 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic14 _ _ fact290 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact418 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic14 _ _ fact292 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact419 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic14 _ _ fact294 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact420 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic14 _ _ fact301 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact421 : CompactSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact422 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic14 _ _ fact308 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact423 : ¬(PrespectralSpace (sp25)) :=
  propLogic14 _ _ fact314 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact424 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic14 _ _ fact316 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact425 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic14 _ _ fact318 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact426 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h991 : Nonempty (sp47) := condition409
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact427 : ¬(Finite (sp25)) :=
  propLogic14 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact428 : ¬(Countable (sp25)) :=
  propLogic14 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact429 : FirstCountableTopology (sp25) :=
  propLogic21 _ _ fact325 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact430 : ¬(SecondCountableTopology (sp25)) :=
  propLogic14 _ _ fact331 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact431 : ¬(BaireSpace (sp25)) :=
  propLogic14 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact432 : T0Space (sp25) :=
  propLogic21 _ _ fact338 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact433 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic11 _ _ _ Shared03.fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact434 : ¬(T1Space (sp53)) :=
  propLogic11 _ _ _ Shared03.fact827 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic11 _ _ _ Shared03.fact816 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact436 : ¬(T2Space (sp53)) :=
  propLogic11 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact437 : TopologyByExample.DSpace (sp53) :=
  propLogic79 _ _ _ Shared03.fact513 fact275 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact438 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact439 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic79 _ _ _ Shared03.fact515 fact438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact440 : TopologyByExample.SoberSpace (sp53) :=
  propLogic79 _ _ _ Shared03.fact514 fact282 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic11 _ _ _ Shared03.fact83 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic22 _ _ _ fact353 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic22 _ _ _ fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic22 _ _ _ fact355 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic22 _ _ _ fact300 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact446 : ¬(CompactSpace (sp53)) :=
  propLogic22 _ _ _ fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact447 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic22 _ _ _ fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact448 : ¬(PrespectralSpace (sp53)) :=
  propLogic22 _ _ _ fact313 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact449 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact450 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic79 _ _ _ Shared03.fact916 fact449 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic22 _ _ _ fact451 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic11 _ _ _ Shared01.fact1183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact454 : ¬(Finite (sp53)) :=
  propLogic11 _ _ _ Shared03.fact149 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact455 : ¬(Countable (sp53)) :=
  propLogic22 _ _ _ fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact456 : FirstCountableTopology (sp53) :=
  propLogic79 _ _ _ Shared03.fact542 fact324 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact457 : ¬(SecondCountableTopology (sp53)) :=
  propLogic22 _ _ _ fact330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact458 : ¬(BaireSpace (sp53)) :=
  propLogic22 _ _ _ fact334 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact459 : T0Space (sp53) :=
  propLogic79 _ _ _ Shared03.fact81 fact337 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact460 : TopologyByExample.TDSpace (sp65) :=
  propLogic18 _ _ _ fact340 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact461 : ¬(T1Space (sp65)) :=
  have _h1062 : Nonempty TopologyByExample.Tangora := condition288
  have _h1063 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1066 : Nonempty TopologyByExample.Tangora := condition288
  have _h1067 : Nonempty Prop := condition239
  propLogic54 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact463 : ¬(T2Space (sp65)) :=
  have _h1070 : Nonempty TopologyByExample.Tangora := condition288
  have _h1071 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact464 : TopologyByExample.DSpace (sp65) :=
  propLogic18 _ _ _ fact275 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact465 : TopologyByExample.WellFilteredSpace (sp65) :=
  have _h1076 : Nonempty TopologyByExample.Tangora := condition288
  have _h1077 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ fact438 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact466 : TopologyByExample.SoberSpace (sp65) :=
  propLogic18 _ _ _ fact282 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1082 : Nonempty TopologyByExample.Tangora := condition288
  have _h1083 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact351 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1086 : Nonempty TopologyByExample.Tangora := condition288
  have _h1087 : Nonempty Prop := condition239
  propLogic44 _ _ _ _ _ fact353 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1090 : Nonempty TopologyByExample.Tangora := condition288
  have _h1091 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1094 : Nonempty TopologyByExample.Tangora := condition288
  have _h1095 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact355 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact471 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1098 : Nonempty TopologyByExample.Tangora := condition288
  have _h1099 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact300 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact472 : ¬(CompactSpace (sp65)) :=
  have _h1102 : Nonempty TopologyByExample.Tangora := condition288
  have _h1103 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact305 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact473 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1106 : Nonempty TopologyByExample.Tangora := condition288
  have _h1107 : Nonempty Prop := condition239
  propLogic100 _ _ _ fact299 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact474 : ¬(PrespectralSpace (sp65)) :=
  have _h1110 : Nonempty TopologyByExample.Tangora := condition288
  have _h1111 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact313 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp65) :=
  have _h1114 : Nonempty TopologyByExample.Tangora := condition288
  have _h1115 : Nonempty Prop := condition239
  propLogic134 _ _ _ _ _ fact449 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1118 : Nonempty TopologyByExample.Tangora := condition288
  have _h1119 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact451 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact477 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact478 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic6 _ _ _ fact232 fact477 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1126 : Nonempty TopologyByExample.Tangora := condition288
  have _h1127 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact478 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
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
  have h1131 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic67 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact480 fact349 h1132
  exact h1131
private theorem fact482 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic30 _ _ _ fact274 fact481 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact483 : ¬(Finite (sp65)) :=
  have _h1134 : Nonempty TopologyByExample.Tangora := condition288
  have _h1135 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact482 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact484 : ¬(Countable (sp65)) :=
  have _h1138 : Nonempty TopologyByExample.Tangora := condition288
  have _h1139 : Nonempty Prop := condition239
  propLogic17 _ _ _ fact369 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact485 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact486 : FirstCountableTopology Prop :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact487 : FirstCountableTopology (sp65) :=
  propLogic18 _ _ _ fact324 fact486 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact488 : ¬(SecondCountableTopology (sp65)) :=
  have _h1148 : Nonempty Prop := condition239
  propLogic23 _ _ fact330 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact489 : ¬(BaireSpace (sp65)) :=
  have _h1151 : Nonempty TopologyByExample.Tangora := condition288
  have _h1152 : Nonempty Prop := condition239
  propLogic58 _ _ _ _ _ _ _ fact334 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact490 : T0Space (sp65) :=
  propLogic18 _ _ _ fact337 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact491 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic14 _ _ fact433 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition492 : Nonempty (sp53) := by
  have h1160 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  let : Nonempty TopologyByExample.NatTopScottSpace := h1160
  have h1159 : Nonempty (sp53) := inferInstance
  exact h1159
private theorem fact493 : ¬(T1Space (sp31)) :=
  have _h1161 : Nonempty (sp53) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1164 : Nonempty (sp53) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact495 : ¬(T2Space (sp31)) :=
  have _h1167 : Nonempty (sp53) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact496 : TopologyByExample.DSpace (sp31) :=
  propLogic21 _ _ fact437 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact497 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic21 _ _ fact439 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact498 : TopologyByExample.SoberSpace (sp31) :=
  propLogic21 _ _ fact440 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic14 _ _ fact441 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic14 _ _ fact442 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic14 _ _ fact443 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact502 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic14 _ _ fact444 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact503 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic14 _ _ fact445 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact504 : CompactSpace (sp31) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact505 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic14 _ _ fact447 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact506 : ¬(PrespectralSpace (sp31)) :=
  propLogic14 _ _ fact448 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact507 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic21 _ _ fact450 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic14 _ _ fact452 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1196 : Nonempty (sp53) := condition492
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact510 : ¬(Finite (sp31)) :=
  propLogic14 _ _ fact454 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact511 : ¬(Countable (sp31)) :=
  propLogic14 _ _ fact455 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact512 : FirstCountableTopology (sp31) :=
  propLogic21 _ _ fact456 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact513 : ¬(SecondCountableTopology (sp31)) :=
  propLogic14 _ _ fact457 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact514 : ¬(BaireSpace (sp31)) :=
  propLogic14 _ _ fact458 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact515 : T0Space (sp31) :=
  propLogic21 _ _ fact459 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact516 : TopologyByExample.TDSpace (sp60) :=
  propLogic40 _ _ fact340 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(T1Space (sp60)) :=
  have _h1213 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1216 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact519 : ¬(T2Space (sp60)) :=
  have _h1219 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact520 : TopologyByExample.DSpace (sp60) :=
  propLogic40 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact521 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic40 _ _ fact438 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact522 : TopologyByExample.SoberSpace (sp60) :=
  propLogic40 _ _ fact282 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic39 _ _ fact351 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic39 _ _ fact353 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic39 _ _ fact356 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic39 _ _ fact355 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic39 _ _ fact300 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact528 : CompactSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact529 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic39 _ _ fact299 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact530 : ¬(PrespectralSpace (sp60)) :=
  propLogic39 _ _ fact313 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic40 _ _ fact449 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic39 _ _ fact451 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1248 : Nonempty TopologyByExample.Tangora := condition288
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact534 : ¬(Finite (sp60)) :=
  propLogic39 _ _ fact482 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact535 : ¬(Countable (sp60)) :=
  propLogic39 _ _ fact369 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact536 : FirstCountableTopology (sp60) :=
  propLogic40 _ _ fact324 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact537 : ¬(SecondCountableTopology (sp60)) :=
  propLogic39 _ _ fact330 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact538 : ¬(BaireSpace (sp60)) :=
  propLogic39 _ _ fact334 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact539 : T0Space (sp60) :=
  propLogic40 _ _ fact337 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact540 : TopologyByExample.TDSpace (sp44) :=
  propLogic60 _ _ _ Shared03.fact900 Shared00.fact737 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp54)))
private theorem fact541 : ¬(T1Space (sp44)) :=
  propLogic59 _ _ _ Shared00.fact740 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp54)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact730 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact543 : ¬(T2Space (sp44)) :=
  propLogic59 _ _ _ Shared00.fact742 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp54)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact724 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact743 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp54)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact736 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp54)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic59 _ _ _ Shared00.fact704 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp54)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact733 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp54)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact705 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact710 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp54)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact894 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact552 : ¬(CompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact885 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact553 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact872 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp54)))
private theorem fact554 : ¬(PrespectralSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact715 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp54)))
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact712 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1297 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1297
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1296 : Nonempty TopologyByExample.Telophase := condition7
  have _h1298 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic17 _ _ _ Shared00.fact1063 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic59 _ _ _ fact557 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp54)))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1303 : Nonempty TopologyByExample.Telophase := condition7
  have _h1304 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic12 _ _ _ Shared03.fact724 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic59 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp54)))
private theorem fact561 : ¬(Finite (sp54)) :=
  have _h1309 : Nonempty TopologyByExample.Telophase := condition7
  have _h1310 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic12 _ _ _ Shared03.fact702 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(Finite (sp44)) :=
  propLogic59 _ _ _ fact561 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp54)))
private theorem fact563 : ¬(Countable (sp44)) :=
  propLogic59 _ _ _ Shared00.fact723 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact564 : FirstCountableTopology (sp44) :=
  propLogic60 _ _ _ Shared03.fact898 Shared00.fact727 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact565 : SecondCountableTopology (sp54) :=
  propLogic18 _ _ _ Shared03.fact813 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : SecondCountableTopology (sp44) :=
  propLogic60 _ _ _ Shared03.fact902 fact565 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp54)))
private theorem fact567 : ¬(BaireSpace (sp44)) :=
  propLogic59 _ _ _ Shared00.fact706 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp54)))
private theorem fact568 : T0Space (sp44) :=
  propLogic60 _ _ _ Shared03.fact903 Shared00.fact739 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp54)))
private theorem fact569 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact573 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(T1Space (sp29)) :=
  propLogic12 _ _ _ Shared00.fact576 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact566 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(T2Space (sp29)) :=
  propLogic12 _ _ _ Shared00.fact578 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : TopologyByExample.DSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact811 Shared03.fact896 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact574 : TopologyByExample.DSpace (sp29) :=
  propLogic20 _ _ _ fact573 Shared00.fact557 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact579 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact572 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic12 _ _ _ Shared00.fact532 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact570 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact539 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact545 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition581 : Nonempty ℚ := by
  have h1352 : Nonempty ℚ := inferInstance
  exact h1352
private theorem fact582 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h1351 : Nonempty TopologyByExample.Telophase := condition7
  have _h1353 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact894 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact583 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic17 _ _ _ fact582 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(CompactSpace (sp67)) :=
  have _h1358 : Nonempty TopologyByExample.Telophase := condition7
  have _h1359 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact885 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact585 : ¬(CompactSpace (sp29)) :=
  propLogic17 _ _ _ fact584 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : ¬(LocallyCompactSpace (sp67)) :=
  have _h1364 : Nonempty TopologyByExample.Telophase := condition7
  have _h1365 : Nonempty ℚ := condition581
  propLogic88 _ _ _ Shared03.fact872 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact587 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic17 _ _ _ fact586 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(PrespectralSpace (sp67)) :=
  have _h1370 : Nonempty TopologyByExample.Telophase := condition7
  have _h1371 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact886 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact589 : ¬(PrespectralSpace (sp29)) :=
  propLogic17 _ _ _ fact588 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  have _h1376 : Nonempty TopologyByExample.Telophase := condition7
  have _h1377 : Nonempty ℚ := condition581
  propLogic57 _ _ _ _ _ Shared03.fact803 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic17 _ _ _ fact590 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h1382 : Nonempty TopologyByExample.Telophase := condition7
  have _h1383 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact899 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact593 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ _ fact592 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact582 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(Finite (sp29)) :=
  propLogic12 _ _ _ Shared00.fact561 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(Countable (sp67)) :=
  have _h1392 : Nonempty TopologyByExample.Telophase := condition7
  have _h1393 : Nonempty ℚ := condition581
  propLogic11 _ _ _ Shared00.fact722 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact597 : ¬(Countable (sp29)) :=
  propLogic17 _ _ _ fact596 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : FirstCountableTopology (sp67) :=
  propLogic19 _ _ _ Shared03.fact814 Shared03.fact898 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact599 : FirstCountableTopology (sp29) :=
  propLogic20 _ _ _ fact598 Shared00.fact564 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : SecondCountableTopology (sp67) :=
  propLogic19 _ _ _ Shared03.fact813 Shared03.fact902 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact601 : SecondCountableTopology (sp29) :=
  propLogic20 _ _ _ fact600 Shared00.fact571 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(BaireSpace (sp29)) :=
  propLogic12 _ _ _ Shared00.fact544 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : T0Space (sp67) :=
  propLogic19 _ _ _ Shared03.fact825 Shared03.fact903 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact604 : T0Space (sp29) :=
  propLogic20 _ _ _ fact603 Shared00.fact575 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact824 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact606 : ¬(T1Space (sp42)) :=
  propLogic59 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact607 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact817 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact608 : ¬(T2Space (sp42)) :=
  propLogic59 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact609 : TopologyByExample.DSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact896 Shared03.fact812 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact610 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact904 Shared03.fact831 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact611 : TopologyByExample.SoberSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact893 Shared03.fact823 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact612 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic59 _ _ _ Shared03.fact792 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact820 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact795 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact802 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact616 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact894 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact617 : ¬(CompactSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact885 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact618 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact872 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact619 : ¬(PrespectralSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact807 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact620 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact804 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact621 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1444 : Nonempty TopologyByExample.Telophase := condition7
  have _h1445 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic17 _ _ _ Shared00.fact1063 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact622 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic59 _ _ _ fact621 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact623 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1450 : Nonempty TopologyByExample.Telophase := condition7
  have _h1451 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic12 _ _ _ Shared01.fact1183 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact624 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic59 _ _ _ fact623 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact625 : ¬(Finite (sp52)) :=
  have _h1456 : Nonempty TopologyByExample.Telophase := condition7
  have _h1457 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic12 _ _ _ Shared03.fact149 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact626 : ¬(Finite (sp42)) :=
  propLogic59 _ _ _ fact625 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact627 : ¬(Countable (sp52)) :=
  have _h1462 : Nonempty TopologyByExample.Telophase := condition7
  have _h1463 : Nonempty TopologyByExample.NatTopScottSpace := condition383
  propLogic17 _ _ _ Shared00.fact722 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact628 : ¬(Countable (sp42)) :=
  propLogic59 _ _ _ fact627 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact629 : FirstCountableTopology (sp42) :=
  propLogic60 _ _ _ Shared03.fact898 Shared03.fact815 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact630 : SecondCountableTopology (sp42) :=
  propLogic60 _ _ _ Shared03.fact902 Shared03.fact821 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact631 : ¬(BaireSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact632 : T0Space (sp42) :=
  propLogic60 _ _ _ Shared03.fact903 Shared03.fact826 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact633 : TopologyByExample.TDSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact799 Shared03.fact900 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact634 : T1Space (sp67) :=
  propLogic19 _ _ _ Shared03.fact798 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1479 : Nonempty TopologyByExample.Telophase := condition7
  have _h1480 : Nonempty ℚ := condition581
  propLogic47 _ _ _ Shared00.fact1062 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact636 : ¬(T2Space (sp67)) :=
  have _h1483 : Nonempty TopologyByExample.Telophase := condition7
  have _h1484 : Nonempty ℚ := condition581
  propLogic11 _ _ _ Shared00.fact1065 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact637 : TopologyByExample.SoberSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact822 Shared03.fact893 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact638 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp67)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h1491 : Nonempty TopologyByExample.Telophase := condition7
  have _h1492 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact873 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h1495 : Nonempty TopologyByExample.Telophase := condition7
  have _h1496 : Nonempty ℚ := condition581
  propLogic75 _ _ _ _ _ Shared03.fact901 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h1499 : Nonempty TopologyByExample.Telophase := condition7
  have _h1500 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact875 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact642 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h1503 : Nonempty TopologyByExample.Telophase := condition7
  have _h1504 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact874 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1507 : Nonempty TopologyByExample.Telophase := condition7
  have _h1508 : Nonempty ℚ := condition581
  propLogic11 _ _ _ Shared00.fact1067 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact644 : ¬(Finite (sp67)) :=
  have _h1511 : Nonempty TopologyByExample.Telophase := condition7
  have _h1512 : Nonempty ℚ := condition581
  propLogic22 _ _ _ Shared03.fact897 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact645 : ¬(BaireSpace (sp67)) :=
  have _h1515 : Nonempty TopologyByExample.Telophase := condition7
  have _h1516 : Nonempty ℚ := condition581
  propLogic48 _ _ _ _ _ _ _ Shared03.fact882 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact646 : TopologyByExample.TDSpace (sp23) :=
  propLogic21 _ _ fact540 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition647 : Nonempty (sp44) := by
  have h1522 : Nonempty ℚ := condition581
  let : Nonempty ℚ := h1522
  have h1521 : Nonempty (sp44) := inferInstance
  exact h1521
private theorem fact648 : ¬(T1Space (sp23)) :=
  have _h1523 : Nonempty (sp44) := condition647
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1526 : Nonempty (sp44) := condition647
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact650 : ¬(T2Space (sp23)) :=
  have _h1529 : Nonempty (sp44) := condition647
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact651 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic14 _ _ fact544 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic14 _ _ fact545 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic14 _ _ fact546 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact547 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact655 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic14 _ _ fact548 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic14 _ _ fact549 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact657 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic14 _ _ fact550 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact658 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic14 _ _ fact551 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact659 : CompactSpace (sp23) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact660 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic14 _ _ fact553 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact661 : ¬(PrespectralSpace (sp23)) :=
  propLogic14 _ _ fact554 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact662 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic14 _ _ fact555 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact663 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic14 _ _ fact558 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1558 : Nonempty (sp44) := condition647
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact665 : ¬(Finite (sp23)) :=
  propLogic14 _ _ fact562 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact666 : ¬(Countable (sp23)) :=
  propLogic14 _ _ fact563 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact667 : FirstCountableTopology (sp23) :=
  propLogic21 _ _ fact564 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact668 : SecondCountableTopology (sp23) :=
  propLogic21 _ _ fact566 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact669 : ¬(BaireSpace (sp23)) :=
  propLogic14 _ _ fact567 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact670 : T0Space (sp23) :=
  propLogic21 _ _ fact568 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact671 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic14 _ _ fact569 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition672 : Nonempty (sp67) := by
  have h1577 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1577
  have h1578 : Nonempty ℚ := condition581
  let : Nonempty ℚ := h1578
  have h1576 : Nonempty (sp67) := inferInstance
  exact h1576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition673 : Nonempty (sp29) := by
  have h1579 : Nonempty (sp67) := condition672
  let : Nonempty (sp67) := h1579
  have h1575 : Nonempty (sp29) := inferInstance
  exact h1575
private theorem fact674 : ¬(T1Space (sp9)) :=
  have _h1580 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1583 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact676 : ¬(T2Space (sp9)) :=
  have _h1586 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact677 : TopologyByExample.DSpace (sp9) :=
  propLogic21 _ _ fact574 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic14 _ _ fact575 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic14 _ _ fact576 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact577 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic14 _ _ fact578 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic14 _ _ fact579 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ fact580 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact684 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic14 _ _ fact583 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact685 : CompactSpace (sp9) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact686 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic14 _ _ fact587 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact687 : ¬(PrespectralSpace (sp9)) :=
  propLogic14 _ _ fact589 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact688 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic14 _ _ fact591 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic14 _ _ fact593 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1615 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact691 : ¬(Finite (sp9)) :=
  propLogic14 _ _ fact595 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact692 : ¬(Countable (sp9)) :=
  propLogic14 _ _ fact597 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact693 : FirstCountableTopology (sp9) :=
  propLogic21 _ _ fact599 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact694 : SecondCountableTopology (sp9) :=
  propLogic21 _ _ fact601 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact695 : ¬(BaireSpace (sp9)) :=
  propLogic14 _ _ fact602 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact696 : T0Space (sp9) :=
  propLogic21 _ _ fact604 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact697 : TopologyByExample.TDSpace (sp51) :=
  propLogic21 _ _ fact633 («conditional_rule.open-extension-t-d» (X := (sp67)))
private theorem fact698 : TopologyByExample.TDSpace (sp32) :=
  propLogic79 _ _ _ Shared03.fact603 fact697 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact699 : ¬(T1Space (sp51)) :=
  have _h1635 : Nonempty (sp67) := condition672
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact700 : ¬(T1Space (sp32)) :=
  propLogic22 _ _ _ fact699 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact701 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic11 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact702 : ¬(T2Space (sp32)) :=
  propLogic11 _ _ _ Shared02.fact781 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact703 : TopologyByExample.DSpace (sp51) :=
  propLogic21 _ _ fact573 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact704 : TopologyByExample.DSpace (sp32) :=
  propLogic79 _ _ _ Shared03.fact589 fact703 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic11 _ _ _ Shared03.fact600 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic11 _ _ _ Shared03.fact601 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact707 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic11 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic11 _ _ _ Shared03.fact632 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic11 _ _ _ Shared03.fact617 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic11 _ _ _ Shared03.fact616 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact711 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic14 _ _ fact582 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact712 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic22 _ _ _ fact711 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact713 : CompactSpace (sp51) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact714 : CompactSpace (sp32) :=
  propLogic79 _ _ _ Shared03.fact580 fact713 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact715 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic14 _ _ fact586 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact716 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic22 _ _ _ fact715 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact717 : ¬(PrespectralSpace (sp51)) :=
  propLogic14 _ _ fact588 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact718 : ¬(PrespectralSpace (sp32)) :=
  propLogic22 _ _ _ fact717 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact719 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic14 _ _ fact590 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact720 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic22 _ _ _ fact719 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic14 _ _ fact592 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact722 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic22 _ _ _ fact721 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic11 _ _ _ Shared02.fact785 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact724 : ¬(Finite (sp32)) :=
  propLogic11 _ _ _ Shared02.fact766 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact725 : ¬(Countable (sp51)) :=
  propLogic14 _ _ fact596 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact726 : ¬(Countable (sp32)) :=
  propLogic22 _ _ _ fact725 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact727 : FirstCountableTopology (sp51) :=
  propLogic21 _ _ fact598 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact728 : FirstCountableTopology (sp32) :=
  propLogic79 _ _ _ Shared03.fact593 fact727 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact729 : SecondCountableTopology (sp51) :=
  propLogic21 _ _ fact600 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact730 : SecondCountableTopology (sp32) :=
  propLogic79 _ _ _ Shared03.fact592 fact729 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact731 : ¬(BaireSpace (sp32)) :=
  propLogic11 _ _ _ Shared03.fact576 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact732 : T0Space (sp51) :=
  propLogic21 _ _ fact603 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact733 : T0Space (sp32) :=
  propLogic79 _ _ _ Shared03.fact605 fact732 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact734 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic14 _ _ fact605 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition735 : Nonempty (sp42) := by
  have h1708 : Nonempty ℚ := condition581
  let : Nonempty ℚ := h1708
  have h1707 : Nonempty (sp42) := inferInstance
  exact h1707
private theorem fact736 : ¬(T1Space (sp22)) :=
  have _h1709 : Nonempty (sp42) := condition735
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1712 : Nonempty (sp42) := condition735
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact738 : ¬(T2Space (sp22)) :=
  have _h1715 : Nonempty (sp42) := condition735
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact739 : TopologyByExample.DSpace (sp22) :=
  propLogic21 _ _ fact609 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact740 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic21 _ _ fact610 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact741 : TopologyByExample.SoberSpace (sp22) :=
  propLogic21 _ _ fact611 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact742 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic14 _ _ fact612 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact743 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic14 _ _ fact613 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact744 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic14 _ _ fact614 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact745 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic14 _ _ fact615 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic14 _ _ fact616 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact747 : CompactSpace (sp22) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact748 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic14 _ _ fact618 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact749 : ¬(PrespectralSpace (sp22)) :=
  propLogic14 _ _ fact619 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact750 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic14 _ _ fact620 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact751 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic14 _ _ fact622 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact752 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1744 : Nonempty (sp42) := condition735
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact753 : ¬(Finite (sp22)) :=
  propLogic14 _ _ fact626 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact754 : ¬(Countable (sp22)) :=
  propLogic14 _ _ fact628 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact755 : FirstCountableTopology (sp22) :=
  propLogic21 _ _ fact629 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact756 : SecondCountableTopology (sp22) :=
  propLogic21 _ _ fact630 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact757 : ¬(BaireSpace (sp22)) :=
  propLogic14 _ _ fact631 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact758 : T0Space (sp22) :=
  propLogic21 _ _ fact632 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1759 : Nonempty (sp67) := condition672
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact760 : ¬(T2Space (sp51)) :=
  have _h1762 : Nonempty (sp67) := condition672
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact761 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic21 _ _ fact638 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact762 : TopologyByExample.SoberSpace (sp51) :=
  propLogic21 _ _ fact637 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact763 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic14 _ _ fact639 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact764 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic14 _ _ fact640 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic14 _ _ fact641 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic14 _ _ fact642 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1777 : Nonempty (sp67) := condition672
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact768 : ¬(Finite (sp51)) :=
  propLogic14 _ _ fact644 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact769 : ¬(BaireSpace (sp51)) :=
  propLogic14 _ _ fact645 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact770 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact573 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(T1Space (sp33)) :=
  propLogic59 _ _ _ Shared00.fact576 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact566 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(T2Space (sp33)) :=
  propLogic59 _ _ _ Shared00.fact578 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : TopologyByExample.DSpace (sp33) :=
  propLogic60 _ _ _ Shared03.fact811 Shared00.fact557 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact579 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact572 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic59 _ _ _ Shared00.fact532 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact570 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact539 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact545 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic60 _ _ _ Shared03.fact809 Shared00.fact555 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : CompactSpace (sp33) :=
  propLogic60 _ _ _ Shared03.fact805 Shared00.fact550 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : LocallyCompactSpace (sp33) :=
  propLogic60 _ _ _ Shared03.fact808 Shared00.fact567 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(PrespectralSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact793 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact803 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic61 _ _ _ Shared00.fact1063 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact582 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(Finite (sp33)) :=
  propLogic59 _ _ _ Shared00.fact561 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(Countable (sp33)) :=
  propLogic61 _ _ _ Shared00.fact722 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : FirstCountableTopology (sp33) :=
  propLogic60 _ _ _ Shared03.fact814 Shared00.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : SecondCountableTopology (sp33) :=
  propLogic60 _ _ _ Shared03.fact813 Shared00.fact571 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(BaireSpace (sp33)) :=
  propLogic59 _ _ _ Shared00.fact544 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : T0Space (sp33) :=
  propLogic60 _ _ _ Shared03.fact825 Shared00.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : TopologyByExample.TDSpace (sp63) :=
  propLogic18 _ _ _ Shared01.fact174 fact235 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition795 : Nonempty TopologyByExample.ErdosSpace := by
  have h1834 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1834
private theorem fact796 : ¬(T1Space (sp63)) :=
  have _h1835 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1836 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact237 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact797 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1839 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1840 : Nonempty Prop := condition239
  propLogic54 _ _ _ fact242 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact798 : ¬(T2Space (sp63)) :=
  have _h1843 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1844 : Nonempty Prop := condition239
  propLogic12 _ _ _ fact244 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact799 : TopologyByExample.DSpace (sp63) :=
  propLogic18 _ _ _ Shared01.fact170 fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact800 : TopologyByExample.WellFilteredSpace (sp63) :=
  have _h1849 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1850 : Nonempty Prop := condition239
  propLogic133 _ _ _ _ _ Shared01.fact177 fact233 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact801 : TopologyByExample.SoberSpace (sp63) :=
  propLogic18 _ _ _ Shared01.fact167 fact246 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact802 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1855 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1856 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact152 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact803 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1859 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1860 : Nonempty Prop := condition239
  propLogic44 _ _ _ _ _ Shared01.fact175 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact804 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1863 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1864 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact155 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact805 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1867 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1868 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact164 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact806 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1871 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1872 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact168 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact807 : ¬(CompactSpace (sp63)) :=
  have _h1875 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1876 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact166 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact808 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1879 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1880 : Nonempty Prop := condition239
  propLogic100 _ _ _ Shared01.fact163 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact809 : ¬(PrespectralSpace (sp63)) :=
  have _h1883 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1884 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact154 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact810 : TopologyByExample.CoherentSpace (sp63) :=
  have _h1887 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1888 : Nonempty Prop := condition239
  propLogic134 _ _ _ _ _ Shared01.fact165 fact233 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact811 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1891 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1892 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact173 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact812 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1895 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1896 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact150 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact813 : ¬(Finite (sp63)) :=
  have _h1899 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1900 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact171 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact814 : ¬(Countable (sp63)) :=
  have _h1903 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1904 : Nonempty Prop := condition239
  propLogic17 _ _ _ Shared01.fact169 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact815 : FirstCountableTopology (sp63) :=
  propLogic18 _ _ _ Shared01.fact172 fact486 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact816 : SecondCountableTopology (sp63) :=
  propLogic18 _ _ _ Shared01.fact159 fact485 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact817 : ¬(BaireSpace (sp63)) :=
  have _h1911 : Nonempty TopologyByExample.ErdosSpace := condition795
  have _h1912 : Nonempty Prop := condition239
  propLogic58 _ _ _ _ _ _ _ Shared01.fact158 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact818 : T0Space (sp63) :=
  propLogic18 _ _ _ Shared01.fact176 fact232 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact819 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic14 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition820 : Nonempty TopologyByExample.RealScottSpace := by
  have h1920 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1920
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition821 : Nonempty (sp26) := by
  have h1921 : Nonempty TopologyByExample.RealScottSpace := condition820
  let : Nonempty TopologyByExample.RealScottSpace := h1921
  have h1919 : Nonempty (sp26) := inferInstance
  exact h1919
private theorem fact822 : ¬(T1Space (sp6)) :=
  have _h1922 : Nonempty (sp26) := condition821
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp26)))
private theorem fact823 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1925 : Nonempty (sp26) := condition821
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp26)))
private theorem fact824 : ¬(T2Space (sp6)) :=
  have _h1928 : Nonempty (sp26) := condition821
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp26)))
private theorem fact825 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic14 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact826 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic14 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact827 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic14 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact828 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic13 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact829 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic26 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact830 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic14 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact831 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic14 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact832 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic21 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact833 : ¬(CompactSpace (sp6)) :=
  propLogic14 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact834 : LocallyCompactSpace (sp6) :=
  propLogic21 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact835 : ¬(PrespectralSpace (sp6)) :=
  propLogic14 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact836 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic14 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact837 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic14 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact838 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1957 : Nonempty (sp26) := condition821
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact839 : ¬(Finite (sp6)) :=
  propLogic14 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact840 : ¬(Countable (sp6)) :=
  propLogic14 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact841 : ¬(FirstCountableTopology (sp6)) :=
  propLogic14 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact842 : ¬(SecondCountableTopology (sp6)) :=
  propLogic14 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact843 : BaireSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact844 : T0Space (sp6) :=
  propLogic21 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact845 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact726 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact846 : ¬(T1Space (sp14)) :=
  propLogic59 _ _ _ Shared02.fact729 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact847 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact720 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact848 : ¬(T2Space (sp14)) :=
  propLogic59 _ _ _ Shared02.fact731 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact849 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact714 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact732 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact724 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic59 _ _ _ Shared02.fact694 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact697 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact704 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact856 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic60 _ _ _ Shared03.fact809 Shared02.fact711 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact857 : CompactSpace (sp14) :=
  propLogic60 _ _ _ Shared03.fact805 Shared02.fact708 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact858 : LocallyCompactSpace (sp14) :=
  propLogic60 _ _ _ Shared03.fact808 Shared02.fact721 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact859 : ¬(PrespectralSpace (sp14)) :=
  propLogic61 _ _ _ Shared03.fact793 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact860 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic61 _ _ _ Shared03.fact803 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact861 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic61 _ _ _ Shared00.fact1063 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact862 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic59 _ _ _ Shared02.fact739 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact863 : ¬(Finite (sp14)) :=
  propLogic59 _ _ _ Shared02.fact717 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact864 : ¬(Countable (sp14)) :=
  propLogic59 _ _ _ Shared02.fact713 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact865 : ¬(FirstCountableTopology (sp14)) :=
  propLogic59 _ _ _ Shared02.fact718 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact866 : ¬(SecondCountableTopology (sp14)) :=
  propLogic59 _ _ _ Shared02.fact723 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact867 : BaireSpace (sp14) :=
  propLogic60 _ _ _ Shared03.fact796 Shared02.fact703 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact868 : T0Space (sp14) :=
  propLogic60 _ _ _ Shared03.fact825 Shared02.fact728 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp37)))
private theorem fact869 : TopologyByExample.TDSpace (sp17) :=
  propLogic21 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact870 : ¬(T1Space (sp17)) :=
  have _h2022 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2025 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact872 : ¬(T2Space (sp17)) :=
  have _h2028 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact873 : TopologyByExample.DSpace (sp17) :=
  propLogic21 _ _ fact117 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic14 _ _ fact119 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic14 _ _ fact121 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic13 _ _ fact123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic26 _ _ _ fact125 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic14 _ _ fact127 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic14 _ _ fact129 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic21 _ _ fact131 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact881 : CompactSpace (sp17) :=
  propLogic21 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact882 : LocallyCompactSpace (sp17) :=
  propLogic21 _ _ fact134 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact883 : ¬(PrespectralSpace (sp17)) :=
  propLogic14 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic14 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic14 _ _ fact140 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2057 : Nonempty (sp40) := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact887 : ¬(Finite (sp17)) :=
  propLogic14 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact888 : ¬(Countable (sp17)) :=
  propLogic14 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact889 : ¬(FirstCountableTopology (sp17)) :=
  propLogic14 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact890 : ¬(SecondCountableTopology (sp17)) :=
  propLogic14 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact891 : BaireSpace (sp17) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact892 : T0Space (sp17) :=
  propLogic21 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact893 : CompactSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact805 Shared03.fact692 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : TopologyByExample.TDSpace (sp43) :=
  propLogic18 _ _ _ Shared03.fact1127 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact895 : T1Space (sp43) :=
  propLogic18 _ _ _ Shared03.fact1126 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition896 : Nonempty TopologyByExample.ThomasPlank := by
  have h2078 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h2078
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2079 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact898 : ¬(T2Space (sp43)) :=
  have _h2083 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2084 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact38 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact899 : TopologyByExample.DSpace (sp43) :=
  propLogic18 _ _ _ Shared03.fact1145 Shared03.fact29 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact900 : TopologyByExample.SoberSpace (sp43) :=
  propLogic18 _ _ _ Shared03.fact1148 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact901 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic4 _ _ fact900 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact902 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h2093 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2094 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact17 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h2097 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2098 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic55 _ _ _ _ _ Shared03.fact35 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h2101 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2102 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact19 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h2105 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact18 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact906 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic18 _ _ _ Shared03.fact1141 Shared03.fact27 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact907 : ¬(CompactSpace (sp43)) :=
  have _h2111 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2112 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic17 _ _ _ Shared03.fact1134 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact908 : LocallyCompactSpace (sp43) :=
  propLogic18 _ _ _ Shared03.fact1139 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact909 : PrespectralSpace (sp43) :=
  propLogic18 _ _ _ Shared03.fact1140 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h2119 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic43 _ _ _ _ _ Shared03.fact25 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h2123 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2124 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact34 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2127 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2128 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact15 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact913 : ¬(Finite (sp43)) :=
  have _h2131 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2132 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact30 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact914 : ¬(Countable (sp43)) :=
  have _h2135 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2136 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic12 _ _ _ Shared03.fact28 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact915 : ¬(FirstCountableTopology (sp43)) :=
  have _h2139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic23 _ _ Shared03.fact1122 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact916 : ¬(SecondCountableTopology (sp43)) :=
  have _h2142 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic23 _ _ Shared03.fact1147 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact917 : BaireSpace (sp43) :=
  have _h2145 : Nonempty TopologyByExample.ThomasPlank := condition896
  have _h2146 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition289
  propLogic52 _ _ _ _ _ _ _ Shared03.fact1131 Shared03.fact21 Shared03.fact23 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact918 : T0Space (sp43) :=
  propLogic18 _ _ _ Shared03.fact1149 Shared03.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact920 : ¬(T1Space (sp10)) :=
  propLogic59 _ _ _ Shared02.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact671 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact922 : ¬(T2Space (sp10)) :=
  propLogic59 _ _ _ Shared02.fact688 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact923 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact666 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact689 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact681 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact926 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic59 _ _ _ Shared02.fact649 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact674 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact650 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact653 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact930 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact697 Shared02.fact663 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact931 : CompactSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact692 Shared02.fact656 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact932 : LocallyCompactSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact696 Shared02.fact672 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact933 : PrespectralSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact694 Shared02.fact659 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact654 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact673 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact937 : ¬(Finite (sp10)) :=
  propLogic59 _ _ _ Shared02.fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact938 : ¬(Countable (sp10)) :=
  propLogic59 _ _ _ Shared02.fact664 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact939 : ¬(FirstCountableTopology (sp10)) :=
  propLogic61 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact940 : ¬(SecondCountableTopology (sp10)) :=
  propLogic59 _ _ _ Shared02.fact677 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : BaireSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact792 Shared02.fact652 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : T0Space (sp10) :=
  propLogic60 _ _ _ Shared03.fact717 Shared02.fact684 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition943 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2199 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2199
private theorem fact944 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h2200 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2201 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic22 _ _ _ Shared03.fact680 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2204 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2205 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic75 _ _ _ _ _ Shared03.fact708 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact946 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2208 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2209 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic22 _ _ _ Shared03.fact684 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2212 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2213 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic22 _ _ _ Shared03.fact683 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact948 : CompactSpace (sp50) :=
  propLogic19 _ _ _ Shared03.fact999 Shared03.fact692 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h2218 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2219 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic11 _ _ _ Shared01.fact767 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact950 : ¬(Finite (sp50)) :=
  have _h2222 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2223 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic11 _ _ _ Shared01.fact759 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact951 : ¬(Countable (sp50)) :=
  have _h2226 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  have _h2227 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic22 _ _ _ Shared03.fact699 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact952 : ¬(SecondCountableTopology (sp50)) :=
  have _h2230 : Nonempty TopologyByExample.PosetTwoZeros := condition943
  propLogic23 _ _ Shared03.fact710 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact953 : TopologyByExample.TDSpace (sp56) :=
  propLogic40 _ _ Shared03.fact1127 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact954 : ¬(T1Space (sp56)) :=
  have _h2235 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2238 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact956 : ¬(T2Space (sp56)) :=
  have _h2241 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact957 : TopologyByExample.DSpace (sp56) :=
  propLogic40 _ _ Shared03.fact1145 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact958 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ Shared03.fact1125 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact959 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact960 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic40 _ _ fact959 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact961 : TopologyByExample.SoberSpace (sp56) :=
  propLogic40 _ _ Shared03.fact1148 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic23 _ _ Shared03.fact1123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic98 _ _ _ Shared03.fact1146 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic39 _ _ Shared03.fact1129 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic39 _ _ Shared03.fact1128 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact966 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic40 _ _ Shared03.fact1141 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact967 : ¬(CompactSpace (sp56)) :=
  propLogic39 _ _ Shared03.fact1134 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact968 : LocallyCompactSpace (sp56) :=
  propLogic40 _ _ Shared03.fact1139 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact969 : PrespectralSpace (sp56) :=
  propLogic40 _ _ Shared03.fact1140 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact970 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact971 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic40 _ _ fact970 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ Shared03.fact1134 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic39 _ _ fact972 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2278 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact975 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ Shared03.fact1147 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact976 : ¬(Finite (sp56)) :=
  propLogic39 _ _ fact975 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact977 : ¬(Countable (sp56)) :=
  propLogic39 _ _ Shared03.fact1144 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact978 : ¬(FirstCountableTopology (sp56)) :=
  propLogic39 _ _ Shared03.fact1122 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact979 : ¬(SecondCountableTopology (sp56)) :=
  propLogic39 _ _ Shared03.fact1147 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact980 : BaireSpace (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact981 : T0Space (sp56) :=
  propLogic40 _ _ Shared03.fact1149 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact982 : TopologyByExample.TDSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1127 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact983 : ¬(T1Space (sp57)) :=
  have _h2297 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2300 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact985 : ¬(T2Space (sp57)) :=
  have _h2303 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact986 : TopologyByExample.DSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1145 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact987 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic40 _ _ fact959 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact988 : TopologyByExample.SoberSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1148 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact989 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic39 _ _ Shared03.fact1123 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact990 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic39 _ _ Shared03.fact1146 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic39 _ _ Shared03.fact1129 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact992 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic39 _ _ Shared03.fact1128 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact993 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1141 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact994 : CompactSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact995 : LocallyCompactSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1139 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact996 : PrespectralSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1140 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact997 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic40 _ _ fact970 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic39 _ _ fact972 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2332 : Nonempty TopologyByExample.ThomasPlank := condition896
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1000 : ¬(Finite (sp57)) :=
  propLogic39 _ _ fact975 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1001 : ¬(Countable (sp57)) :=
  propLogic39 _ _ Shared03.fact1144 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1002 : ¬(FirstCountableTopology (sp57)) :=
  propLogic39 _ _ Shared03.fact1122 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1003 : ¬(SecondCountableTopology (sp57)) :=
  propLogic39 _ _ Shared03.fact1147 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1004 : BaireSpace (sp57) :=
  propLogic40 _ _ Shared03.fact1131 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1005 : T0Space (sp57) :=
  propLogic40 _ _ Shared03.fact1149 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1006 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic14 _ _ fact569 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1007 : ¬(T1Space (sp8)) :=
  have _h2349 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2352 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1009 : ¬(T2Space (sp8)) :=
  have _h2355 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1010 : TopologyByExample.DSpace (sp8) :=
  propLogic21 _ _ fact574 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ fact575 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1012 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ fact576 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ fact577 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic26 _ _ _ fact578 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ fact579 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ fact580 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1017 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic14 _ _ fact583 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1018 : ¬(CompactSpace (sp8)) :=
  propLogic14 _ _ fact585 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1019 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ fact587 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1020 : ¬(PrespectralSpace (sp8)) :=
  propLogic14 _ _ fact589 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1021 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic14 _ _ fact591 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact593 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2384 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1024 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact595 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1025 : ¬(Countable (sp8)) :=
  propLogic14 _ _ fact597 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1026 : FirstCountableTopology (sp8) :=
  propLogic21 _ _ fact599 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1027 : SecondCountableTopology (sp8) :=
  propLogic21 _ _ fact601 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1028 : BaireSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1029 : T0Space (sp8) :=
  propLogic21 _ _ fact604 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1030 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic39 _ _ fact671 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1031 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1030 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1032 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic39 _ _ fact688 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1032 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact1034 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact1035 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h2411 : Nonempty (sp29) := condition673
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp29)))
private theorem fact1036 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic23 _ _ fact1035 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact1037 : ¬(T2Space (sp3)) :=
  propLogic34 _ _ _ fact1034 fact1036 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1038 : TopologyByExample.DSpace (sp3) :=
  propLogic40 _ _ fact677 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1039 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic39 _ _ fact678 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1040 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic39 _ _ fact679 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1041 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic23 _ _ fact680 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1042 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact681 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1043 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic39 _ _ fact682 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1044 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic39 _ _ fact683 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1045 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic39 _ _ fact684 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1046 : CompactSpace (sp3) :=
  propLogic40 _ _ fact685 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1047 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic39 _ _ fact686 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1048 : ¬(PrespectralSpace (sp3)) :=
  propLogic39 _ _ fact687 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic39 _ _ fact689 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1050 : PreconnectedSpace (sp3) :=
  propLogic3 _ _ fact1034 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1051 : ¬(IndiscreteTopology (sp3)) :=
  propLogic0 _ _ fact1049 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic42 _ _ _ fact1050 fact1051 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1053 : ¬(Finite (sp3)) :=
  propLogic39 _ _ fact691 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1054 : ¬(Countable (sp3)) :=
  propLogic39 _ _ fact692 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1055 : FirstCountableTopology (sp3) :=
  propLogic40 _ _ fact693 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1056 : SecondCountableTopology (sp3) :=
  propLogic40 _ _ fact694 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1057 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1058 : T0Space (sp3) :=
  propLogic40 _ _ fact696 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1059 : TopologyByExample.TDSpace (sp11) :=
  propLogic21 _ _ fact698 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1060 : Nonempty (CofiniteTopology ℕ) := by
  have h2462 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2462
  have h2461 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2462
    exact (inferInstance))
  exact h2461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1061 : Nonempty (sp32) := by
  have h2463 : Nonempty (CofiniteTopology ℕ) := condition1060
  let : Nonempty (CofiniteTopology ℕ) := h2463
  have h2460 : Nonempty (sp32) := inferInstance
  exact h2460
private theorem fact1062 : ¬(T1Space (sp11)) :=
  have _h2464 : Nonempty (sp32) := condition1061
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2467 : Nonempty (sp32) := condition1061
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1064 : ¬(T2Space (sp11)) :=
  have _h2470 : Nonempty (sp32) := condition1061
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1065 : TopologyByExample.DSpace (sp11) :=
  propLogic21 _ _ fact704 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1066 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact705 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1067 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact706 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1068 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ fact707 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic26 _ _ _ fact708 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact709 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact710 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1072 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic14 _ _ fact712 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1073 : CompactSpace (sp11) :=
  propLogic21 _ _ fact714 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1074 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic14 _ _ fact716 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1075 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ fact718 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1076 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ fact720 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1077 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact722 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1078 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2499 : Nonempty (sp32) := condition1061
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1079 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact724 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1080 : ¬(Countable (sp11)) :=
  propLogic14 _ _ fact726 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1081 : FirstCountableTopology (sp11) :=
  propLogic21 _ _ fact728 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1082 : SecondCountableTopology (sp11) :=
  propLogic21 _ _ fact730 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1083 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1084 : T0Space (sp11) :=
  propLogic21 _ _ fact733 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1085 : TopologyByExample.TDSpace (sp30) :=
  propLogic21 _ _ Shared00.fact737 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1086 : Nonempty (sp54) := by
  have h2517 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2517
  have h2518 : Nonempty TopologyByExample.NatUpperSpace := condition556
  let : Nonempty TopologyByExample.NatUpperSpace := h2518
  have h2516 : Nonempty (sp54) := inferInstance
  exact h2516
private theorem fact1087 : ¬(T1Space (sp30)) :=
  have _h2519 : Nonempty (sp54) := condition1086
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2522 : Nonempty (sp54) := condition1086
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1089 : ¬(T2Space (sp30)) :=
  have _h2525 : Nonempty (sp54) := condition1086
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1090 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact724 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1091 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact743 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact736 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic13 _ _ Shared00.fact704 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact733 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact705 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact710 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1097 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic21 _ _ Shared00.fact718 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1098 : CompactSpace (sp30) :=
  propLogic21 _ _ Shared00.fact714 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1099 : LocallyCompactSpace (sp30) :=
  propLogic21 _ _ Shared00.fact731 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1100 : ¬(PrespectralSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact715 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1101 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic14 _ _ Shared00.fact712 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic14 _ _ fact557 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2554 : Nonempty (sp54) := condition1086
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1104 : ¬(Finite (sp30)) :=
  propLogic14 _ _ fact561 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1105 : ¬(Countable (sp30)) :=
  propLogic14 _ _ Shared00.fact723 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1106 : FirstCountableTopology (sp30) :=
  propLogic21 _ _ Shared00.fact727 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1107 : SecondCountableTopology (sp30) :=
  propLogic21 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1108 : BaireSpace (sp30) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1109 : T0Space (sp30) :=
  propLogic21 _ _ Shared00.fact739 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ fact770 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1111 : Nonempty (sp33) := by
  have h2572 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h2572
  have h2571 : Nonempty (sp33) := inferInstance
  exact h2571
private theorem fact1112 : ¬(T1Space (sp12)) :=
  have _h2573 : Nonempty (sp33) := condition1111
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2576 : Nonempty (sp33) := condition1111
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1114 : ¬(T2Space (sp12)) :=
  have _h2579 : Nonempty (sp33) := condition1111
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1115 : TopologyByExample.DSpace (sp12) :=
  propLogic21 _ _ fact774 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1116 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic14 _ _ fact775 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1117 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic14 _ _ fact776 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1118 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic13 _ _ fact777 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1119 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic26 _ _ _ fact778 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1120 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ fact779 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1121 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ fact780 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1122 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic21 _ _ fact781 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1123 : CompactSpace (sp12) :=
  propLogic21 _ _ fact782 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1124 : LocallyCompactSpace (sp12) :=
  propLogic21 _ _ fact783 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1125 : ¬(PrespectralSpace (sp12)) :=
  propLogic14 _ _ fact784 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1126 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic14 _ _ fact785 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1127 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic14 _ _ fact786 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1128 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2608 : Nonempty (sp33) := condition1111
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1129 : ¬(Finite (sp12)) :=
  propLogic14 _ _ fact788 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1130 : ¬(Countable (sp12)) :=
  propLogic14 _ _ fact789 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1131 : FirstCountableTopology (sp12) :=
  propLogic21 _ _ fact790 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1132 : SecondCountableTopology (sp12) :=
  propLogic21 _ _ fact791 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1133 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1134 : T0Space (sp12) :=
  propLogic21 _ _ fact793 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1135 : TopologyByExample.TDSpace (sp58) :=
  propLogic40 _ _ Shared03.fact799 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1136 : ¬(T1Space (sp58)) :=
  have _h2625 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1137 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2628 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1138 : ¬(T2Space (sp58)) :=
  have _h2631 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1139 : TopologyByExample.DSpace (sp58) :=
  propLogic40 _ _ Shared03.fact811 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1140 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic40 _ _ Shared00.fact1066 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1141 : TopologyByExample.SoberSpace (sp58) :=
  propLogic40 _ _ Shared03.fact822 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1142 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic39 _ _ Shared03.fact800 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1143 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic39 _ _ Shared03.fact819 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1144 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic39 _ _ Shared03.fact794 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1145 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic39 _ _ Shared03.fact801 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1146 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic40 _ _ Shared03.fact809 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1147 : CompactSpace (sp58) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1148 : LocallyCompactSpace (sp58) :=
  propLogic40 _ _ Shared03.fact808 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1149 : ¬(PrespectralSpace (sp58)) :=
  propLogic39 _ _ Shared03.fact793 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1150 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic39 _ _ Shared03.fact803 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1151 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic39 _ _ Shared00.fact1063 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1152 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2660 : Nonempty TopologyByExample.Telophase := condition7
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1153 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic49 _ _ _ Shared00.fact719 Shared00.fact721 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1154 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic30 _ _ _ Shared03.fact825 fact1153 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1155 : ¬(Finite (sp58)) :=
  propLogic39 _ _ fact1154 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1156 : ¬(Countable (sp58)) :=
  propLogic39 _ _ Shared00.fact722 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1157 : FirstCountableTopology (sp58) :=
  propLogic40 _ _ Shared03.fact814 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1158 : SecondCountableTopology (sp58) :=
  propLogic40 _ _ Shared03.fact813 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1159 : BaireSpace (sp58) :=
  propLogic40 _ _ Shared03.fact796 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1160 : T0Space (sp58) :=
  propLogic40 _ _ Shared03.fact825 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1161 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact942 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1162 : Nonempty (sp66) := by
  have h2681 : Nonempty (sp66) := inferInstance
  exact h2681
private theorem fact1163 : ¬(T1Space (sp46)) :=
  have _h2682 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1164 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2685 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1165 : ¬(T2Space (sp46)) :=
  have _h2688 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1166 : TopologyByExample.DSpace (sp46) :=
  propLogic40 _ _ Shared02.fact938 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1167 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic40 _ _ Shared02.fact937 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1168 : TopologyByExample.SoberSpace (sp46) :=
  propLogic40 _ _ Shared02.fact936 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic23 _ _ Shared02.fact926 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1170 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic62 _ _ _ Shared02.fact941 Shared02.fact938 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1171 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact930 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1172 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact929 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1173 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact927 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1174 : ¬(CompactSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact933 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1175 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact928 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1176 : ¬(PrespectralSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact934 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1177 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic40 _ _ Shared02.fact932 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic39 _ _ Shared02.fact946 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1179 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2717 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1180 : ¬(Finite (sp46)) :=
  propLogic39 _ _ Shared02.fact939 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1181 : ¬(Countable (sp46)) :=
  propLogic39 _ _ Shared02.fact925 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1182 : FirstCountableTopology (sp46) :=
  propLogic40 _ _ Shared02.fact940 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1183 : SecondCountableTopology (sp46) :=
  propLogic40 _ _ Shared02.fact924 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1184 : BaireSpace (sp46) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1185 : T0Space (sp46) :=
  propLogic40 _ _ Shared02.fact921 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1186 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact942 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact1187 : ¬(T1Space (sp48)) :=
  have _h2734 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1188 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2737 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1189 : ¬(T2Space (sp48)) :=
  have _h2740 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1190 : TopologyByExample.DSpace (sp48) :=
  propLogic40 _ _ Shared02.fact938 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1191 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic40 _ _ Shared02.fact937 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1192 : TopologyByExample.SoberSpace (sp48) :=
  propLogic40 _ _ Shared02.fact936 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1193 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic39 _ _ Shared02.fact926 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1194 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic40 _ _ Shared02.fact941 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact930 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact929 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1197 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact927 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1198 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1199 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact928 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1200 : ¬(PrespectralSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact934 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1201 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic40 _ _ Shared02.fact932 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact946 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2769 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1204 : ¬(Finite (sp48)) :=
  propLogic39 _ _ Shared02.fact939 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1205 : ¬(Countable (sp48)) :=
  propLogic39 _ _ Shared02.fact925 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1206 : FirstCountableTopology (sp48) :=
  propLogic40 _ _ Shared02.fact940 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1207 : SecondCountableTopology (sp48) :=
  propLogic40 _ _ Shared02.fact924 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1208 : ¬(BaireSpace (sp48)) :=
  propLogic39 _ _ Shared02.fact931 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1209 : T0Space (sp48) :=
  propLogic40 _ _ Shared02.fact921 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1210 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic39 _ _ fact1186 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1211 : ¬(T1Space (sp24)) :=
  propLogic1 _ _ fact1210 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp24)))
private theorem fact1212 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp24)) :=
  propLogic1 _ _ fact1211 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp24)))
private theorem fact1213 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp24)))
private theorem fact1214 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1215 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h2796 : Nonempty (sp66) := condition1162
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1216 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic23 _ _ fact1215 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1217 : ¬(T2Space (sp24)) :=
  propLogic34 _ _ _ fact1214 fact1216 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1218 : TopologyByExample.DSpace (sp24) :=
  propLogic40 _ _ fact1190 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1219 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic40 _ _ fact1191 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1220 : TopologyByExample.SoberSpace (sp24) :=
  propLogic40 _ _ fact1192 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1221 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic23 _ _ fact1193 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1222 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic62 _ _ _ fact1194 fact1190 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1223 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic39 _ _ fact1195 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1224 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic39 _ _ fact1196 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1225 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic39 _ _ fact1197 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1226 : CompactSpace (sp24) :=
  propLogic40 _ _ fact1198 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1227 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic39 _ _ fact1199 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1228 : ¬(PrespectralSpace (sp24)) :=
  propLogic39 _ _ fact1200 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1229 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic40 _ _ fact1201 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1230 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic39 _ _ fact1202 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1231 : PreconnectedSpace (sp24) :=
  propLogic3 _ _ fact1214 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp24)))
private theorem fact1232 : ¬(IndiscreteTopology (sp24)) :=
  propLogic0 _ _ fact1230 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp24)))
private theorem fact1233 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic42 _ _ _ fact1231 fact1232 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp24)))
private theorem fact1234 : ¬(Finite (sp24)) :=
  propLogic39 _ _ fact1204 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1235 : ¬(Countable (sp24)) :=
  propLogic39 _ _ fact1205 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1236 : FirstCountableTopology (sp24) :=
  propLogic40 _ _ fact1206 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1237 : SecondCountableTopology (sp24) :=
  propLogic40 _ _ fact1207 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1238 : BaireSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1239 : T0Space (sp24) :=
  propLogic40 _ _ fact1209 («conditional_rule.closed-extension-t0» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1240 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2848 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2849 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2848
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2849
  have h2847 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2848
    let h_nonempty := h2849
    exact (inferInstance))
  exact h2847
private theorem fact1241 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2846 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2850 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic12 _ _ _ Shared03.fact74 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1242 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2853 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2853
  have h2854 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2854
  have h2852 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2852
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp7)) :=
  have _h2855 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2856 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1241 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1244 : ¬(T1Space (sp7)) :=
  have _h2859 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2860 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact405 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2863 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2864 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic88 _ _ _ Shared02.fact399 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1246 : ¬(T2Space (sp7)) :=
  have _h2867 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2868 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact406 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1247 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2872 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2873 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic12 _ _ _ Shared03.fact56 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1248 : ¬(TopologyByExample.DSpace (sp7)) :=
  have _h2875 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2876 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1247 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2880 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2881 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic44 _ _ _ _ _ Shared03.fact180 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1250 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  have _h2883 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic25 _ _ _ _ _ fact1249 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1251 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2888 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2889 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic17 _ _ _ Shared03.fact181 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  have _h2891 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2892 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1251 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1253 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2896 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2897 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic17 _ _ _ Shared03.fact481 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1254 : ¬(AlexandrovDiscrete (sp7)) :=
  have _h2899 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2900 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1253 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1255 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2904 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2905 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic44 _ _ _ _ _ Shared03.fact170 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1256 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  have _h2907 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2908 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic25 _ _ _ _ _ fact1255 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1257 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2912 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2913 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic17 _ _ _ Shared03.fact87 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1258 : ¬(TopologyByExample.BSpace (sp7)) :=
  have _h2915 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2916 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1257 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1259 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2920 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2921 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic17 _ _ _ Shared03.fact86 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp7)) :=
  have _h2923 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2924 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1259 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1261 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ Shared03.fact126 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1262 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic19 _ _ _ fact1261 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1263 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ Shared03.fact489 Shared03.fact47 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1264 : CompactSpace (sp7) :=
  propLogic19 _ _ _ fact1263 Shared02.fact391 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1265 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ Shared03.fact125 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1266 : LocallyCompactSpace (sp7) :=
  propLogic19 _ _ _ fact1265 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1267 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2940 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2941 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic12 _ _ _ Shared03.fact39 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1268 : ¬(PrespectralSpace (sp7)) :=
  have _h2943 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2944 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1267 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1269 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  have _h2947 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2948 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic46 _ _ _ _ _ Shared03.fact99 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1270 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  have _h2951 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2952 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact400 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1271 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2955 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact409 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1272 : ¬(Finite (sp7)) :=
  have _h2959 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2960 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact397 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1273 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ Shared03.fact138 Shared03.fact54 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1274 : Countable (sp7) :=
  propLogic19 _ _ _ fact1273 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1275 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2968 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic23 _ _ Shared03.fact152 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1276 : ¬(FirstCountableTopology (sp7)) :=
  have _h2970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic23 _ _ fact1275 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1277 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2974 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic23 _ _ Shared03.fact175 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1278 : ¬(SecondCountableTopology (sp7)) :=
  have _h2976 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic23 _ _ fact1277 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1279 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2980 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  have _h2981 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic58 _ _ _ _ _ _ _ Shared03.fact483 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1280 : ¬(BaireSpace (sp7)) :=
  have _h2983 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1242
  have _h2984 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic45 _ _ _ _ _ _ _ fact1279 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1281 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ Shared03.fact193 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1282 : T0Space (sp7) :=
  propLogic19 _ _ _ fact1281 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1283 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2992 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h2993 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic22 _ _ _ Shared03.fact74 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1284 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2996 : Nonempty (CofiniteTopology ℕ) := condition1060
  let : Nonempty (CofiniteTopology ℕ) := h2996
  have h2997 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2997
  have h2995 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2995
private theorem fact1285 : ¬(TopologyByExample.TDSpace (sp21)) :=
  have _h2998 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h2999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1283 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1286 : ¬(T1Space (sp21)) :=
  have _h3002 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact405 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3006 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic88 _ _ _ Shared02.fact399 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1288 : ¬(T2Space (sp21)) :=
  have _h3010 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3011 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact406 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1289 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3015 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3016 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic22 _ _ _ Shared03.fact56 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1290 : ¬(TopologyByExample.DSpace (sp21)) :=
  have _h3018 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3019 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1289 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1291 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3023 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3024 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic25 _ _ _ _ _ Shared03.fact600 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  have _h3026 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3027 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic25 _ _ _ _ _ fact1291 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3031 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3032 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic11 _ _ _ Shared03.fact601 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1294 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  have _h3034 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3035 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1293 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1295 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3039 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3040 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic11 _ _ _ Shared03.fact614 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1296 : ¬(AlexandrovDiscrete (sp21)) :=
  have _h3042 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3043 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1295 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1297 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3047 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3048 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic25 _ _ _ _ _ Shared03.fact632 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1298 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  have _h3050 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic25 _ _ _ _ _ fact1297 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1299 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3055 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3056 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic11 _ _ _ Shared03.fact617 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1300 : ¬(TopologyByExample.BSpace (sp21)) :=
  have _h3058 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3059 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1299 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1301 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3063 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3064 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic11 _ _ _ Shared03.fact616 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1302 : ¬(TopologyByExample.CSpace (sp21)) :=
  have _h3066 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3067 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1301 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1303 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact586 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ _ fact1303 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact580 Shared03.fact47 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1306 : CompactSpace (sp21) :=
  propLogic19 _ _ _ fact1305 Shared02.fact391 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact585 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1308 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ _ fact1307 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3083 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3084 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic22 _ _ _ Shared03.fact39 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1310 : ¬(PrespectralSpace (sp21)) :=
  have _h3086 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic11 _ _ _ fact1309 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  have _h3090 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3091 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic46 _ _ _ _ _ Shared03.fact99 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  have _h3094 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3095 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact400 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3098 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3099 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact409 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1314 : ¬(Finite (sp21)) :=
  have _h3102 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3103 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic22 _ _ _ Shared02.fact397 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact572 Shared03.fact54 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1316 : Countable (sp21) :=
  propLogic19 _ _ _ fact1315 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact593 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1318 : FirstCountableTopology (sp21) :=
  propLogic19 _ _ _ fact1317 Shared02.fact398 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact592 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1320 : SecondCountableTopology (sp21) :=
  propLogic19 _ _ _ fact1319 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1321 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3119 : Nonempty (CofiniteTopology ℕ) := condition1060
  have _h3120 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1240
  propLogic45 _ _ _ _ _ _ _ Shared03.fact576 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1322 : ¬(BaireSpace (sp21)) :=
  have _h3122 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1284
  have _h3123 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition342
  propLogic45 _ _ _ _ _ _ _ fact1321 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1323 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ Shared03.fact605 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1324 : T0Space (sp21) :=
  propLogic19 _ _ _ fact1323 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1325 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact75 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1326 : ¬(T1Space (sp20)) :=
  propLogic11 _ _ _ Shared03.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact66 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1328 : ¬(T2Space (sp20)) :=
  propLogic11 _ _ _ Shared03.fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1329 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact57 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact79 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1331 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact73 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1332 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic11 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic22 _ _ _ Shared03.fact861 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact43 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic22 _ _ _ Shared03.fact839 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1336 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic79 _ _ _ Shared03.fact53 Shared03.fact851 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1337 : CompactSpace (sp20) :=
  propLogic79 _ _ _ Shared03.fact48 Shared01.fact798 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1338 : LocallyCompactSpace (sp20) :=
  propLogic79 _ _ _ Shared03.fact67 Shared03.fact850 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1339 : ¬(PrespectralSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact49 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1340 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic22 _ _ _ Shared03.fact846 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact69 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact80 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1343 : ¬(Finite (sp20)) :=
  propLogic11 _ _ _ Shared03.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1344 : Countable (sp20) :=
  propLogic79 _ _ _ Shared03.fact55 Shared03.fact854 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1345 : FirstCountableTopology (sp20) :=
  propLogic79 _ _ _ Shared03.fact64 Shared03.fact858 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1346 : SecondCountableTopology (sp20) :=
  propLogic79 _ _ _ Shared03.fact70 Shared03.fact853 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1347 : BaireSpace (sp20) :=
  propLogic79 _ _ _ Shared03.fact44 Shared03.fact843 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1348 : T0Space (sp20) :=
  propLogic79 _ _ _ Shared03.fact76 Shared03.fact867 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1349 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact74 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1350 : ¬(T1Space (sp59)) :=
  propLogic22 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1351 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic11 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1352 : ¬(T2Space (sp59)) :=
  propLogic11 _ _ _ Shared02.fact781 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1353 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact56 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1354 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic11 _ _ _ Shared03.fact600 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1355 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic11 _ _ _ Shared03.fact601 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic11 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic11 _ _ _ Shared03.fact632 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1358 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic11 _ _ _ Shared03.fact617 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1359 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic11 _ _ _ Shared03.fact616 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1360 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic79 _ _ _ Shared03.fact586 Shared03.fact52 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1361 : CompactSpace (sp59) :=
  propLogic79 _ _ _ Shared03.fact580 Shared03.fact47 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1362 : LocallyCompactSpace (sp59) :=
  propLogic79 _ _ _ Shared03.fact585 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1363 : ¬(PrespectralSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact39 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1364 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic79 _ _ _ Shared01.fact16 Shared03.fact45 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1365 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact68 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1366 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic11 _ _ _ Shared02.fact785 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1367 : ¬(Finite (sp59)) :=
  propLogic11 _ _ _ Shared02.fact766 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1368 : Countable (sp59) :=
  propLogic79 _ _ _ Shared03.fact572 Shared03.fact54 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1369 : FirstCountableTopology (sp59) :=
  propLogic79 _ _ _ Shared03.fact593 Shared03.fact63 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1370 : SecondCountableTopology (sp59) :=
  propLogic79 _ _ _ Shared03.fact592 Shared03.fact62 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1371 : ¬(BaireSpace (sp59)) :=
  propLogic11 _ _ _ Shared03.fact576 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1372 : T0Space (sp59) :=
  propLogic79 _ _ _ Shared03.fact605 Shared03.fact58 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1373 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic12 _ _ _ Shared03.fact74 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1374 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic11 _ _ _ fact1373 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1375 : ¬(T1Space (sp13)) :=
  propLogic22 _ _ _ Shared03.fact499 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1376 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact705 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1377 : ¬(T2Space (sp13)) :=
  propLogic22 _ _ _ Shared03.fact720 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1378 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact144 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1379 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact712 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1380 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact713 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1381 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic12 _ _ _ Shared03.fact41 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1382 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic11 _ _ _ fact1381 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1383 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact230 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1384 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic11 _ _ _ fact1383 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1385 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic12 _ _ _ Shared03.fact40 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic11 _ _ _ fact1385 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1387 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact209 Shared03.fact50 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1388 : TopologyByExample.CSpace (sp13) :=
  propLogic79 _ _ _ fact1387 Shared03.fact995 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1389 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact220 Shared03.fact52 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1390 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic79 _ _ _ fact1389 Shared03.fact129 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1391 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact211 Shared03.fact47 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1392 : CompactSpace (sp13) :=
  propLogic79 _ _ _ fact1391 Shared03.fact490 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1393 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact219 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1394 : LocallyCompactSpace (sp13) :=
  propLogic79 _ _ _ fact1393 Shared03.fact128 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1395 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic12 _ _ _ Shared03.fact39 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1396 : ¬(PrespectralSpace (sp13)) :=
  propLogic11 _ _ _ fact1395 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1397 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact210 Shared03.fact45 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1398 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic79 _ _ _ fact1397 Shared02.fact372 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1399 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact215 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1400 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic11 _ _ _ fact1399 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1401 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact724 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1402 : ¬(Finite (sp13)) :=
  propLogic22 _ _ _ Shared03.fact702 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1403 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact223 Shared03.fact54 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1404 : Countable (sp13) :=
  propLogic79 _ _ _ fact1403 Shared03.fact139 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1405 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact227 Shared03.fact63 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1406 : FirstCountableTopology (sp13) :=
  propLogic79 _ _ _ fact1405 Shared03.fact629 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1407 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact222 Shared03.fact62 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1408 : SecondCountableTopology (sp13) :=
  propLogic79 _ _ _ fact1407 Shared03.fact634 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1409 : ¬(BaireSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact686 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1410 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact221 Shared03.fact58 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1411 : T0Space (sp13) :=
  propLogic79 _ _ _ fact1410 Shared03.fact194 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact75 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1413 : ¬(T1Space (sp15)) :=
  propLogic17 _ _ _ Shared03.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact66 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1415 : ¬(T2Space (sp15)) :=
  propLogic17 _ _ _ Shared03.fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1416 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact57 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact79 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact73 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic17 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic12 _ _ _ Shared03.fact230 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact43 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1422 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ Shared03.fact50 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1423 : TopologyByExample.CSpace (sp15) :=
  propLogic20 _ _ _ fact1422 Shared03.fact209 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1424 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic20 _ _ _ Shared03.fact53 Shared03.fact220 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1425 : CompactSpace (sp15) :=
  propLogic20 _ _ _ Shared03.fact48 Shared03.fact211 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1426 : LocallyCompactSpace (sp15) :=
  propLogic20 _ _ _ Shared03.fact67 Shared03.fact219 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1427 : ¬(PrespectralSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact49 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1428 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic20 _ _ _ Shared03.fact46 Shared03.fact210 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1429 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact69 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1430 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic17 _ _ _ Shared03.fact80 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1431 : ¬(Finite (sp15)) :=
  propLogic17 _ _ _ Shared03.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1432 : Countable (sp15) :=
  propLogic20 _ _ _ Shared03.fact55 Shared03.fact223 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1433 : FirstCountableTopology (sp15) :=
  propLogic20 _ _ _ Shared03.fact64 Shared03.fact227 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1434 : SecondCountableTopology (sp15) :=
  propLogic20 _ _ _ Shared03.fact70 Shared03.fact222 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1435 : BaireSpace (sp15) :=
  propLogic20 _ _ _ Shared03.fact44 Shared03.fact208 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1436 : T0Space (sp15) :=
  propLogic20 _ _ _ Shared03.fact76 Shared03.fact221 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1437 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact942 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1438 : ¬(T1Space (sp36)) :=
  propLogic11 _ _ _ Shared03.fact381 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic11 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1440 : ¬(T2Space (sp36)) :=
  propLogic11 _ _ _ Shared03.fact382 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1441 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic11 _ _ _ Shared03.fact371 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1442 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic11 _ _ _ Shared03.fact378 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1443 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic11 _ _ _ Shared03.fact379 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic22 _ _ _ Shared02.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1445 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic79 _ _ _ Shared03.fact375 Shared02.fact941 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact930 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1448 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact927 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1449 : ¬(CompactSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact933 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1450 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact928 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1451 : ¬(PrespectralSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact934 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1452 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic79 _ _ _ Shared03.fact365 Shared02.fact932 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact946 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic11 _ _ _ Shared03.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1455 : ¬(Finite (sp36)) :=
  propLogic11 _ _ _ Shared03.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1456 : ¬(Countable (sp36)) :=
  propLogic11 _ _ _ Shared03.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1457 : FirstCountableTopology (sp36) :=
  propLogic79 _ _ _ Shared03.fact373 Shared02.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1458 : ¬(SecondCountableTopology (sp36)) :=
  propLogic11 _ _ _ Shared03.fact377 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1459 : ¬(BaireSpace (sp36)) :=
  propLogic22 _ _ _ Shared02.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1460 : T0Space (sp36) :=
  propLogic79 _ _ _ Shared03.fact376 Shared02.fact921 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (sp66)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact942 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1462 : ¬(T1Space (sp39)) :=
  propLogic11 _ _ _ Shared03.fact981 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact967 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1464 : ¬(T2Space (sp39)) :=
  propLogic11 _ _ _ Shared03.fact983 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1465 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact959 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact974 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1467 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact975 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1468 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic22 _ _ _ Shared02.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1469 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic79 _ _ _ Shared02.fact1046 Shared02.fact941 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact930 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1472 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact927 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1473 : ¬(CompactSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact933 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1474 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact928 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1475 : ¬(PrespectralSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact934 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1476 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic79 _ _ _ Shared01.fact269 Shared02.fact932 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact946 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact987 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1479 : ¬(Finite (sp39)) :=
  propLogic11 _ _ _ Shared03.fact966 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1480 : ¬(Countable (sp39)) :=
  propLogic22 _ _ _ Shared02.fact925 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1481 : FirstCountableTopology (sp39) :=
  propLogic79 _ _ _ Shared03.fact962 Shared02.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1482 : SecondCountableTopology (sp39) :=
  propLogic79 _ _ _ Shared03.fact969 Shared02.fact924 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1483 : ¬(BaireSpace (sp39)) :=
  propLogic22 _ _ _ Shared02.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1484 : T0Space (sp39) :=
  propLogic79 _ _ _ Shared03.fact973 Shared02.fact921 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp66)))
private theorem fact1485 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact942 («conditional_rule.sum-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1486 : ¬(T1Space (sp35)) :=
  propLogic11 _ _ _ Shared02.fact405 («conditional_rule.sum-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic11 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1488 : ¬(T2Space (sp35)) :=
  propLogic11 _ _ _ Shared02.fact406 («conditional_rule.sum-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1489 : TopologyByExample.DSpace (sp35) :=
  propLogic79 _ _ _ Shared02.fact396 Shared02.fact938 («conditional_rule.sum-d-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1490 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic79 _ _ _ Shared02.fact408 Shared02.fact937 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1491 : TopologyByExample.SoberSpace (sp35) :=
  propLogic79 _ _ _ Shared02.fact402 Shared02.fact936 («conditional_rule.sum-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic22 _ _ _ Shared02.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1493 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic36 _ _ _ Shared02.fact389 Shared02.fact396 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1494 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic79 _ _ _ fact1493 Shared02.fact941 («conditional_rule.sum-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1495 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact930 («conditional_rule.sum-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1497 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact927 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1498 : ¬(CompactSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact933 («conditional_rule.sum-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact928 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1500 : ¬(PrespectralSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact934 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1501 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic11 _ _ _ Shared03.fact99 («conditional_rule.sum-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic11 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1503 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic11 _ _ _ Shared02.fact409 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1504 : ¬(Finite (sp35)) :=
  propLogic11 _ _ _ Shared02.fact397 («conditional_rule.sum-finite» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1505 : ¬(Countable (sp35)) :=
  propLogic22 _ _ _ Shared02.fact925 («conditional_rule.sum-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1506 : FirstCountableTopology (sp35) :=
  propLogic79 _ _ _ Shared02.fact398 Shared02.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1507 : SecondCountableTopology (sp35) :=
  propLogic79 _ _ _ Shared02.fact401 Shared02.fact924 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1508 : ¬(BaireSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1509 : T0Space (sp35) :=
  propLogic79 _ _ _ Shared03.fact190 Shared02.fact921 («conditional_rule.sum-t0» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp66)))
private theorem fact1510 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic11 _ _ _ Shared01.fact302 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1511 : ¬(T1Space (sp38)) :=
  propLogic11 _ _ _ Shared01.fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1512 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic11 _ _ _ Shared01.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1513 : ¬(T2Space (sp38)) :=
  propLogic11 _ _ _ Shared01.fact305 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1514 : TopologyByExample.DSpace (sp38) :=
  propLogic79 _ _ _ Shared01.fact296 Shared02.fact938 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1515 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic79 _ _ _ Shared01.fact307 Shared02.fact937 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1516 : TopologyByExample.SoberSpace (sp38) :=
  propLogic79 _ _ _ Shared01.fact301 Shared02.fact936 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1517 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic11 _ _ _ Shared01.fact290 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1518 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic79 _ _ _ Shared01.fact299 Shared02.fact941 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1519 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact930 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1520 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1521 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact927 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1522 : ¬(CompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact933 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1523 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact928 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1524 : ¬(PrespectralSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact934 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1525 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic79 _ _ _ Shared01.fact294 Shared02.fact932 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1526 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact946 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1527 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic11 _ _ _ Shared01.fact308 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1528 : ¬(Finite (sp38)) :=
  propLogic11 _ _ _ Shared01.fact297 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1529 : ¬(Countable (sp38)) :=
  propLogic11 _ _ _ Shared01.fact295 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1530 : ¬(FirstCountableTopology (sp38)) :=
  propLogic11 _ _ _ Shared01.fact289 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1531 : ¬(SecondCountableTopology (sp38)) :=
  propLogic11 _ _ _ Shared01.fact300 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1532 : ¬(BaireSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1533 : T0Space (sp38) :=
  propLogic79 _ _ _ Shared01.fact303 Shared02.fact921 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp66)))
private theorem fact1534 : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact1535 : TopologyByExample.TDSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic3 _ _ fact1534 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1536 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared01.fact243 fact1535 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1537 : TopologyByExample.TDSpace (sp2) :=
  propLogic19 _ _ _ fact1536 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1538 : T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared01.fact242 fact1534 («conditional_rule.sum-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1539 : T1Space (sp2) :=
  propLogic19 _ _ _ fact1538 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1540 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h3560 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3560
  have h3561 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3560
    exact (inferInstance))
  let : Nonempty Bool := h3561
  have h3559 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h3560
    let h_nonempty := h3561
    exact (inferInstance))
  exact h3559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1541 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := by
  have h3562 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1540
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h3562
  have h3558 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := inferInstance
  exact h3558
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3563 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3564 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic88 _ _ _ Shared03.fact494 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1543 : ¬(T2Space (sp2)) :=
  have _h3567 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3568 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact502 («conditional_rule.product-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1544 : TopologyByExample.DSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic3 _ _ fact1534 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1545 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared01.fact255 fact1544 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1546 : TopologyByExample.DSpace (sp2) :=
  propLogic19 _ _ _ fact1545 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1547 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  have _h3577 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3578 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic75 _ _ _ _ _ Shared03.fact180 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1548 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  have _h3581 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3582 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact181 («conditional_rule.product-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1549 : ¬(AlexandrovDiscrete (sp2)) :=
  have _h3585 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3586 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact481 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1550 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  have _h3589 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3590 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic75 _ _ _ _ _ Shared03.fact170 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1551 : ¬(TopologyByExample.BSpace (sp2)) :=
  have _h3593 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3594 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact87 («conditional_rule.product-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1552 : ¬(TopologyByExample.CSpace (sp2)) :=
  have _h3597 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3598 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact86 («conditional_rule.product-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1553 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact1554 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared01.fact252 fact1553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1555 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic19 _ _ _ fact1554 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1556 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic11 _ _ _ Shared01.fact248 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1557 : ¬(CompactSpace (sp2)) :=
  have _h3607 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3608 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic11 _ _ _ fact1556 («conditional_rule.product-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1558 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) := TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
private theorem fact1559 : ¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic22 _ _ _ fact1558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1560 : ¬(LocallyCompactSpace (sp2)) :=
  have _h3613 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3614 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic47 _ _ _ fact1559 («conditional_rule.product-locally-compact-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1561 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic11 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1562 : ¬(PrespectralSpace (sp2)) :=
  have _h3619 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3620 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic11 _ _ _ fact1561 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1563 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic11 _ _ _ Shared01.fact245 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1564 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  have _h3625 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3626 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic57 _ _ _ _ _ fact1563 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1565 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic11 _ _ _ Shared01.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1566 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  have _h3631 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3632 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic11 _ _ _ fact1565 («conditional_rule.product-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1567 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3635 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3636 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact505 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1568 : ¬(Finite (sp2)) :=
  have _h3639 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3640 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic22 _ _ _ Shared03.fact492 («conditional_rule.product-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1569 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic11 _ _ _ Shared01.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1570 : ¬(Countable (sp2)) :=
  have _h3645 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3646 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic11 _ _ _ fact1569 («conditional_rule.product-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1571 : ¬(FirstCountableTopology (sp2)) :=
  have _h3649 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  propLogic23 _ _ Shared03.fact152 («conditional_rule.product-first-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1572 : ¬(SecondCountableTopology (sp2)) :=
  have _h3652 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  propLogic23 _ _ Shared03.fact175 («conditional_rule.product-second-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1573 : ¬(BaireSpace (sp2)) :=
  have _h3655 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition1541
  have _h3656 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition112
  propLogic48 _ _ _ _ _ _ _ Shared03.fact483 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1574 : T0Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic3 _ _ fact1534 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1575 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared01.fact261 fact1574 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact1576 : T0Space (sp2) :=
  propLogic19 _ _ _ fact1575 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1577 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact187 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1578 : ¬(T1Space (sp0)) :=
  propLogic17 _ _ _ Shared03.fact199 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact159 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1580 : ¬(T2Space (sp0)) :=
  propLogic17 _ _ _ Shared03.fact200 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1581 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact148 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1582 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact204 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1583 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact185 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1584 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic17 _ _ _ Shared03.fact85 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1585 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact174 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1586 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact93 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1587 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact98 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic20 _ _ _ Shared03.fact133 fact1336 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1589 : ¬(CompactSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1590 : LocallyCompactSpace (sp0) :=
  propLogic20 _ _ _ Shared03.fact164 fact1338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1591 : ¬(PrespectralSpace (sp0)) :=
  propLogic12 _ _ _ fact1339 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1592 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact169 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic17 _ _ _ Shared03.fact205 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1595 : ¬(Finite (sp0)) :=
  propLogic17 _ _ _ Shared03.fact151 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1596 : Countable (sp0) :=
  propLogic20 _ _ _ Shared03.fact143 fact1344 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1597 : ¬(FirstCountableTopology (sp0)) :=
  propLogic17 _ _ _ Shared03.fact156 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1598 : ¬(SecondCountableTopology (sp0)) :=
  propLogic17 _ _ _ Shared03.fact179 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1599 : BaireSpace (sp0) :=
  propLogic20 _ _ _ Shared03.fact94 fact1347 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1600 : T0Space (sp0) :=
  propLogic20 _ _ _ Shared03.fact198 fact1348 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp20)))
private theorem fact1601 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic11 _ _ _ fact1325 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1602 : ¬(T1Space (sp4)) :=
  propLogic22 _ _ _ Shared03.fact943 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1603 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic22 _ _ _ Shared03.fact932 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1604 : ¬(T2Space (sp4)) :=
  propLogic22 _ _ _ Shared03.fact948 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1605 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic11 _ _ _ fact1329 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1606 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic11 _ _ _ fact1330 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1607 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic11 _ _ _ fact1331 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1608 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic11 _ _ _ fact1332 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1609 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic11 _ _ _ fact1333 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1610 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic11 _ _ _ fact1334 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1611 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic11 _ _ _ fact1335 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1612 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic79 _ _ _ fact1336 Shared03.fact119 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1613 : ¬(CompactSpace (sp4)) :=
  propLogic22 _ _ _ Shared03.fact108 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1614 : LocallyCompactSpace (sp4) :=
  propLogic79 _ _ _ fact1338 Shared03.fact118 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1615 : ¬(PrespectralSpace (sp4)) :=
  propLogic11 _ _ _ fact1339 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1616 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic11 _ _ _ fact1340 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1617 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic22 _ _ _ Shared03.fact165 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1618 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic22 _ _ _ Shared03.fact931 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1619 : ¬(Finite (sp4)) :=
  propLogic22 _ _ _ Shared03.fact924 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1620 : Countable (sp4) :=
  propLogic79 _ _ _ fact1344 Shared03.fact135 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1621 : FirstCountableTopology (sp4) :=
  propLogic79 _ _ _ fact1345 Shared03.fact926 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ fact1346 Shared03.fact936 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : BaireSpace (sp4) :=
  propLogic79 _ _ _ fact1347 Shared02.fact308 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1624 : T0Space (sp4) :=
  propLogic79 _ _ _ fact1348 Shared03.fact189 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1625 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact126 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1626 : ¬(T1Space (sp1)) :=
  propLogic17 _ _ _ Shared00.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1627 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1628 : ¬(T2Space (sp1)) :=
  propLogic17 _ _ _ Shared00.fact138 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1629 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact91 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1630 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact141 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1631 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact122 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1632 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic17 _ _ _ Shared00.fact36 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1633 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1634 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact41 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1635 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1636 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ _ Shared00.fact79 fact1336 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1637 : CompactSpace (sp1) :=
  propLogic20 _ _ _ Shared00.fact62 fact1337 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1638 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ _ Shared00.fact105 fact1338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1639 : ¬(PrespectralSpace (sp1)) :=
  propLogic12 _ _ _ fact1339 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1640 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact51 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1641 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1642 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic17 _ _ _ Shared00.fact142 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1643 : ¬(Finite (sp1)) :=
  propLogic17 _ _ _ Shared00.fact95 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1644 : Countable (sp1) :=
  propLogic20 _ _ _ Shared00.fact87 fact1344 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1645 : ¬(FirstCountableTopology (sp1)) :=
  propLogic17 _ _ _ Shared00.fact98 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1646 : ¬(SecondCountableTopology (sp1)) :=
  propLogic17 _ _ _ Shared00.fact117 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1647 : BaireSpace (sp1) :=
  propLogic20 _ _ _ Shared00.fact42 fact1347 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
private theorem fact1648 : T0Space (sp1) :=
  propLogic20 _ _ _ Shared00.fact136 fact1348 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp20)))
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
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared03.fact716, Shared03.fact719, Shared03.fact706, Shared03.fact721, Shared03.fact701, Shared03.fact722, Shared03.fact714, Shared03.fact682, Shared03.fact709, Shared03.fact685, Shared03.fact688, Shared03.fact698, Shared03.fact693, Shared03.fact707, Shared03.fact695, Shared03.fact691, Shared03.fact690, Shared03.fact725, Shared03.fact703, Shared03.fact700, Shared03.fact704, Shared03.fact711, Shared03.fact687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared03.fact716) (dec_false Shared03.fact719) (dec_false Shared03.fact706) (dec_false Shared03.fact721) (dec_false Shared03.fact701) (dec_false Shared03.fact722) (dec_false Shared03.fact714) (dec_false Shared03.fact682) (dec_false Shared03.fact709) (dec_false Shared03.fact685) (dec_false Shared03.fact688) (dec_true Shared03.fact698) (dec_true Shared03.fact693) (dec_true Shared03.fact707) (dec_true Shared03.fact695) (dec_true Shared03.fact691) (dec_true Shared03.fact690) (dec_false Shared03.fact725) (dec_false Shared03.fact703) (dec_false Shared03.fact700) (dec_false Shared03.fact704) (dec_false Shared03.fact711) (dec_false Shared03.fact687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact718, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact777, Shared02.fact780, Shared02.fact770, Shared02.fact782, Shared02.fact763, Shared02.fact783, Shared02.fact776, Shared02.fact744, Shared02.fact773, Shared02.fact747, Shared02.fact749, Shared02.fact759, Shared02.fact754, Shared02.fact771, Shared02.fact756, Shared02.fact752, Shared02.fact751, Shared02.fact786, Shared02.fact767, Shared02.fact761, Shared02.fact768, Shared02.fact775, Shared02.fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared02.fact777) (dec_false Shared02.fact780) (dec_false Shared02.fact770) (dec_false Shared02.fact782) (dec_true Shared02.fact763) (dec_false Shared02.fact783) (dec_false Shared02.fact776) (dec_false Shared02.fact744) (dec_false Shared02.fact773) (dec_false Shared02.fact747) (dec_false Shared02.fact749) (dec_true Shared02.fact759) (dec_true Shared02.fact754) (dec_true Shared02.fact771) (dec_true Shared02.fact756) (dec_true Shared02.fact752) (dec_true Shared02.fact751) (dec_false Shared02.fact786) (dec_false Shared02.fact767) (dec_false Shared02.fact761) (dec_false Shared02.fact768) (dec_false Shared02.fact775) (dec_false Shared02.fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact778, realises124⟩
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
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact737, Shared00.fact740, Shared00.fact730, Shared00.fact742, Shared00.fact724, Shared00.fact743, Shared00.fact736, Shared00.fact704, Shared00.fact733, Shared00.fact705, Shared00.fact710, Shared00.fact718, Shared00.fact714, Shared00.fact731, Shared00.fact715, Shared00.fact712, fact557, fact559, fact561, Shared00.fact723, Shared00.fact727, fact565, Shared00.fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared00.fact737) (dec_false Shared00.fact740) (dec_false Shared00.fact730) (dec_false Shared00.fact742) (dec_false Shared00.fact724) (dec_false Shared00.fact743) (dec_false Shared00.fact736) (dec_false Shared00.fact704) (dec_false Shared00.fact733) (dec_false Shared00.fact705) (dec_false Shared00.fact710) (dec_true Shared00.fact718) (dec_true Shared00.fact714) (dec_true Shared00.fact731) (dec_false Shared00.fact715) (dec_false Shared00.fact712) (dec_false fact557) (dec_false fact559) (dec_false fact561) (dec_false Shared00.fact723) (dec_true Shared00.fact727) (dec_true fact565) (dec_false Shared00.fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact739, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact793, realises349⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact794, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact794) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact818, realises377⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact819, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact819) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact844, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact868, realises539⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact892, realises542⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact848, Shared02.fact851, Shared02.fact845, Shared02.fact853, Shared02.fact842, Shared02.fact854, Shared02.fact847, fact9, fact11, fact13, fact15, fact47, fact893, fact50, fact20, Shared02.fact838, fact23, fact25, fact27, Shared02.fact839, fact30, fact32, Shared02.fact836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared02.fact848) (dec_false Shared02.fact851) (dec_false Shared02.fact845) (dec_false Shared02.fact853) (dec_true Shared02.fact842) (dec_true Shared02.fact854) (dec_true Shared02.fact847) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact893) (dec_true fact50) (dec_false fact20) (dec_false Shared02.fact838) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared02.fact839) (dec_false fact30) (dec_false fact32) (dec_true Shared02.fact836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact850, realises544⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact894, fact895, fact897, fact898, fact899, fact901, fact900, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact894) (dec_true fact895) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact901) (dec_true fact900) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_true fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact918, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_true fact931) (dec_true fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact942, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact785, Shared03.fact787, Shared03.fact782, Shared03.fact788, Shared03.fact780, Shared03.fact789, Shared03.fact784, fact944, fact945, fact946, fact947, Shared03.fact778, fact948, Shared03.fact783, Shared03.fact777, Shared03.fact776, fact949, Shared03.fact790, fact950, fact951, Shared03.fact781, fact952, Shared03.fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared03.fact785) (dec_false Shared03.fact787) (dec_false Shared03.fact782) (dec_false Shared03.fact788) (dec_true Shared03.fact780) (dec_true Shared03.fact789) (dec_true Shared03.fact784) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true Shared03.fact778) (dec_true fact948) (dec_true Shared03.fact783) (dec_true Shared03.fact777) (dec_false Shared03.fact776) (dec_false fact949) (dec_false Shared03.fact790) (dec_false fact950) (dec_false fact951) (dec_false Shared03.fact781) (dec_false fact952) (dec_true Shared03.fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact786, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact953, fact954, fact955, fact956, fact957, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact971, fact973, fact974, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_true fact960) (dec_true fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_true fact971) (dec_false fact973) (dec_false fact974) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact981, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_true fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_true fact994) (dec_true fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1005, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact726, Shared02.fact729, Shared02.fact720, Shared02.fact731, Shared02.fact714, Shared02.fact732, Shared02.fact724, Shared02.fact694, Shared02.fact722, Shared02.fact697, Shared02.fact704, Shared02.fact711, Shared02.fact708, Shared02.fact721, Shared02.fact709, Shared02.fact706, Shared02.fact705, Shared02.fact739, Shared02.fact717, Shared02.fact713, Shared02.fact718, Shared02.fact723, Shared02.fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared02.fact726) (dec_false Shared02.fact729) (dec_false Shared02.fact720) (dec_false Shared02.fact731) (dec_false Shared02.fact714) (dec_false Shared02.fact732) (dec_false Shared02.fact724) (dec_false Shared02.fact694) (dec_false Shared02.fact722) (dec_false Shared02.fact697) (dec_false Shared02.fact704) (dec_true Shared02.fact711) (dec_true Shared02.fact708) (dec_true Shared02.fact721) (dec_true Shared02.fact709) (dec_true Shared02.fact706) (dec_true Shared02.fact705) (dec_false Shared02.fact739) (dec_false Shared02.fact717) (dec_false Shared02.fact713) (dec_false Shared02.fact718) (dec_false Shared02.fact723) (dec_true Shared02.fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact728, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact715, Shared02.fact779, Shared02.fact844, Shared02.fact852, Shared03.fact779, Shared03.fact774, Shared03.fact773, Shared03.fact680, Shared03.fact708, Shared03.fact684, Shared03.fact683, Shared03.fact697, Shared03.fact692, Shared03.fact696, Shared03.fact694, Shared00.fact794, Shared03.fact689, Shared00.fact812, Shared02.fact843, Shared03.fact699, Shared03.fact679, Shared03.fact710, Shared00.fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact715) (dec_false Shared02.fact779) (dec_false Shared02.fact844) (dec_false Shared02.fact852) (dec_true Shared03.fact779) (dec_true Shared03.fact774) (dec_true Shared03.fact773) (dec_false Shared03.fact680) (dec_false Shared03.fact708) (dec_false Shared03.fact684) (dec_false Shared03.fact683) (dec_true Shared03.fact697) (dec_true Shared03.fact692) (dec_true Shared03.fact696) (dec_true Shared03.fact694) (dec_true Shared00.fact794) (dec_true Shared03.fact689) (dec_false Shared00.fact812) (dec_false Shared02.fact843) (dec_false Shared03.fact699) (dec_false Shared03.fact679) (dec_false Shared03.fact710) (dec_true Shared00.fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact717, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared03.fact1127, Shared03.fact1126, fact958, Shared03.fact1125, Shared03.fact1145, fact959, Shared03.fact1148, Shared03.fact1123, Shared03.fact1146, Shared03.fact1129, Shared03.fact1128, Shared03.fact1141, Shared03.fact1134, Shared03.fact1139, Shared03.fact1140, fact970, fact972, Shared03.fact1137, fact975, Shared03.fact1144, Shared03.fact1122, Shared03.fact1147, Shared03.fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared03.fact1127) (dec_true Shared03.fact1126) (dec_true fact958) (dec_true Shared03.fact1125) (dec_true Shared03.fact1145) (dec_true fact959) (dec_true Shared03.fact1148) (dec_false Shared03.fact1123) (dec_false Shared03.fact1146) (dec_false Shared03.fact1129) (dec_false Shared03.fact1128) (dec_true Shared03.fact1141) (dec_false Shared03.fact1134) (dec_true Shared03.fact1139) (dec_true Shared03.fact1140) (dec_true fact970) (dec_false fact972) (dec_true Shared03.fact1137) (dec_false fact975) (dec_false Shared03.fact1144) (dec_false Shared03.fact1122) (dec_false Shared03.fact1147) (dec_true Shared03.fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared03.fact1149, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1029, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1030, fact1031, fact1033, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1032, fact1049, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1030) (dec_false fact1031) (dec_false fact1033) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1032) (dec_false fact1049) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_true fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1058, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1059, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1059) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_true fact1082) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1084, realises899⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1085, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1085) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_true fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_true fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1109, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1110, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1110) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_true fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1134, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact824, Shared03.fact828, Shared03.fact817, Shared03.fact830, Shared03.fact812, Shared03.fact831, Shared03.fact823, Shared03.fact792, Shared03.fact820, Shared03.fact795, Shared03.fact802, Shared03.fact810, Shared03.fact806, Shared03.fact818, Shared03.fact807, Shared03.fact804, fact621, fact623, fact625, fact627, Shared03.fact815, Shared03.fact821, Shared03.fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared03.fact824) (dec_false Shared03.fact828) (dec_false Shared03.fact817) (dec_false Shared03.fact830) (dec_true Shared03.fact812) (dec_true Shared03.fact831) (dec_true Shared03.fact823) (dec_false Shared03.fact792) (dec_false Shared03.fact820) (dec_false Shared03.fact795) (dec_false Shared03.fact802) (dec_true Shared03.fact810) (dec_true Shared03.fact806) (dec_true Shared03.fact818) (dec_false Shared03.fact807) (dec_false Shared03.fact804) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_true Shared03.fact815) (dec_true Shared03.fact821) (dec_true Shared03.fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact826, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1155, fact1156, fact1157, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_true fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_true fact1158) (dec_true fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1160, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared03.fact799, Shared03.fact798, Shared00.fact1062, Shared00.fact1065, Shared03.fact811, Shared00.fact1066, Shared03.fact822, Shared03.fact800, Shared03.fact819, Shared03.fact794, Shared03.fact801, Shared03.fact809, Shared03.fact805, Shared03.fact808, Shared03.fact793, Shared03.fact803, Shared00.fact1063, Shared00.fact1067, fact1154, Shared00.fact722, Shared03.fact814, Shared03.fact813, Shared03.fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared03.fact799) (dec_true Shared03.fact798) (dec_false Shared00.fact1062) (dec_false Shared00.fact1065) (dec_true Shared03.fact811) (dec_true Shared00.fact1066) (dec_true Shared03.fact822) (dec_false Shared03.fact800) (dec_false Shared03.fact819) (dec_false Shared03.fact794) (dec_false Shared03.fact801) (dec_true Shared03.fact809) (dec_true Shared03.fact805) (dec_true Shared03.fact808) (dec_false Shared03.fact793) (dec_false Shared03.fact803) (dec_false Shared00.fact1063) (dec_false Shared00.fact1067) (dec_false fact1154) (dec_false Shared00.fact722) (dec_true Shared03.fact814) (dec_true Shared03.fact813) (dec_true Shared03.fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact825, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared02.fact942, Shared02.fact943, Shared02.fact945, Shared02.fact947, Shared02.fact938, Shared02.fact937, Shared02.fact936, Shared02.fact926, Shared02.fact941, Shared02.fact930, Shared02.fact929, Shared02.fact927, Shared02.fact933, Shared02.fact928, Shared02.fact934, Shared02.fact932, Shared02.fact946, Shared02.fact949, Shared02.fact939, Shared02.fact925, Shared02.fact940, Shared02.fact924, Shared02.fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false Shared02.fact942) (dec_false Shared02.fact943) (dec_false Shared02.fact945) (dec_false Shared02.fact947) (dec_true Shared02.fact938) (dec_true Shared02.fact937) (dec_true Shared02.fact936) (dec_false Shared02.fact926) (dec_true Shared02.fact941) (dec_false Shared02.fact930) (dec_false Shared02.fact929) (dec_false Shared02.fact927) (dec_false Shared02.fact933) (dec_false Shared02.fact928) (dec_false Shared02.fact934) (dec_true Shared02.fact932) (dec_false Shared02.fact946) (dec_false Shared02.fact949) (dec_false Shared02.fact939) (dec_false Shared02.fact925) (dec_true Shared02.fact940) (dec_true Shared02.fact924) (dec_false Shared02.fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, Shared02.fact921, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1161, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false fact1161) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1185, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_false fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1209, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1210, fact1211, fact1213, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false fact1210) (dec_false fact1211) (dec_false fact1213) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1239, realises1122⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1243, fact1244, fact1245, fact1246, fact1248, fact1250, fact1252, fact1254, fact1256, fact1258, fact1260, fact1262, fact1264, fact1266, fact1268, fact1269, fact1270, fact1271, fact1272, fact1274, fact1276, fact1278, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1248) (dec_false fact1250) (dec_false fact1252) (dec_false fact1254) (dec_false fact1256) (dec_false fact1258) (dec_false fact1260) (dec_true fact1262) (dec_true fact1264) (dec_true fact1266) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1274) (dec_false fact1276) (dec_false fact1278) (dec_false fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1282, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1285, fact1286, fact1287, fact1288, fact1290, fact1292, fact1294, fact1296, fact1298, fact1300, fact1302, fact1304, fact1306, fact1308, fact1310, fact1311, fact1312, fact1313, fact1314, fact1316, fact1318, fact1320, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1290) (dec_false fact1292) (dec_false fact1294) (dec_false fact1296) (dec_false fact1298) (dec_false fact1300) (dec_false fact1302) (dec_true fact1304) (dec_true fact1306) (dec_true fact1308) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1316) (dec_true fact1318) (dec_true fact1320) (dec_false fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1324, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1348, realises1129⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370) (dec_false fact1371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1372, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1382, fact1384, fact1386, fact1388, fact1390, fact1392, fact1394, fact1396, fact1398, fact1400, fact1401, fact1402, fact1404, fact1406, fact1408, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_false fact1386) (dec_true fact1388) (dec_true fact1390) (dec_true fact1392) (dec_true fact1394) (dec_false fact1396) (dec_true fact1398) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1404) (dec_true fact1406) (dec_true fact1408) (dec_false fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1411, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1436, realises1134⟩
-- 00000000100000010000100: sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1135 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1135 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  Core.mk_realises 1081600 (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1460, realises1135⟩
-- 00000000100000010000110: sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1136 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  Core.mk_realises 3178752 (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_false fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1484, realises1136⟩
-- 00001110100000000000110: sum(non-coherent-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1138 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1138 : Core.studyRow ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  Core.mk_realises 3146096 (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_false fact1508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1509, realises1138⟩
-- 00001110100000010000000: sum(omega-one-succ-scott, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1139 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1139 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (33136 : Nat).testBit i.val) :=
  Core.mk_realises 33136 (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1533, realises1139⟩
-- 11001000000100000000000: product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1141 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1537, fact1539, fact1542, fact1543, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1555, fact1557, fact1560, fact1562, fact1564, fact1566, fact1567, fact1568, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1141 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (2067 : Nat).testBit i.val) :=
  Core.mk_realises 2067 (dec_true fact1537) (dec_true fact1539) (dec_false fact1542) (dec_false fact1543) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1555) (dec_false fact1557) (dec_false fact1560) (dec_false fact1562) (dec_false fact1564) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1576, realises1141⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_false fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1600, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1624, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1648, realises1146⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
