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
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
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
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
import TopologyByExample.Spaces.ThomasPlank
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp2 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp3 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp6 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp7 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp8 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp11 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp20 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp23 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp29 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp30 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp33 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp34 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp41 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp42 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp43 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp46 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp47 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp52 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp54 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp55 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp57 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp61 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp62 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp65 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp66 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp69 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : T0Space Prop := inferInstance
private theorem fact1 : Finite Prop := inferInstance
private theorem fact2 : AlexandrovDiscrete Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact3 : TopologyByExample.TDSpace Prop :=
  propLogic25 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact4 : TopologyByExample.TDSpace (sp61) :=
  propLogic26 _ _ _ Shared03.fact456 fact3 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact5 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h8 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty Prop := by
  have h10 : Nonempty Prop := inferInstance
  exact h10
private theorem fact8 : ¬(T1Space (sp61)) :=
  have _h9 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h11 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact5 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact9 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact10 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact11 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h18 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h19 : Nonempty Prop := condition7
  propLogic58 _ _ _ fact10 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact12 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact13 : ¬(T2Space (sp61)) :=
  have _h24 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h25 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact12 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact14 : TopologyByExample.SoberSpace Prop :=
  propLogic12 _ _ _ fact1 fact0 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact15 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact16 : TopologyByExample.DSpace Prop :=
  propLogic8 _ _ _ fact0 fact15 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact17 : TopologyByExample.DSpace (sp61) :=
  propLogic26 _ _ _ Shared03.fact477 fact16 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact18 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h36 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h37 : Nonempty Prop := condition7
  propLogic129 _ _ _ _ _ Shared03.fact487 fact1 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact19 : TopologyByExample.SoberSpace (sp61) :=
  propLogic26 _ _ _ Shared03.fact472 fact14 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact20 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h42 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h43 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact453 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact21 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h46 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h47 : Nonempty Prop := condition7
  propLogic61 _ _ _ _ _ Shared03.fact482 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact22 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h50 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h51 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact458 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact23 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h54 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h55 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact457 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact24 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h58 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h59 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact473 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact25 : ¬(CompactSpace (sp61)) :=
  have _h62 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h63 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact466 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact26 : ¬(LocallyCompactSpace (sp61)) :=
  have _h66 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h67 : Nonempty Prop := condition7
  propLogic100 _ _ _ Shared03.fact470 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact27 : ¬(PrespectralSpace (sp61)) :=
  have _h70 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h71 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact471 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact28 : TopologyByExample.CoherentSpace (sp61) :=
  have _h74 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h75 : Nonempty Prop := condition7
  propLogic130 _ _ _ _ _ Shared03.fact463 fact1 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h78 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h79 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact481 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact30 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h82 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h83 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact488 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact31 : ¬(Finite (sp61)) :=
  have _h86 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h87 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact479 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact32 : ¬(Countable (sp61)) :=
  have _h90 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h91 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact476 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact33 : ¬(FirstCountableTopology (sp61)) :=
  have _h94 : Nonempty Prop := condition7
  propLogic17 _ _ Shared03.fact480 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact34 : ¬(SecondCountableTopology (sp61)) :=
  have _h97 : Nonempty Prop := condition7
  propLogic17 _ _ Shared03.fact483 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact35 : ¬(BaireSpace (sp61)) :=
  have _h100 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h101 : Nonempty Prop := condition7
  propLogic87 _ _ _ _ _ _ _ Shared03.fact461 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact36 : T0Space (sp61) :=
  propLogic26 _ _ _ Shared03.fact484 fact0 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact37 : TopologyByExample.TDSpace (sp40) :=
  propLogic66 _ _ _ Shared02.fact918 Shared01.fact853 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact38 : ¬(T1Space (sp40)) :=
  propLogic80 _ _ _ Shared01.fact856 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact39 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact843 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact40 : ¬(T2Space (sp40)) :=
  propLogic80 _ _ _ Shared01.fact861 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact41 : TopologyByExample.DSpace (sp40) :=
  propLogic66 _ _ _ Shared02.fact910 Shared01.fact837 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact862 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact43 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact851 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact44 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic80 _ _ _ Shared01.fact820 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact45 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact847 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact46 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact823 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact47 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact826 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact48 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(CompactSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(PrespectralSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact827 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact845 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact865 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(Finite (sp40)) :=
  propLogic80 _ _ _ Shared01.fact839 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : Countable (sp40) :=
  propLogic66 _ _ _ Shared03.fact52 Shared01.fact834 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(FirstCountableTopology (sp40)) :=
  propLogic80 _ _ _ Shared01.fact840 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(SecondCountableTopology (sp40)) :=
  propLogic80 _ _ _ Shared01.fact849 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(BaireSpace (sp40)) :=
  propLogic80 _ _ _ Shared01.fact825 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : T0Space (sp40) :=
  propLogic66 _ _ _ Shared02.fact921 Shared01.fact855 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : TopologyByExample.TDSpace (sp67) :=
  propLogic26 _ _ _ Shared00.fact1173 fact3 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty TopologyByExample.Tangora := by
  have h156 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h156
private theorem fact63 : ¬(T1Space (sp67)) :=
  have _h157 : Nonempty TopologyByExample.Tangora := condition62
  have _h158 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact5 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h161 : Nonempty TopologyByExample.Tangora := condition62
  have _h162 : Nonempty Prop := condition7
  propLogic58 _ _ _ fact10 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact65 : ¬(T2Space (sp67)) :=
  have _h165 : Nonempty TopologyByExample.Tangora := condition62
  have _h166 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact12 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact66 : TopologyByExample.DSpace (sp67) :=
  propLogic26 _ _ _ Shared00.fact1203 fact16 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact67 : TopologyByExample.WellFilteredSpace (sp67) :=
  have _h171 : Nonempty TopologyByExample.Tangora := condition62
  have _h172 : Nonempty Prop := condition7
  propLogic129 _ _ _ _ _ Shared00.fact1212 fact1 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact68 : TopologyByExample.SoberSpace (sp67) :=
  propLogic26 _ _ _ Shared00.fact1197 fact14 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h177 : Nonempty TopologyByExample.Tangora := condition62
  have _h178 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1170 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h181 : Nonempty TopologyByExample.Tangora := condition62
  have _h182 : Nonempty Prop := condition7
  propLogic61 _ _ _ _ _ Shared00.fact1209 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h185 : Nonempty TopologyByExample.Tangora := condition62
  have _h186 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1175 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h189 : Nonempty TopologyByExample.Tangora := condition62
  have _h190 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1174 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact73 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h193 : Nonempty TopologyByExample.Tangora := condition62
  have _h194 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1200 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact74 : ¬(CompactSpace (sp67)) :=
  have _h197 : Nonempty TopologyByExample.Tangora := condition62
  have _h198 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1190 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact75 : ¬(LocallyCompactSpace (sp67)) :=
  have _h201 : Nonempty TopologyByExample.Tangora := condition62
  have _h202 : Nonempty Prop := condition7
  propLogic100 _ _ _ Shared00.fact1199 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact76 : ¬(PrespectralSpace (sp67)) :=
  have _h205 : Nonempty TopologyByExample.Tangora := condition62
  have _h206 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1195 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact77 : TopologyByExample.CoherentSpace (sp67) :=
  have _h209 : Nonempty TopologyByExample.Tangora := condition62
  have _h210 : Nonempty Prop := condition7
  propLogic130 _ _ _ _ _ Shared00.fact1187 fact1 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h213 : Nonempty TopologyByExample.Tangora := condition62
  have _h214 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1208 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact79 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact80 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic34 _ _ _ fact0 fact79 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h221 : Nonempty TopologyByExample.Tangora := condition62
  have _h222 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact80 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact82 : ¬(Finite (sp67)) :=
  have _h225 : Nonempty TopologyByExample.Tangora := condition62
  have _h226 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1205 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact83 : ¬(Countable (sp67)) :=
  have _h229 : Nonempty TopologyByExample.Tangora := condition62
  have _h230 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared00.fact1201 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact84 : SecondCountableTopology Prop :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact85 : FirstCountableTopology Prop :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact86 : FirstCountableTopology (sp67) :=
  propLogic26 _ _ _ Shared00.fact1206 fact85 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact87 : ¬(SecondCountableTopology (sp67)) :=
  have _h239 : Nonempty Prop := condition7
  propLogic17 _ _ Shared00.fact1210 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact88 : ¬(BaireSpace (sp67)) :=
  have _h242 : Nonempty TopologyByExample.Tangora := condition62
  have _h243 : Nonempty Prop := condition7
  propLogic87 _ _ _ _ _ _ _ Shared00.fact1178 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact89 : T0Space (sp67) :=
  propLogic26 _ _ _ Shared00.fact1211 fact0 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact90 : TopologyByExample.TDSpace (sp68) :=
  propLogic20 _ _ Shared02.fact918 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact91 : TopologyByExample.TDSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact694 fact90 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact92 : ¬(T1Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact699 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact94 : ¬(T2Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact701 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact95 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact674 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact96 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact683 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact97 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact692 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic18 _ _ Shared02.fact930 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact99 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic43 _ _ _ fact98 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact676 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact101 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact932 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact102 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic43 _ _ _ fact101 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact931 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact104 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic43 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact105 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact942 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact106 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic43 _ _ _ fact105 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact107 : CompactSpace (sp68) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact108 : CompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact660 fact107 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact109 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact896 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact110 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic43 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact111 : ¬(PrespectralSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact936 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact112 : ¬(PrespectralSpace (sp41)) :=
  propLogic43 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact113 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic20 _ _ Shared02.fact934 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic37 _ _ _ Shared01.fact35 fact113 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact944 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic43 _ _ _ fact115 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact709 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact118 : ¬(Finite (sp41)) :=
  propLogic39 _ _ _ Shared03.fact677 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact119 : ¬(Countable (sp41)) :=
  propLogic39 _ _ _ Shared03.fact672 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact120 : FirstCountableTopology (sp68) :=
  propLogic20 _ _ Shared03.fact54 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact121 : FirstCountableTopology (sp41) :=
  propLogic37 _ _ _ Shared03.fact679 fact120 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact122 : ¬(SecondCountableTopology (sp41)) :=
  propLogic39 _ _ _ Shared03.fact690 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact123 : ¬(BaireSpace (sp68)) :=
  propLogic18 _ _ Shared02.fact897 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact124 : ¬(BaireSpace (sp41)) :=
  propLogic43 _ _ _ fact123 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact125 : T0Space (sp68) :=
  propLogic20 _ _ Shared02.fact921 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact126 : T0Space (sp41) :=
  propLogic37 _ _ _ Shared03.fact682 fact125 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp68)))
private theorem fact127 : TopologyByExample.TDSpace (sp70) :=
  propLogic10 _ _ _ Shared02.fact918 Shared00.fact152 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact128 : T1Space (sp70) :=
  propLogic10 _ _ _ Shared02.fact909 Shared03.fact831 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact129 : T2Space (sp70) :=
  propLogic10 _ _ _ Shared03.fact73 Shared03.fact811 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact130 : TopologyByExample.KCSpace (sp70) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp70)))
private theorem fact131 : TopologyByExample.DSpace (sp70) :=
  propLogic10 _ _ _ Shared02.fact910 Shared03.fact832 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact132 : TopologyByExample.SoberSpace (sp70) :=
  propLogic10 _ _ _ Shared02.fact915 Shared03.fact848 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact133 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty ℚ := by
  have h336 : Nonempty ℚ := inferInstance
  exact h336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty (WithDiscreteTopology ℝ) := by
  have h339 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h339
  have h340 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h339
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h340
  have h338 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h339
    let h_infinite := h340
    exact (inferInstance))
  exact h338
private theorem fact136 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h337 : Nonempty ℚ := condition134
  have _h341 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic28 _ _ _ Shared02.fact930 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact137 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h344 : Nonempty ℚ := condition134
  have _h345 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic131 _ _ _ _ _ Shared02.fact945 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact138 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h348 : Nonempty ℚ := condition134
  have _h349 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic28 _ _ _ Shared02.fact932 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact139 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h352 : Nonempty ℚ := condition134
  have _h353 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic28 _ _ _ Shared02.fact931 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact140 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  have _h356 : Nonempty ℚ := condition134
  have _h357 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic28 _ _ _ Shared02.fact942 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact141 : ¬(CompactSpace (sp70)) :=
  have _h360 : Nonempty ℚ := condition134
  have _h361 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic132 _ _ _ Shared03.fact821 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact142 : ¬(LocallyCompactSpace (sp70)) :=
  have _h364 : Nonempty ℚ := condition134
  have _h365 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic133 _ _ _ Shared02.fact896 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact143 : ¬(PrespectralSpace (sp70)) :=
  have _h368 : Nonempty ℚ := condition134
  have _h369 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic28 _ _ _ Shared02.fact936 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact144 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp70)))
private theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h374 : Nonempty ℚ := condition134
  have _h375 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic132 _ _ _ Shared03.fact841 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact146 : ZeroDimensionalSpace (sp70) :=
  propLogic10 _ _ _ Shared02.fact947 Shared03.fact802 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact147 : ¬(Finite (sp70)) :=
  have _h380 : Nonempty ℚ := condition134
  have _h381 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic132 _ _ _ Shared03.fact820 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact148 : ¬(Countable (sp70)) :=
  have _h384 : Nonempty ℚ := condition134
  have _h385 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic132 _ _ _ Shared03.fact828 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact149 : FirstCountableTopology (sp70) :=
  propLogic10 _ _ _ Shared03.fact54 Shared03.fact836 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact150 : ¬(SecondCountableTopology (sp70)) :=
  have _h390 : Nonempty ℚ := condition134
  propLogic88 _ _ Shared03.fact845 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact151 : ¬(BaireSpace (sp70)) :=
  have _h393 : Nonempty ℚ := condition134
  have _h394 : Nonempty (WithDiscreteTopology ℝ) := condition135
  propLogic134 _ _ _ _ _ _ _ Shared02.fact897 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact152 : T0Space (sp70) :=
  propLogic10 _ _ _ Shared02.fact921 Shared03.fact850 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact153 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact906 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp46)))
private theorem fact154 : ¬(T1Space (sp43)) :=
  propLogic80 _ _ _ Shared01.fact909 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp46)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact902 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact156 : ¬(T2Space (sp43)) :=
  propLogic80 _ _ _ Shared01.fact910 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp46)))
private theorem fact157 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact900 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact911 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp46)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact904 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty TopologyByExample.RealScottSpace := by
  have h414 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h416 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h416
private theorem fact162 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h415 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact163 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic80 _ _ _ fact162 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp46)))
private theorem fact164 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h422 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic59 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic80 _ _ _ fact164 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp46)))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h428 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h429 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic80 _ _ _ fact166 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h434 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h435 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic80 _ _ _ fact168 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact170 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact171 : ¬(CompactSpace (sp46)) :=
  have _h442 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic41 _ _ _ Shared02.fact955 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact172 : ¬(CompactSpace (sp43)) :=
  propLogic80 _ _ _ fact171 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact173 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact174 : ¬(PrespectralSpace (sp46)) :=
  have _h450 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h451 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic41 _ _ _ Shared02.fact950 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(PrespectralSpace (sp43)) :=
  propLogic80 _ _ _ fact174 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp46)))
private theorem fact176 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact895 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp46)))
private theorem fact177 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h458 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h459 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic80 _ _ _ fact177 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp46)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h464 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h465 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic80 _ _ _ fact179 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp46)))
private theorem fact181 : ¬(Finite (sp46)) :=
  have _h470 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h471 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact182 : ¬(Finite (sp43)) :=
  propLogic80 _ _ _ fact181 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp46)))
private theorem fact183 : ¬(Countable (sp46)) :=
  have _h476 : Nonempty TopologyByExample.RealScottSpace := condition160
  have _h477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  propLogic40 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact184 : ¬(Countable (sp43)) :=
  propLogic80 _ _ _ fact183 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact185 : FirstCountableTopology (sp43) :=
  propLogic66 _ _ _ Shared03.fact54 Shared01.fact901 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact186 : SecondCountableTopology (sp46) :=
  propLogic26 _ _ _ Shared03.fact574 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact187 : SecondCountableTopology (sp43) :=
  propLogic66 _ _ _ Shared03.fact55 fact186 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact188 : ¬(BaireSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact894 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp46)))
private theorem fact189 : T0Space (sp43) :=
  propLogic66 _ _ _ Shared02.fact921 Shared01.fact907 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp46)))
private theorem fact190 : TopologyByExample.TDSpace (sp33) :=
  propLogic38 _ _ _ Shared02.fact918 Shared03.fact556 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact191 : ¬(T1Space (sp33)) :=
  propLogic40 _ _ _ Shared03.fact560 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact543 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact193 : ¬(T2Space (sp33)) :=
  propLogic40 _ _ _ Shared03.fact561 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact194 : TopologyByExample.DSpace (sp33) :=
  propLogic38 _ _ _ Shared02.fact910 Shared03.fact535 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact563 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact553 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact197 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic40 _ _ _ Shared03.fact517 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact198 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact547 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact199 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact519 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact528 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact201 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact202 : ¬(CompactSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact203 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact204 : ¬(PrespectralSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact205 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact530 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact206 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact545 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact564 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact208 : ¬(Finite (sp33)) :=
  propLogic40 _ _ _ Shared03.fact537 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact209 : ¬(Countable (sp33)) :=
  propLogic40 _ _ _ Shared03.fact532 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact210 : FirstCountableTopology (sp33) :=
  propLogic38 _ _ _ Shared03.fact54 Shared03.fact541 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact211 : SecondCountableTopology (sp33) :=
  propLogic38 _ _ _ Shared03.fact55 Shared03.fact549 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact212 : ¬(BaireSpace (sp33)) :=
  propLogic40 _ _ _ Shared03.fact526 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact213 : T0Space (sp33) :=
  propLogic38 _ _ _ Shared02.fact921 Shared03.fact559 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact214 : TopologyByExample.TDSpace (sp52) :=
  propLogic66 _ _ _ Shared02.fact918 Shared03.fact555 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : T1Space (sp52) :=
  propLogic66 _ _ _ Shared02.fact909 Shared01.fact622 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic80 _ _ _ Shared01.fact610 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(T2Space (sp52)) :=
  propLogic80 _ _ _ Shared01.fact624 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : TopologyByExample.DSpace (sp52) :=
  propLogic66 _ _ _ Shared02.fact910 Shared03.fact534 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact562 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact552 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic80 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact546 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact518 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact527 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(CompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(PrespectralSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact529 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact544 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic80 _ _ _ Shared01.fact626 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(Finite (sp52)) :=
  propLogic80 _ _ _ Shared03.fact536 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(Countable (sp52)) :=
  propLogic80 _ _ _ Shared03.fact531 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : FirstCountableTopology (sp52) :=
  propLogic66 _ _ _ Shared03.fact54 Shared03.fact540 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : SecondCountableTopology (sp52) :=
  propLogic66 _ _ _ Shared03.fact55 Shared03.fact548 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(BaireSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact525 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : T0Space (sp52) :=
  propLogic66 _ _ _ Shared02.fact921 Shared03.fact558 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic35 _ _ fact153 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition239 : Nonempty (sp43) := by
  have h590 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h590
  have h589 : Nonempty (sp43) := inferInstance
  exact h589
private theorem fact240 : ¬(T1Space (sp21)) :=
  have _h591 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact241 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h594 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact242 : ¬(T2Space (sp21)) :=
  have _h597 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact243 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic35 _ _ fact157 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact244 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic35 _ _ fact158 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact245 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic35 _ _ fact159 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact246 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic35 _ _ fact163 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact247 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic35 _ _ fact165 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact248 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic35 _ _ fact167 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact249 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic35 _ _ fact169 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact250 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic35 _ _ fact170 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact251 : CompactSpace (sp21) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact252 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic35 _ _ fact173 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact253 : ¬(PrespectralSpace (sp21)) :=
  propLogic35 _ _ fact175 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact254 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic35 _ _ fact176 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact255 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic35 _ _ fact178 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h626 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact257 : ¬(Finite (sp21)) :=
  propLogic35 _ _ fact182 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact258 : ¬(Countable (sp21)) :=
  propLogic35 _ _ fact184 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact259 : FirstCountableTopology (sp21) :=
  propLogic36 _ _ fact185 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact260 : SecondCountableTopology (sp21) :=
  propLogic36 _ _ fact187 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact261 : ¬(BaireSpace (sp21)) :=
  propLogic35 _ _ fact188 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact262 : T0Space (sp21) :=
  propLogic36 _ _ fact189 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact263 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic41 _ _ _ Shared02.fact961 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact264 : ¬(T1Space (sp54)) :=
  propLogic40 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact265 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact266 : ¬(T2Space (sp54)) :=
  propLogic40 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact267 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact571 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact268 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact587 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact269 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact270 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic41 _ _ _ Shared02.fact949 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact271 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic38 _ _ _ Shared03.fact580 Shared03.fact1109 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact272 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic41 _ _ _ Shared02.fact951 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact273 : TopologyByExample.CSpace (sp54) :=
  propLogic38 _ _ _ Shared02.fact953 Shared03.fact816 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact274 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic38 _ _ _ Shared02.fact957 Shared03.fact293 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact275 : ¬(CompactSpace (sp54)) :=
  propLogic41 _ _ _ Shared02.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact276 : LocallyCompactSpace (sp54) :=
  propLogic38 _ _ _ Shared02.fact956 Shared03.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact277 : ¬(PrespectralSpace (sp54)) :=
  propLogic41 _ _ _ Shared02.fact950 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact278 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact279 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact314 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact281 : ¬(Finite (sp54)) :=
  propLogic40 _ _ _ Shared01.fact445 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact282 : ¬(Countable (sp54)) :=
  propLogic41 _ _ _ Shared02.fact948 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact283 : FirstCountableTopology (sp54) :=
  propLogic38 _ _ _ Shared03.fact575 Shared03.fact835 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact284 : SecondCountableTopology (sp54) :=
  propLogic38 _ _ _ Shared03.fact574 Shared03.fact1111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact285 : ¬(BaireSpace (sp54)) :=
  propLogic41 _ _ _ Shared02.fact952 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact286 : T0Space (sp54) :=
  propLogic38 _ _ _ Shared03.fact586 Shared03.fact328 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact287 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic35 _ _ Shared01.fact906 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition288 : Nonempty (sp46) := by
  have h692 : Nonempty TopologyByExample.RealScottSpace := condition160
  let : Nonempty TopologyByExample.RealScottSpace := h692
  have h693 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition161
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h693
  have h691 : Nonempty (sp46) := inferInstance
  exact h691
private theorem fact289 : ¬(T1Space (sp27)) :=
  have _h694 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h697 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact291 : ¬(T2Space (sp27)) :=
  have _h700 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact292 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic35 _ _ Shared01.fact900 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact293 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic35 _ _ Shared01.fact911 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic35 _ _ Shared01.fact904 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic35 _ _ fact162 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact296 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic35 _ _ fact164 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact297 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic35 _ _ fact166 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact298 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic35 _ _ fact168 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact299 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic36 _ _ Shared01.fact899 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact300 : CompactSpace (sp27) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact301 : LocallyCompactSpace (sp27) :=
  propLogic36 _ _ Shared01.fact903 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact302 : ¬(PrespectralSpace (sp27)) :=
  propLogic35 _ _ fact174 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact303 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic35 _ _ Shared01.fact895 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact304 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic35 _ _ fact177 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h729 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact306 : ¬(Finite (sp27)) :=
  propLogic35 _ _ fact181 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact307 : ¬(Countable (sp27)) :=
  propLogic35 _ _ fact183 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact308 : FirstCountableTopology (sp27) :=
  propLogic36 _ _ Shared01.fact901 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact309 : SecondCountableTopology (sp27) :=
  propLogic36 _ _ fact186 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact310 : ¬(BaireSpace (sp27)) :=
  propLogic35 _ _ Shared01.fact894 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact311 : T0Space (sp27) :=
  propLogic36 _ _ Shared01.fact907 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact312 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic35 _ _ fact263 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition313 : Nonempty (sp54) := by
  have h747 : Nonempty TopologyByExample.RealScottSpace := condition160
  let : Nonempty TopologyByExample.RealScottSpace := h747
  have h746 : Nonempty (sp54) := inferInstance
  exact h746
private theorem fact314 : ¬(T1Space (sp35)) :=
  have _h748 : Nonempty (sp54) := condition313
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h751 : Nonempty (sp54) := condition313
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact316 : ¬(T2Space (sp35)) :=
  have _h754 : Nonempty (sp54) := condition313
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact317 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic35 _ _ fact267 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact318 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic35 _ _ fact268 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic35 _ _ fact269 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic35 _ _ fact270 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact321 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic36 _ _ fact271 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic35 _ _ fact272 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact323 : TopologyByExample.CSpace (sp35) :=
  propLogic36 _ _ fact273 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact324 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic36 _ _ fact274 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact325 : CompactSpace (sp35) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact326 : LocallyCompactSpace (sp35) :=
  propLogic36 _ _ fact276 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact327 : ¬(PrespectralSpace (sp35)) :=
  propLogic35 _ _ fact277 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact328 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic35 _ _ fact278 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic35 _ _ fact279 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h783 : Nonempty (sp54) := condition313
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact331 : ¬(Finite (sp35)) :=
  propLogic35 _ _ fact281 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact332 : ¬(Countable (sp35)) :=
  propLogic35 _ _ fact282 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact333 : FirstCountableTopology (sp35) :=
  propLogic36 _ _ fact283 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact334 : SecondCountableTopology (sp35) :=
  propLogic36 _ _ fact284 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact335 : ¬(BaireSpace (sp35)) :=
  propLogic35 _ _ fact285 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact336 : T0Space (sp35) :=
  propLogic36 _ _ fact286 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact337 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic40 _ _ _ Shared02.fact961 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact338 : ¬(T1Space (sp63)) :=
  propLogic40 _ _ _ Shared02.fact962 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic40 _ _ _ Shared02.fact959 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact340 : ¬(T2Space (sp63)) :=
  propLogic40 _ _ _ Shared02.fact963 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact341 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic40 _ _ _ Shared03.fact571 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic40 _ _ _ Shared03.fact587 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic40 _ _ _ Shared03.fact588 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic41 _ _ _ Shared02.fact930 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact345 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact945 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact932 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact931 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact348 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact349 : ¬(CompactSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact350 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact351 : ¬(PrespectralSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact352 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic38 _ _ _ Shared02.fact934 Shared03.fact565 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic40 _ _ _ Shared02.fact964 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact355 : ¬(Finite (sp63)) :=
  propLogic41 _ _ _ Shared02.fact943 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact356 : ¬(Countable (sp63)) :=
  propLogic40 _ _ _ Shared02.fact948 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact357 : FirstCountableTopology (sp63) :=
  propLogic38 _ _ _ Shared03.fact54 Shared03.fact575 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact358 : SecondCountableTopology (sp63) :=
  propLogic38 _ _ _ Shared03.fact55 Shared03.fact574 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact359 : ¬(BaireSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact897 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact360 : T0Space (sp63) :=
  propLogic38 _ _ _ Shared02.fact921 Shared03.fact586 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact361 : TopologyByExample.TDSpace (sp64) :=
  propLogic26 _ _ _ Shared03.fact364 fact3 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty TopologyByExample.ErdosSpace := by
  have h848 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h848
private theorem fact363 : ¬(T1Space (sp64)) :=
  have _h849 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h850 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact5 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact364 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h853 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h854 : Nonempty Prop := condition7
  propLogic58 _ _ _ fact10 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact365 : ¬(T2Space (sp64)) :=
  have _h857 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h858 : Nonempty Prop := condition7
  propLogic40 _ _ _ fact12 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact366 : TopologyByExample.DSpace (sp64) :=
  propLogic26 _ _ _ Shared03.fact360 fact16 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact367 : TopologyByExample.WellFilteredSpace (sp64) :=
  have _h863 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h864 : Nonempty Prop := condition7
  propLogic129 _ _ _ _ _ Shared03.fact367 fact1 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact368 : TopologyByExample.SoberSpace (sp64) :=
  propLogic26 _ _ _ Shared03.fact357 fact14 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h869 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h870 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact342 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h873 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h874 : Nonempty Prop := condition7
  propLogic61 _ _ _ _ _ Shared03.fact365 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h877 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h878 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h881 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h882 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact354 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact373 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h885 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h886 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact358 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact374 : ¬(CompactSpace (sp64)) :=
  have _h889 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h890 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact356 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact375 : ¬(LocallyCompactSpace (sp64)) :=
  have _h893 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h894 : Nonempty Prop := condition7
  propLogic100 _ _ _ Shared03.fact353 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact376 : ¬(PrespectralSpace (sp64)) :=
  have _h897 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h898 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact377 : TopologyByExample.CoherentSpace (sp64) :=
  have _h901 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h902 : Nonempty Prop := condition7
  propLogic130 _ _ _ _ _ Shared03.fact355 fact1 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h905 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h906 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact363 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h909 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h910 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact340 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact380 : ¬(Finite (sp64)) :=
  have _h913 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h914 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact361 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact381 : ¬(Countable (sp64)) :=
  have _h917 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h918 : Nonempty Prop := condition7
  propLogic41 _ _ _ Shared03.fact359 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact382 : FirstCountableTopology (sp64) :=
  propLogic26 _ _ _ Shared03.fact362 fact85 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact383 : SecondCountableTopology (sp64) :=
  propLogic26 _ _ _ Shared03.fact349 fact84 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact384 : ¬(BaireSpace (sp64)) :=
  have _h925 : Nonempty TopologyByExample.ErdosSpace := condition362
  have _h926 : Nonempty Prop := condition7
  propLogic87 _ _ _ _ _ _ _ Shared03.fact348 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact385 : T0Space (sp64) :=
  propLogic26 _ _ _ Shared03.fact366 fact0 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact386 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic35 _ _ fact337 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition387 : Nonempty (sp63) := by
  have h934 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h934
  have h933 : Nonempty (sp63) := inferInstance
  exact h933
private theorem fact388 : ¬(T1Space (sp50)) :=
  have _h935 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h938 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact390 : ¬(T2Space (sp50)) :=
  have _h941 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact391 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic35 _ _ fact341 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic35 _ _ fact342 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact393 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic35 _ _ fact343 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic35 _ _ fact344 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact395 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic35 _ _ fact345 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact396 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic35 _ _ fact346 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact397 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic35 _ _ fact347 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact398 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic35 _ _ fact348 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact399 : CompactSpace (sp50) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact400 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic35 _ _ fact350 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact401 : ¬(PrespectralSpace (sp50)) :=
  propLogic35 _ _ fact351 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact402 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic36 _ _ fact352 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ fact353 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h970 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact405 : ¬(Finite (sp50)) :=
  propLogic35 _ _ fact355 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact406 : ¬(Countable (sp50)) :=
  propLogic35 _ _ fact356 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact407 : FirstCountableTopology (sp50) :=
  propLogic36 _ _ fact357 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact408 : SecondCountableTopology (sp50) :=
  propLogic36 _ _ fact358 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact409 : ¬(BaireSpace (sp50)) :=
  propLogic35 _ _ fact359 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact410 : T0Space (sp50) :=
  propLogic36 _ _ fact360 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact411 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact961 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact412 : ¬(T1Space (sp56)) :=
  have _h987 : Nonempty TopologyByExample.RealScottSpace := condition160
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact413 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h990 : Nonempty TopologyByExample.RealScottSpace := condition160
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact414 : ¬(T2Space (sp56)) :=
  have _h993 : Nonempty TopologyByExample.RealScottSpace := condition160
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact415 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic18 _ _ Shared03.fact571 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact416 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic18 _ _ Shared03.fact587 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact417 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic18 _ _ Shared03.fact588 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact418 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic18 _ _ Shared02.fact949 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact419 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic20 _ _ Shared03.fact580 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact420 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact951 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact421 : TopologyByExample.CSpace (sp56) :=
  propLogic20 _ _ Shared02.fact953 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact422 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic20 _ _ Shared02.fact957 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact423 : CompactSpace (sp56) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact424 : LocallyCompactSpace (sp56) :=
  propLogic20 _ _ Shared02.fact956 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact425 : ¬(PrespectralSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact950 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact426 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic20 _ _ Shared03.fact565 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact960 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1022 : Nonempty TopologyByExample.RealScottSpace := condition160
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact429 : ¬(Finite (sp56)) :=
  propLogic18 _ _ Shared02.fact958 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact430 : ¬(Countable (sp56)) :=
  propLogic18 _ _ Shared02.fact948 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact431 : FirstCountableTopology (sp56) :=
  propLogic20 _ _ Shared03.fact575 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact432 : SecondCountableTopology (sp56) :=
  propLogic20 _ _ Shared03.fact574 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact433 : ¬(BaireSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact952 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact434 : T0Space (sp56) :=
  propLogic20 _ _ Shared03.fact586 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact435 : T1Space (ℕ → ℚ) :=
  propLogic20 _ _ Shared02.fact909 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact436 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact437 : T2Space (ℕ → ℚ) :=
  propLogic20 _ _ Shared03.fact73 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact438 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact439 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact440 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact438 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact441 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact442 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact443 : ¬(Subsingleton ℚ) :=
  have _h1055 : Nonempty ℚ := condition134
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact444 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic7 _ _ _ Shared03.fact52 fact443 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact445 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic9 _ _ _ Shared03.fact73 fact444 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact446 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic78 _ _ _ fact445 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact447 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic9 _ _ _ fact436 fact447 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact449 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared02.fact935 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact450 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact449 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact451 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact452 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact453 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic32 _ _ _ fact441 fact450 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact454 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic18 _ _ Shared02.fact935 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact455 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact456 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact458 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic20 _ _ Shared02.fact947 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact459 : ¬(Finite (ℕ → ℚ)) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact460 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared02.fact935 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact461 : ¬(Countable (ℕ → ℚ)) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact462 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic20 _ _ Shared03.fact54 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact463 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic20 _ _ Shared03.fact55 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact464 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic52 _ _ _ _ Shared03.fact52 Shared02.fact909 fact442 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact465 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic17 _ _ fact464 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition466 : Nonempty (ℕ → ℚ) := by
  have h1098 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1098
private theorem fact467 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1099 : Nonempty (ℕ → ℚ) := condition466
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact468 : T0Space (ℕ → ℚ) :=
  propLogic20 _ _ Shared02.fact921 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1070 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact470 : ¬(T1Space (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1072 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1064 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact472 : ¬(T2Space (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1074 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact473 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1060 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact474 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1075 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1069 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact476 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic67 _ _ _ Shared02.fact930 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact945 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact478 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact932 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact479 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact931 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact480 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact481 : ¬(CompactSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact482 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact483 : ¬(PrespectralSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact484 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1055 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic80 _ _ _ Shared02.fact1078 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact487 : ¬(Finite (sp23)) :=
  propLogic67 _ _ _ Shared02.fact943 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact488 : Countable (sp23) :=
  propLogic66 _ _ _ Shared03.fact52 Shared02.fact1059 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact489 : FirstCountableTopology (sp23) :=
  propLogic66 _ _ _ Shared03.fact54 Shared02.fact1061 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact490 : SecondCountableTopology (sp23) :=
  propLogic66 _ _ _ Shared03.fact55 Shared02.fact1068 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact491 : ¬(BaireSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact897 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact492 : T0Space (sp23) :=
  propLogic66 _ _ _ Shared02.fact921 Shared02.fact1071 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact493 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact770 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(T1Space (sp34)) :=
  propLogic40 _ _ _ Shared02.fact772 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact765 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(T2Space (sp34)) :=
  propLogic40 _ _ _ Shared02.fact773 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : TopologyByExample.DSpace (sp65) :=
  propLogic8 _ _ _ Shared03.fact830 Shared02.fact910 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact498 : TopologyByExample.DSpace (sp34) :=
  propLogic38 _ _ _ fact497 Shared02.fact762 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact774 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact769 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic40 _ _ _ Shared02.fact752 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact767 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact753 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact755 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition505 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1177 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1177
private theorem fact506 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1178 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1179 : Nonempty ℚ := condition134
  propLogic43 _ _ _ Shared02.fact942 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact507 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact506 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(CompactSpace (sp65)) :=
  have _h1184 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1185 : Nonempty ℚ := condition134
  propLogic43 _ _ _ Shared02.fact935 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact509 : ¬(CompactSpace (sp34)) :=
  propLogic41 _ _ _ fact508 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1190 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1191 : Nonempty ℚ := condition134
  propLogic46 _ _ _ Shared02.fact896 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact511 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact510 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : ¬(PrespectralSpace (sp65)) :=
  have _h1196 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1197 : Nonempty ℚ := condition134
  propLogic43 _ _ _ Shared02.fact936 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact513 : ¬(PrespectralSpace (sp34)) :=
  propLogic41 _ _ _ fact512 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1202 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1203 : Nonempty ℚ := condition134
  propLogic56 _ _ _ _ _ Shared03.fact279 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact515 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic41 _ _ _ fact514 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1208 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1209 : Nonempty ℚ := condition134
  propLogic39 _ _ _ Shared03.fact314 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact517 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic41 _ _ _ fact516 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(Finite (sp34)) :=
  propLogic40 _ _ _ Shared02.fact763 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : Countable (sp65) :=
  propLogic8 _ _ _ Shared03.fact297 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact521 : Countable (sp34) :=
  propLogic38 _ _ _ fact520 Shared02.fact761 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : FirstCountableTopology (sp65) :=
  propLogic8 _ _ _ Shared03.fact835 Shared03.fact54 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact523 : FirstCountableTopology (sp34) :=
  propLogic38 _ _ _ fact522 Shared02.fact764 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : SecondCountableTopology (sp65) :=
  propLogic8 _ _ _ Shared03.fact1111 Shared03.fact55 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact525 : SecondCountableTopology (sp34) :=
  propLogic38 _ _ _ fact524 Shared02.fact768 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(BaireSpace (sp34)) :=
  propLogic40 _ _ _ Shared02.fact754 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : T0Space (sp65) :=
  propLogic8 _ _ _ Shared03.fact328 Shared02.fact921 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact528 : T0Space (sp34) :=
  propLogic38 _ _ _ fact527 Shared02.fact771 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : TopologyByExample.TDSpace (sp47) :=
  propLogic66 _ _ _ Shared02.fact918 Shared00.fact639 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact530 : ¬(T1Space (sp47)) :=
  propLogic80 _ _ _ Shared00.fact643 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact627 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact532 : ¬(T2Space (sp47)) :=
  propLogic80 _ _ _ Shared00.fact645 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact533 : TopologyByExample.DSpace (sp47) :=
  propLogic66 _ _ _ Shared02.fact910 Shared00.fact617 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact534 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact646 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact535 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact636 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact536 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic80 _ _ _ Shared00.fact587 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact537 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact633 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact594 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact600 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact540 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact541 : ¬(CompactSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact542 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact543 : ¬(PrespectralSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact602 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact630 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact649 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : ¬(Finite (sp47)) :=
  propLogic80 _ _ _ Shared00.fact621 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : Countable (sp47) :=
  propLogic66 _ _ _ Shared03.fact52 Shared00.fact615 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : FirstCountableTopology (sp47) :=
  propLogic66 _ _ _ Shared03.fact54 Shared00.fact625 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact550 : SecondCountableTopology (sp47) :=
  propLogic66 _ _ _ Shared03.fact55 Shared00.fact635 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact551 : ¬(BaireSpace (sp47)) :=
  propLogic80 _ _ _ Shared00.fact599 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact552 : T0Space (sp47) :=
  propLogic66 _ _ _ Shared02.fact921 Shared00.fact641 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact553 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact324 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(T1Space (sp45)) :=
  propLogic80 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic80 _ _ _ Shared02.fact876 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(T2Space (sp45)) :=
  propLogic80 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : TopologyByExample.DSpace (sp45) :=
  propLogic66 _ _ _ Shared02.fact910 Shared02.fact873 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic66 _ _ _ Shared02.fact946 Shared02.fact889 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : TopologyByExample.SoberSpace (sp45) :=
  propLogic66 _ _ _ Shared02.fact915 Shared02.fact884 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic80 _ _ _ Shared02.fact858 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact945 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact932 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact931 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(CompactSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(PrespectralSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact281 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic80 _ _ _ Shared02.fact890 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(Finite (sp45)) :=
  propLogic80 _ _ _ Shared02.fact874 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : Countable (sp45) :=
  propLogic66 _ _ _ Shared03.fact52 Shared03.fact298 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : FirstCountableTopology (sp45) :=
  propLogic66 _ _ _ Shared03.fact54 Shared02.fact875 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : SecondCountableTopology (sp45) :=
  propLogic66 _ _ _ Shared03.fact55 Shared02.fact882 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(BaireSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact897 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : T0Space (sp45) :=
  propLogic66 _ _ _ Shared02.fact921 Shared03.fact329 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : TopologyByExample.TDSpace (sp65) :=
  propLogic8 _ _ _ Shared01.fact453 Shared02.fact918 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact578 : ¬(T1Space (sp65)) :=
  have _h1333 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1334 : Nonempty ℚ := condition134
  propLogic39 _ _ _ Shared03.fact855 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact579 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1337 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1338 : Nonempty ℚ := condition134
  propLogic49 _ _ _ Shared03.fact838 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact580 : ¬(T2Space (sp65)) :=
  have _h1341 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1342 : Nonempty ℚ := condition134
  propLogic39 _ _ _ Shared03.fact857 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact581 : TopologyByExample.SoberSpace (sp65) :=
  propLogic8 _ _ _ Shared03.fact847 Shared02.fact915 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact582 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic5 _ _ fact581 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp65)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1349 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1350 : Nonempty ℚ := condition134
  propLogic43 _ _ _ Shared02.fact930 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1353 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1354 : Nonempty ℚ := condition134
  propLogic47 _ _ _ _ _ Shared02.fact945 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1357 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1358 : Nonempty ℚ := condition134
  propLogic43 _ _ _ Shared02.fact932 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1361 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1362 : Nonempty ℚ := condition134
  propLogic43 _ _ _ Shared02.fact931 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact587 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1365 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1366 : Nonempty ℚ := condition134
  propLogic39 _ _ _ Shared03.fact862 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact588 : ¬(Finite (sp65)) :=
  have _h1369 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1370 : Nonempty ℚ := condition134
  propLogic39 _ _ _ Shared01.fact445 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact589 : ¬(BaireSpace (sp65)) :=
  have _h1373 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  have _h1374 : Nonempty ℚ := condition134
  propLogic84 _ _ _ _ _ _ _ Shared02.fact897 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact590 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic35 _ _ fact469 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition591 : Nonempty (sp23) := by
  have h1380 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h1380
  have h1379 : Nonempty (sp23) := inferInstance
  exact h1379
private theorem fact592 : ¬(T1Space (sp10)) :=
  have _h1381 : Nonempty (sp23) := condition591
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1384 : Nonempty (sp23) := condition591
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact594 : ¬(T2Space (sp10)) :=
  have _h1387 : Nonempty (sp23) := condition591
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact595 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic35 _ _ fact473 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact596 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic35 _ _ fact474 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact597 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic35 _ _ fact475 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact598 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic35 _ _ fact476 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact599 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic35 _ _ fact477 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic35 _ _ fact478 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic35 _ _ fact479 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact602 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic35 _ _ fact480 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact603 : CompactSpace (sp10) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact604 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic35 _ _ fact482 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact605 : ¬(PrespectralSpace (sp10)) :=
  propLogic35 _ _ fact483 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact606 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic35 _ _ fact484 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic35 _ _ fact485 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1416 : Nonempty (sp23) := condition591
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact609 : ¬(Finite (sp10)) :=
  propLogic35 _ _ fact487 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact610 : Countable (sp10) :=
  propLogic36 _ _ fact488 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact611 : FirstCountableTopology (sp10) :=
  propLogic36 _ _ fact489 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact612 : SecondCountableTopology (sp10) :=
  propLogic36 _ _ fact490 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact613 : ¬(BaireSpace (sp10)) :=
  propLogic35 _ _ fact491 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact614 : T0Space (sp10) :=
  propLogic36 _ _ fact492 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact615 : TopologyByExample.TDSpace (sp51) :=
  propLogic36 _ _ fact577 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact616 : TopologyByExample.TDSpace (sp29) :=
  propLogic37 _ _ _ Shared03.fact613 fact615 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact617 : ¬(T1Space (sp29)) :=
  propLogic39 _ _ _ Shared03.fact615 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic39 _ _ _ Shared02.fact1063 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact619 : ¬(T2Space (sp29)) :=
  propLogic39 _ _ _ Shared02.fact1073 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact620 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic39 _ _ _ Shared03.fact220 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic39 _ _ _ Shared03.fact987 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic39 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact623 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic35 _ _ fact583 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic43 _ _ _ fact623 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic35 _ _ fact584 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact626 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic43 _ _ _ fact625 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact627 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic35 _ _ fact585 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact628 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ _ fact627 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact629 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic35 _ _ fact586 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact630 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ _ fact629 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact631 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic35 _ _ fact506 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact632 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic43 _ _ _ fact631 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact633 : CompactSpace (sp51) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact634 : CompactSpace (sp29) :=
  propLogic37 _ _ _ Shared03.fact287 fact633 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact635 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic35 _ _ fact510 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact636 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ _ fact635 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact637 : ¬(PrespectralSpace (sp51)) :=
  propLogic35 _ _ fact512 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact638 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ _ fact637 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact639 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic35 _ _ fact514 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact640 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic43 _ _ _ fact639 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact641 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic35 _ _ fact516 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ _ fact641 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic39 _ _ _ Shared02.fact1077 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact644 : ¬(Finite (sp29)) :=
  propLogic39 _ _ _ Shared02.fact1062 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact645 : Countable (sp51) :=
  propLogic36 _ _ fact520 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact646 : Countable (sp29) :=
  propLogic37 _ _ _ Shared03.fact215 fact645 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact647 : FirstCountableTopology (sp51) :=
  propLogic36 _ _ fact522 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact648 : FirstCountableTopology (sp29) :=
  propLogic37 _ _ _ Shared03.fact978 fact647 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact649 : SecondCountableTopology (sp51) :=
  propLogic36 _ _ fact524 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact650 : SecondCountableTopology (sp29) :=
  propLogic37 _ _ _ Shared03.fact985 fact649 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact651 : ¬(BaireSpace (sp29)) :=
  propLogic39 _ _ _ Shared03.fact970 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact652 : T0Space (sp51) :=
  propLogic36 _ _ fact527 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact653 : T0Space (sp29) :=
  propLogic37 _ _ _ Shared03.fact259 fact652 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact654 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic35 _ _ fact493 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition655 : Nonempty (sp65) := by
  have h1513 : Nonempty TopologyByExample.PosetTwoZeros := condition505
  let : Nonempty TopologyByExample.PosetTwoZeros := h1513
  have h1514 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h1514
  have h1512 : Nonempty (sp65) := inferInstance
  exact h1512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition656 : Nonempty (sp34) := by
  have h1515 : Nonempty (sp65) := condition655
  let : Nonempty (sp65) := h1515
  have h1511 : Nonempty (sp34) := inferInstance
  exact h1511
private theorem fact657 : ¬(T1Space (sp14)) :=
  have _h1516 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact658 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1519 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact659 : ¬(T2Space (sp14)) :=
  have _h1522 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact660 : TopologyByExample.DSpace (sp14) :=
  propLogic36 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact661 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic35 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact662 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic35 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact663 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic35 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact664 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic35 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact665 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic35 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact666 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic35 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact667 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic35 _ _ fact507 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact668 : CompactSpace (sp14) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact669 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic35 _ _ fact511 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact670 : ¬(PrespectralSpace (sp14)) :=
  propLogic35 _ _ fact513 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact671 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic35 _ _ fact515 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact672 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic35 _ _ fact517 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact673 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1551 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact674 : ¬(Finite (sp14)) :=
  propLogic35 _ _ fact519 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact675 : Countable (sp14) :=
  propLogic36 _ _ fact521 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact676 : FirstCountableTopology (sp14) :=
  propLogic36 _ _ fact523 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact677 : SecondCountableTopology (sp14) :=
  propLogic36 _ _ fact525 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact678 : ¬(BaireSpace (sp14)) :=
  propLogic35 _ _ fact526 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact679 : T0Space (sp14) :=
  propLogic36 _ _ fact528 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact680 : TopologyByExample.TDSpace (sp38) :=
  propLogic37 _ _ _ Shared03.fact554 fact615 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact681 : ¬(T1Space (sp51)) :=
  have _h1569 : Nonempty (sp65) := condition655
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact682 : ¬(T1Space (sp38)) :=
  propLogic43 _ _ _ fact681 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact683 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact684 : ¬(T2Space (sp38)) :=
  propLogic39 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact685 : TopologyByExample.DSpace (sp51) :=
  propLogic36 _ _ fact497 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact686 : TopologyByExample.DSpace (sp38) :=
  propLogic37 _ _ _ Shared03.fact533 fact685 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact688 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact551 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact689 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic39 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact690 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact691 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact718 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact692 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact717 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact693 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic43 _ _ _ fact631 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact694 : CompactSpace (sp38) :=
  propLogic37 _ _ _ Shared03.fact726 fact633 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact695 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic43 _ _ _ fact635 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact696 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ _ fact637 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact697 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic43 _ _ _ fact639 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ _ fact641 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact700 : ¬(Finite (sp38)) :=
  propLogic39 _ _ _ Shared03.fact746 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact701 : Countable (sp38) :=
  propLogic37 _ _ _ Shared03.fact520 fact645 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact702 : FirstCountableTopology (sp38) :=
  propLogic37 _ _ _ Shared03.fact539 fact647 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact703 : SecondCountableTopology (sp38) :=
  propLogic37 _ _ _ Shared03.fact538 fact649 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact704 : ¬(BaireSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact705 : T0Space (sp38) :=
  propLogic37 _ _ _ Shared03.fact557 fact652 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact706 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic35 _ _ fact553 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition707 : Nonempty (sp45) := by
  have h1622 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h1622
  have h1621 : Nonempty (sp45) := inferInstance
  exact h1621
private theorem fact708 : ¬(T1Space (sp25)) :=
  have _h1623 : Nonempty (sp45) := condition707
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1626 : Nonempty (sp45) := condition707
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact710 : ¬(T2Space (sp25)) :=
  have _h1629 : Nonempty (sp45) := condition707
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact711 : TopologyByExample.DSpace (sp25) :=
  propLogic36 _ _ fact557 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact712 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic36 _ _ fact558 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact713 : TopologyByExample.SoberSpace (sp25) :=
  propLogic36 _ _ fact559 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact714 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic35 _ _ fact560 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact715 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic35 _ _ fact561 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact716 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic35 _ _ fact562 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact717 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic35 _ _ fact563 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact718 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic35 _ _ fact564 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact719 : CompactSpace (sp25) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact720 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic35 _ _ fact566 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact721 : ¬(PrespectralSpace (sp25)) :=
  propLogic35 _ _ fact567 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact722 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic35 _ _ fact568 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact723 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic35 _ _ fact569 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact724 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1658 : Nonempty (sp45) := condition707
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact725 : ¬(Finite (sp25)) :=
  propLogic35 _ _ fact571 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact726 : Countable (sp25) :=
  propLogic36 _ _ fact572 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact727 : FirstCountableTopology (sp25) :=
  propLogic36 _ _ fact573 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact728 : SecondCountableTopology (sp25) :=
  propLogic36 _ _ fact574 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact729 : ¬(BaireSpace (sp25)) :=
  propLogic35 _ _ fact575 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact730 : T0Space (sp25) :=
  propLogic36 _ _ fact576 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact731 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1673 : Nonempty (sp65) := condition655
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact732 : ¬(T2Space (sp51)) :=
  have _h1676 : Nonempty (sp65) := condition655
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact733 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic36 _ _ fact582 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact734 : TopologyByExample.SoberSpace (sp51) :=
  propLogic36 _ _ fact581 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1683 : Nonempty (sp65) := condition655
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact736 : ¬(Finite (sp51)) :=
  propLogic35 _ _ fact588 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact737 : ¬(BaireSpace (sp51)) :=
  propLogic35 _ _ fact589 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact738 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1145 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact739 : ¬(T1Space (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1148 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1135 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact741 : ¬(T2Space (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1150 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact742 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1130 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1151 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1144 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact745 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic67 _ _ _ Shared02.fact930 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact746 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact945 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact747 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact932 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact931 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact749 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact750 : ¬(CompactSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact751 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact752 : ¬(PrespectralSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact753 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic66 _ _ _ Shared02.fact934 Shared01.fact1124 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic80 _ _ _ Shared01.fact1154 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact756 : ¬(Finite (sp44)) :=
  propLogic67 _ _ _ Shared02.fact943 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact757 : Countable (sp44) :=
  propLogic66 _ _ _ Shared03.fact52 Shared01.fact1129 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact758 : FirstCountableTopology (sp44) :=
  propLogic66 _ _ _ Shared03.fact54 Shared01.fact1132 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact759 : SecondCountableTopology (sp44) :=
  propLogic66 _ _ _ Shared03.fact55 Shared01.fact1141 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact760 : ¬(BaireSpace (sp44)) :=
  propLogic67 _ _ _ Shared02.fact897 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact761 : T0Space (sp44) :=
  propLogic66 _ _ _ Shared02.fact921 Shared01.fact1146 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact762 : TopologyByExample.TDSpace (sp66) :=
  propLogic38 _ _ _ Shared02.fact918 Shared03.fact613 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(T1Space (sp66)) :=
  propLogic40 _ _ _ Shared03.fact615 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact1063 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(T2Space (sp66)) :=
  propLogic40 _ _ _ Shared02.fact1073 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact766 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic40 _ _ _ Shared03.fact220 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact767 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic40 _ _ _ Shared03.fact987 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic40 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic41 _ _ _ Shared02.fact930 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact945 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact932 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact931 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(CompactSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(PrespectralSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic38 _ _ _ Shared02.fact934 Shared01.fact1123 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic41 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact1077 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(Finite (sp66)) :=
  propLogic40 _ _ _ Shared02.fact1062 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : Countable (sp66) :=
  propLogic38 _ _ _ Shared03.fact52 Shared03.fact215 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : FirstCountableTopology (sp66) :=
  propLogic38 _ _ _ Shared03.fact54 Shared03.fact978 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : SecondCountableTopology (sp66) :=
  propLogic38 _ _ _ Shared03.fact55 Shared03.fact985 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : ¬(BaireSpace (sp66)) :=
  propLogic40 _ _ _ Shared03.fact970 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact785 : T0Space (sp66) :=
  propLogic38 _ _ _ Shared02.fact921 Shared03.fact259 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact786 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact770 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(T1Space (sp55)) :=
  propLogic80 _ _ _ Shared02.fact772 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact765 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(T2Space (sp55)) :=
  propLogic80 _ _ _ Shared02.fact773 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : TopologyByExample.DSpace (sp55) :=
  propLogic66 _ _ _ Shared02.fact910 Shared02.fact762 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact774 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact769 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic80 _ _ _ Shared02.fact752 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact767 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact753 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact755 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic67 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(CompactSpace (sp55)) :=
  propLogic67 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic67 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(PrespectralSpace (sp55)) :=
  propLogic67 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic66 _ _ _ Shared02.fact934 Shared02.fact757 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic67 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(Finite (sp55)) :=
  propLogic80 _ _ _ Shared02.fact763 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : Countable (sp55) :=
  propLogic66 _ _ _ Shared03.fact52 Shared02.fact761 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : FirstCountableTopology (sp55) :=
  propLogic66 _ _ _ Shared03.fact54 Shared02.fact764 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : SecondCountableTopology (sp55) :=
  propLogic66 _ _ _ Shared03.fact55 Shared02.fact768 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : ¬(BaireSpace (sp55)) :=
  propLogic80 _ _ _ Shared02.fact754 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : T0Space (sp55) :=
  propLogic66 _ _ _ Shared02.fact921 Shared02.fact771 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : TopologyByExample.TDSpace (sp58) :=
  propLogic38 _ _ _ Shared02.fact918 Shared01.fact236 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(T1Space (sp58)) :=
  propLogic40 _ _ _ Shared01.fact239 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact229 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : ¬(T2Space (sp58)) :=
  propLogic40 _ _ _ Shared01.fact240 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : TopologyByExample.DSpace (sp58) :=
  propLogic38 _ _ _ Shared02.fact910 Shared01.fact221 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact241 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact235 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact817 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic40 _ _ _ Shared01.fact197 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact233 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact204 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact211 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(CompactSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : ¬(PrespectralSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic38 _ _ _ Shared02.fact934 Shared01.fact214 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact242 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : ¬(Finite (sp58)) :=
  propLogic40 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact829 : Countable (sp58) :=
  propLogic38 _ _ _ Shared03.fact52 Shared01.fact220 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact830 : FirstCountableTopology (sp58) :=
  propLogic38 _ _ _ Shared03.fact54 Shared01.fact228 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact831 : SecondCountableTopology (sp58) :=
  propLogic38 _ _ _ Shared03.fact55 Shared01.fact234 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact832 : ¬(BaireSpace (sp58)) :=
  propLogic40 _ _ _ Shared01.fact210 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact833 : T0Space (sp58) :=
  propLogic38 _ _ _ Shared02.fact921 Shared01.fact238 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact834 : TopologyByExample.TDSpace (sp69) :=
  propLogic38 _ _ _ Shared02.fact918 Shared03.fact554 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : T1Space (sp69) :=
  propLogic38 _ _ _ Shared02.fact909 Shared03.fact521 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(T2Space (sp69)) :=
  propLogic40 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : TopologyByExample.DSpace (sp69) :=
  propLogic38 _ _ _ Shared02.fact910 Shared03.fact533 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact551 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic40 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact718 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact717 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(CompactSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(PrespectralSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic38 _ _ _ Shared02.fact934 Shared02.fact319 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : ¬(Finite (sp69)) :=
  propLogic40 _ _ _ Shared03.fact746 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : Countable (sp69) :=
  propLogic38 _ _ _ Shared03.fact52 Shared03.fact520 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact854 : FirstCountableTopology (sp69) :=
  propLogic38 _ _ _ Shared03.fact54 Shared03.fact539 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact855 : SecondCountableTopology (sp69) :=
  propLogic38 _ _ _ Shared03.fact55 Shared03.fact538 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact856 : ¬(BaireSpace (sp69)) :=
  propLogic40 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact857 : T0Space (sp69) :=
  propLogic38 _ _ _ Shared02.fact921 Shared03.fact557 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact858 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact169 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact859 : ¬(T1Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact908 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact860 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact895 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact861 : ¬(T2Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact910 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact862 : TopologyByExample.DSpace (sp62) :=
  propLogic38 _ _ _ Shared02.fact910 Shared03.fact621 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact863 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic38 _ _ _ Shared02.fact946 Shared03.fact623 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact864 : TopologyByExample.SoberSpace (sp62) :=
  propLogic38 _ _ _ Shared02.fact915 Shared03.fact622 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact865 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic40 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact866 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact945 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact867 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact932 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact868 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact931 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact869 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact942 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact870 : ¬(CompactSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact935 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact871 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact896 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact872 : ¬(PrespectralSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact936 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact873 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic38 _ _ _ Shared02.fact934 Shared03.fact185 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact914 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact876 : ¬(Finite (sp62)) :=
  propLogic40 _ _ _ Shared03.fact225 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact877 : Countable (sp62) :=
  propLogic38 _ _ _ Shared03.fact52 Shared03.fact213 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact878 : FirstCountableTopology (sp62) :=
  propLogic38 _ _ _ Shared03.fact54 Shared03.fact633 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact879 : SecondCountableTopology (sp62) :=
  propLogic38 _ _ _ Shared03.fact55 Shared03.fact632 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact880 : ¬(BaireSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact897 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact881 : T0Space (sp62) :=
  propLogic38 _ _ _ Shared02.fact921 Shared03.fact168 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact882 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact883 : ¬(T1Space (sp26)) :=
  propLogic41 _ _ _ Shared03.fact908 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact895 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact885 : ¬(T2Space (sp26)) :=
  propLogic41 _ _ _ Shared03.fact910 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact886 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic39 _ _ _ Shared03.fact220 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact887 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic40 _ _ _ fact886 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact888 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic39 _ _ _ Shared03.fact987 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic40 _ _ _ fact888 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic39 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact891 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic40 _ _ _ fact890 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact892 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic41 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact893 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic18 _ _ Shared02.fact945 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic43 _ _ _ fact893 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact895 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic40 _ _ _ fact894 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact896 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic43 _ _ _ fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact897 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic40 _ _ _ fact896 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact898 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic43 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact899 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic40 _ _ _ fact898 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact900 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic43 _ _ _ fact105 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact901 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic40 _ _ _ fact900 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact902 : CompactSpace (sp53) :=
  propLogic37 _ _ _ Shared03.fact287 fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact903 : CompactSpace (sp26) :=
  propLogic38 _ _ _ Shared03.fact285 fact902 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact904 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic43 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact905 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic40 _ _ _ fact904 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact906 : ¬(PrespectralSpace (sp53)) :=
  propLogic43 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact907 : ¬(PrespectralSpace (sp26)) :=
  propLogic40 _ _ _ fact906 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact908 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic37 _ _ _ Shared01.fact1123 fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact909 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic38 _ _ _ Shared03.fact185 fact908 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic43 _ _ _ fact115 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic40 _ _ _ fact910 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact914 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact913 : ¬(Finite (sp26)) :=
  propLogic41 _ _ _ Shared03.fact225 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact914 : Countable (sp68) :=
  propLogic20 _ _ Shared03.fact52 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact915 : Countable (sp53) :=
  propLogic37 _ _ _ Shared03.fact215 fact914 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact916 : Countable (sp26) :=
  propLogic38 _ _ _ Shared03.fact213 fact915 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact917 : FirstCountableTopology (sp53) :=
  propLogic37 _ _ _ Shared03.fact978 fact120 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact918 : FirstCountableTopology (sp26) :=
  propLogic38 _ _ _ Shared03.fact633 fact917 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact919 : SecondCountableTopology (sp68) :=
  propLogic20 _ _ Shared03.fact55 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact920 : SecondCountableTopology (sp53) :=
  propLogic37 _ _ _ Shared03.fact985 fact919 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact921 : SecondCountableTopology (sp26) :=
  propLogic38 _ _ _ Shared03.fact632 fact920 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact922 : ¬(BaireSpace (sp53)) :=
  propLogic39 _ _ _ Shared03.fact970 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact923 : ¬(BaireSpace (sp26)) :=
  propLogic40 _ _ _ fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact924 : T0Space (sp53) :=
  propLogic37 _ _ _ Shared03.fact259 fact125 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact925 : T0Space (sp26) :=
  propLogic38 _ _ _ Shared03.fact168 fact924 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact926 : TopologyByExample.TDSpace (sp53) :=
  propLogic37 _ _ _ Shared03.fact613 fact90 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact927 : ¬(T1Space (sp53)) :=
  propLogic39 _ _ _ Shared03.fact615 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic39 _ _ _ Shared02.fact1063 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact929 : ¬(T2Space (sp53)) :=
  propLogic39 _ _ _ Shared02.fact1073 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic43 _ _ _ fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic39 _ _ _ Shared02.fact1077 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact932 : ¬(Finite (sp53)) :=
  propLogic39 _ _ _ Shared02.fact1062 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact933 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact770 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : ¬(T1Space (sp37)) :=
  propLogic80 _ _ _ Shared02.fact772 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact765 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(T2Space (sp37)) :=
  propLogic80 _ _ _ Shared02.fact773 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : TopologyByExample.DSpace (sp68) :=
  propLogic20 _ _ Shared02.fact910 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact938 : TopologyByExample.DSpace (sp37) :=
  propLogic66 _ _ _ fact937 Shared02.fact762 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact774 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact769 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic80 _ _ _ Shared02.fact752 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact767 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact943 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact753 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact944 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact755 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic67 _ _ _ fact105 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : CompactSpace (sp37) :=
  propLogic66 _ _ _ fact107 Shared02.fact758 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact947 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic67 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : ¬(PrespectralSpace (sp37)) :=
  propLogic67 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic66 _ _ _ fact113 Shared02.fact757 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic67 _ _ _ fact115 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : ¬(Finite (sp37)) :=
  propLogic80 _ _ _ Shared02.fact763 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact953 : Countable (sp37) :=
  propLogic66 _ _ _ fact914 Shared02.fact761 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact954 : FirstCountableTopology (sp37) :=
  propLogic66 _ _ _ fact120 Shared02.fact764 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact955 : SecondCountableTopology (sp37) :=
  propLogic66 _ _ _ fact919 Shared02.fact768 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact956 : ¬(BaireSpace (sp37)) :=
  propLogic80 _ _ _ Shared02.fact754 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact957 : T0Space (sp37) :=
  propLogic66 _ _ _ fact125 Shared02.fact771 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact958 : TopologyByExample.TDSpace (sp60) :=
  propLogic37 _ _ _ Shared03.fact554 fact90 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact959 : ¬(T1Space (sp68)) :=
  have _h2133 : Nonempty ℚ := condition134
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact960 : ¬(T1Space (sp60)) :=
  propLogic43 _ _ _ fact959 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact962 : ¬(T2Space (sp60)) :=
  propLogic39 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact963 : TopologyByExample.DSpace (sp60) :=
  propLogic37 _ _ _ Shared03.fact533 fact937 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact964 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact965 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact551 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact966 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic39 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact718 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact969 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact717 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact970 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic43 _ _ _ fact105 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact971 : CompactSpace (sp60) :=
  propLogic37 _ _ _ Shared03.fact726 fact107 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact972 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic43 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact973 : ¬(PrespectralSpace (sp60)) :=
  propLogic43 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact974 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic37 _ _ _ Shared02.fact319 fact113 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ _ fact115 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact977 : ¬(Finite (sp60)) :=
  propLogic39 _ _ _ Shared03.fact746 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact978 : Countable (sp60) :=
  propLogic37 _ _ _ Shared03.fact520 fact914 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact979 : FirstCountableTopology (sp60) :=
  propLogic37 _ _ _ Shared03.fact539 fact120 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact980 : SecondCountableTopology (sp60) :=
  propLogic37 _ _ _ Shared03.fact538 fact919 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact981 : ¬(BaireSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact982 : T0Space (sp60) :=
  propLogic37 _ _ _ Shared03.fact557 fact125 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact983 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic39 _ _ _ Shared03.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact984 : ¬(T1Space (sp49)) :=
  propLogic39 _ _ _ Shared03.fact908 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic39 _ _ _ Shared03.fact895 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact986 : ¬(T2Space (sp49)) :=
  propLogic39 _ _ _ Shared03.fact910 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact987 : TopologyByExample.DSpace (sp49) :=
  propLogic37 _ _ _ Shared03.fact621 fact937 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact988 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic20 _ _ Shared02.fact946 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact989 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic37 _ _ _ Shared03.fact623 fact988 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact990 : TopologyByExample.SoberSpace (sp68) :=
  propLogic20 _ _ Shared02.fact915 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact991 : TopologyByExample.SoberSpace (sp49) :=
  propLogic37 _ _ _ Shared03.fact622 fact990 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic39 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic43 _ _ _ fact893 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic43 _ _ _ fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic43 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact996 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic43 _ _ _ fact105 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact997 : CompactSpace (sp49) :=
  propLogic37 _ _ _ Shared03.fact285 fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact998 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic43 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact999 : ¬(PrespectralSpace (sp49)) :=
  propLogic43 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1000 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic37 _ _ _ Shared03.fact185 fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic43 _ _ _ fact115 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic39 _ _ _ Shared03.fact914 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1003 : ¬(Finite (sp49)) :=
  propLogic39 _ _ _ Shared03.fact225 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1004 : Countable (sp49) :=
  propLogic37 _ _ _ Shared03.fact213 fact914 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1005 : FirstCountableTopology (sp49) :=
  propLogic37 _ _ _ Shared03.fact633 fact120 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1006 : SecondCountableTopology (sp49) :=
  propLogic37 _ _ _ Shared03.fact632 fact919 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1007 : ¬(BaireSpace (sp49)) :=
  propLogic43 _ _ _ fact123 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1008 : T0Space (sp49) :=
  propLogic37 _ _ _ Shared03.fact168 fact125 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1009 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2233 : Nonempty ℚ := condition134
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1010 : ¬(T2Space (sp68)) :=
  have _h2236 : Nonempty ℚ := condition134
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1011 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2239 : Nonempty ℚ := condition134
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1012 : ¬(Finite (sp68)) :=
  propLogic18 _ _ Shared02.fact943 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1013 : TopologyByExample.TDSpace (sp18) :=
  propLogic36 _ _ fact37 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1014 : Nonempty (sp40) := by
  have h2247 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h2247
  have h2246 : Nonempty (sp40) := inferInstance
  exact h2246
private theorem fact1015 : ¬(T1Space (sp18)) :=
  have _h2248 : Nonempty (sp40) := condition1014
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2251 : Nonempty (sp40) := condition1014
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1017 : ¬(T2Space (sp18)) :=
  have _h2254 : Nonempty (sp40) := condition1014
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1018 : TopologyByExample.DSpace (sp18) :=
  propLogic36 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic35 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic35 _ _ fact43 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic88 _ _ fact44 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1022 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic89 _ _ _ fact45 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic35 _ _ fact46 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic35 _ _ fact47 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1025 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic35 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1026 : ¬(CompactSpace (sp18)) :=
  propLogic35 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1027 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic35 _ _ fact50 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1028 : ¬(PrespectralSpace (sp18)) :=
  propLogic35 _ _ fact51 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1029 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic35 _ _ fact52 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic35 _ _ fact53 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2283 : Nonempty (sp40) := condition1014
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1032 : ¬(Finite (sp18)) :=
  propLogic35 _ _ fact55 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1033 : Countable (sp18) :=
  propLogic36 _ _ fact56 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1034 : ¬(FirstCountableTopology (sp18)) :=
  propLogic35 _ _ fact57 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1035 : ¬(SecondCountableTopology (sp18)) :=
  propLogic35 _ _ fact58 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1036 : BaireSpace (sp18) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1037 : T0Space (sp18) :=
  propLogic36 _ _ fact60 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1038 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic35 _ _ fact153 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1039 : ¬(T1Space (sp19)) :=
  have _h2300 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2303 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1041 : ¬(T2Space (sp19)) :=
  have _h2306 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1042 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic35 _ _ fact157 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic35 _ _ fact158 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic35 _ _ fact159 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic88 _ _ fact163 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic89 _ _ _ fact165 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic35 _ _ fact167 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic35 _ _ fact169 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1049 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic35 _ _ fact170 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1050 : ¬(CompactSpace (sp19)) :=
  propLogic35 _ _ fact172 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1051 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic35 _ _ fact173 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1052 : ¬(PrespectralSpace (sp19)) :=
  propLogic35 _ _ fact175 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1053 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic35 _ _ fact176 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic35 _ _ fact178 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2335 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1056 : ¬(Finite (sp19)) :=
  propLogic35 _ _ fact182 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1057 : ¬(Countable (sp19)) :=
  propLogic35 _ _ fact184 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1058 : FirstCountableTopology (sp19) :=
  propLogic36 _ _ fact185 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1059 : SecondCountableTopology (sp19) :=
  propLogic36 _ _ fact187 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1060 : BaireSpace (sp19) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1061 : T0Space (sp19) :=
  propLogic36 _ _ fact189 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1062 : TopologyByExample.TDSpace (sp32) :=
  propLogic36 _ _ fact214 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1063 : Nonempty (sp52) := by
  have h2353 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h2353
  have h2352 : Nonempty (sp52) := inferInstance
  exact h2352
private theorem fact1064 : ¬(T1Space (sp32)) :=
  have _h2354 : Nonempty (sp52) := condition1063
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2357 : Nonempty (sp52) := condition1063
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1066 : ¬(T2Space (sp32)) :=
  have _h2360 : Nonempty (sp52) := condition1063
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1067 : TopologyByExample.DSpace (sp32) :=
  propLogic36 _ _ fact218 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic35 _ _ fact219 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic35 _ _ fact220 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic88 _ _ fact221 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic89 _ _ _ fact222 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic35 _ _ fact223 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic35 _ _ fact224 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1074 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic35 _ _ fact225 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1075 : ¬(CompactSpace (sp32)) :=
  propLogic35 _ _ fact226 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1076 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic35 _ _ fact227 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1077 : ¬(PrespectralSpace (sp32)) :=
  propLogic35 _ _ fact228 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1078 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic35 _ _ fact229 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic35 _ _ fact230 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2389 : Nonempty (sp52) := condition1063
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1081 : ¬(Finite (sp32)) :=
  propLogic35 _ _ fact232 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1082 : ¬(Countable (sp32)) :=
  propLogic35 _ _ fact233 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1083 : FirstCountableTopology (sp32) :=
  propLogic36 _ _ fact234 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1084 : SecondCountableTopology (sp32) :=
  propLogic36 _ _ fact235 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1085 : BaireSpace (sp32) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1086 : T0Space (sp32) :=
  propLogic36 _ _ fact237 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1087 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic18 _ _ fact238 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1088 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic18 _ _ fact243 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1089 : ¬(T1Space (sp9)) :=
  propLogic4 _ _ fact1088 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp9)))
private theorem fact1090 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic18 _ _ fact254 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1091 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1092 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1093 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2418 : Nonempty (sp43) := condition239
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp43)))
private theorem fact1094 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic17 _ _ fact1093 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1095 : ¬(T2Space (sp9)) :=
  propLogic24 _ _ _ fact1092 fact1094 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic18 _ _ fact244 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1097 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic18 _ _ fact245 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic17 _ _ fact246 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1099 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic98 _ _ _ fact247 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic18 _ _ fact248 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic18 _ _ fact249 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1102 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic18 _ _ fact250 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1103 : CompactSpace (sp9) :=
  propLogic20 _ _ fact251 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1104 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic18 _ _ fact252 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1105 : ¬(PrespectralSpace (sp9)) :=
  propLogic18 _ _ fact253 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1106 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic18 _ _ fact255 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1107 : PreconnectedSpace (sp9) :=
  propLogic0 _ _ fact1092 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1108 : ¬(IndiscreteTopology (sp9)) :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp9)))
private theorem fact1109 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic30 _ _ _ fact1107 fact1108 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp9)))
private theorem fact1110 : ¬(Finite (sp9)) :=
  propLogic18 _ _ fact257 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1111 : ¬(Countable (sp9)) :=
  propLogic18 _ _ fact258 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1112 : FirstCountableTopology (sp9) :=
  propLogic20 _ _ fact259 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1113 : SecondCountableTopology (sp9) :=
  propLogic20 _ _ fact260 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1114 : BaireSpace (sp9) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1115 : T0Space (sp9) :=
  propLogic20 _ _ fact262 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1116 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic35 _ _ Shared01.fact906 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1117 : ¬(T1Space (sp24)) :=
  have _h2465 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2468 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1119 : ¬(T2Space (sp24)) :=
  have _h2471 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1120 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic35 _ _ Shared01.fact900 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1121 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic35 _ _ Shared01.fact911 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1122 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic35 _ _ Shared01.fact904 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic88 _ _ fact162 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1124 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic89 _ _ _ fact164 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1125 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic35 _ _ fact166 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1126 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic35 _ _ fact168 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1127 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic36 _ _ Shared01.fact899 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1128 : ¬(CompactSpace (sp24)) :=
  propLogic35 _ _ fact171 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1129 : LocallyCompactSpace (sp24) :=
  propLogic36 _ _ Shared01.fact903 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1130 : ¬(PrespectralSpace (sp24)) :=
  propLogic35 _ _ fact174 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1131 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic35 _ _ Shared01.fact895 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic35 _ _ fact177 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2500 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1134 : ¬(Finite (sp24)) :=
  propLogic35 _ _ fact181 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1135 : ¬(Countable (sp24)) :=
  propLogic35 _ _ fact183 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1136 : FirstCountableTopology (sp24) :=
  propLogic36 _ _ Shared01.fact901 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1137 : SecondCountableTopology (sp24) :=
  propLogic36 _ _ fact186 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1138 : BaireSpace (sp24) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1139 : T0Space (sp24) :=
  propLogic36 _ _ Shared01.fact907 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1140 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic18 _ _ fact287 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1141 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ fact292 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1142 : ¬(T1Space (sp12)) :=
  propLogic4 _ _ fact1141 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1143 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ fact303 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic4 _ _ fact1143 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact1145 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp27)))
private theorem fact1146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp27)) :=
  have _h2529 : Nonempty (sp46) := condition288
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1147 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic17 _ _ fact1146 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp27)))
private theorem fact1148 : ¬(T2Space (sp12)) :=
  propLogic24 _ _ _ fact1145 fact1147 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1149 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ fact293 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1150 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ fact294 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic17 _ _ fact295 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1152 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic98 _ _ _ fact296 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ fact297 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic18 _ _ fact298 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1155 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic20 _ _ fact299 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1156 : CompactSpace (sp12) :=
  propLogic20 _ _ fact300 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1157 : LocallyCompactSpace (sp12) :=
  propLogic20 _ _ fact301 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1158 : ¬(PrespectralSpace (sp12)) :=
  propLogic18 _ _ fact302 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1159 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ fact304 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1160 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic24 _ _ _ fact1157 fact1158 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp12)))
private theorem fact1161 : ¬(Finite (sp12)) :=
  propLogic18 _ _ fact306 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1162 : ¬(Countable (sp12)) :=
  propLogic18 _ _ fact307 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1163 : FirstCountableTopology (sp12) :=
  propLogic20 _ _ fact308 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1164 : SecondCountableTopology (sp12) :=
  propLogic20 _ _ fact309 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1165 : BaireSpace (sp12) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1166 : T0Space (sp12) :=
  propLogic20 _ _ fact311 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1167 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic35 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1168 : ¬(T1Space (sp48)) :=
  have _h2572 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2575 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1170 : ¬(T2Space (sp48)) :=
  have _h2578 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1171 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic35 _ _ fact341 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic35 _ _ fact342 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1173 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic35 _ _ fact343 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic88 _ _ fact344 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic89 _ _ _ fact345 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic35 _ _ fact346 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic35 _ _ fact347 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1178 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic35 _ _ fact348 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1179 : ¬(CompactSpace (sp48)) :=
  propLogic35 _ _ fact349 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1180 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic35 _ _ fact350 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1181 : ¬(PrespectralSpace (sp48)) :=
  propLogic35 _ _ fact351 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1182 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic36 _ _ fact352 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic35 _ _ fact353 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2607 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1185 : ¬(Finite (sp48)) :=
  propLogic35 _ _ fact355 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1186 : ¬(Countable (sp48)) :=
  propLogic35 _ _ fact356 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1187 : FirstCountableTopology (sp48) :=
  propLogic36 _ _ fact357 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1188 : SecondCountableTopology (sp48) :=
  propLogic36 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1189 : BaireSpace (sp48) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1190 : T0Space (sp48) :=
  propLogic36 _ _ fact360 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1191 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic18 _ _ fact386 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1192 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic18 _ _ fact391 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1193 : ¬(T1Space (sp31)) :=
  propLogic4 _ _ fact1192 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp31)))
private theorem fact1194 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic18 _ _ fact392 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1195 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic1 _ _ fact1194 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp31)))
private theorem fact1196 : TopologyByExample.PathPreconnectedSpace (sp31) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1197 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h2636 : Nonempty (sp63) := condition387
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1198 : ¬(TopologyByExample.ArcConnectedSpace (sp31)) :=
  propLogic17 _ _ fact1197 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1199 : ¬(T2Space (sp31)) :=
  propLogic24 _ _ _ fact1196 fact1198 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp31)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic18 _ _ fact393 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic17 _ _ fact394 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic98 _ _ _ fact395 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic18 _ _ fact396 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic18 _ _ fact397 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1205 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic18 _ _ fact398 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1206 : CompactSpace (sp31) :=
  propLogic20 _ _ fact399 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1207 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic18 _ _ fact400 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1208 : ¬(PrespectralSpace (sp31)) :=
  propLogic18 _ _ fact401 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1209 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic20 _ _ fact402 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic18 _ _ fact403 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1211 : PreconnectedSpace (sp31) :=
  propLogic0 _ _ fact1196 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp31)))
private theorem fact1212 : ¬(IndiscreteTopology (sp31)) :=
  propLogic1 _ _ fact1210 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp31)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic30 _ _ _ fact1211 fact1212 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp31)))
private theorem fact1214 : ¬(Finite (sp31)) :=
  propLogic18 _ _ fact405 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1215 : ¬(Countable (sp31)) :=
  propLogic18 _ _ fact406 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1216 : FirstCountableTopology (sp31) :=
  propLogic20 _ _ fact407 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1217 : SecondCountableTopology (sp31) :=
  propLogic20 _ _ fact408 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1218 : BaireSpace (sp31) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1219 : T0Space (sp31) :=
  propLogic20 _ _ fact410 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1220 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic35 _ _ fact493 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1221 : ¬(T1Space (sp13)) :=
  have _h2683 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2686 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1223 : ¬(T2Space (sp13)) :=
  have _h2689 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1224 : TopologyByExample.DSpace (sp13) :=
  propLogic36 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1225 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic35 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1226 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic35 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic88 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic89 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic35 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic35 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1231 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic35 _ _ fact507 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1232 : ¬(CompactSpace (sp13)) :=
  propLogic35 _ _ fact509 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1233 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic35 _ _ fact511 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1234 : ¬(PrespectralSpace (sp13)) :=
  propLogic35 _ _ fact513 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1235 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic35 _ _ fact515 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic35 _ _ fact517 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2718 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1238 : ¬(Finite (sp13)) :=
  propLogic35 _ _ fact519 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1239 : Countable (sp13) :=
  propLogic36 _ _ fact521 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1240 : FirstCountableTopology (sp13) :=
  propLogic36 _ _ fact523 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1241 : SecondCountableTopology (sp13) :=
  propLogic36 _ _ fact525 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1242 : BaireSpace (sp13) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1243 : T0Space (sp13) :=
  propLogic36 _ _ fact528 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1244 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ fact654 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1245 : ¬(T1Space (sp4)) :=
  propLogic4 _ _ fact1244 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1246 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact671 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1247 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1248 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1249 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2745 : Nonempty (sp34) := condition656
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp34)))
private theorem fact1250 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic17 _ _ fact1249 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1251 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact1248 fact1250 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1252 : TopologyByExample.DSpace (sp4) :=
  propLogic20 _ _ fact660 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1253 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ fact661 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1254 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact662 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1255 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic17 _ _ fact663 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1256 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact664 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1257 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact665 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1258 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact666 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1259 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic18 _ _ fact667 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1260 : CompactSpace (sp4) :=
  propLogic20 _ _ fact668 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1261 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic18 _ _ fact669 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1262 : ¬(PrespectralSpace (sp4)) :=
  propLogic18 _ _ fact670 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact672 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1264 : PreconnectedSpace (sp4) :=
  propLogic0 _ _ fact1248 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1265 : ¬(IndiscreteTopology (sp4)) :=
  propLogic1 _ _ fact1263 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1266 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic30 _ _ _ fact1264 fact1265 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1267 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact674 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1268 : Countable (sp4) :=
  propLogic20 _ _ fact675 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1269 : FirstCountableTopology (sp4) :=
  propLogic20 _ _ fact676 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1270 : SecondCountableTopology (sp4) :=
  propLogic20 _ _ fact677 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1271 : BaireSpace (sp4) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1272 : T0Space (sp4) :=
  propLogic20 _ _ fact679 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1273 : TopologyByExample.TDSpace (sp17) :=
  propLogic36 _ _ fact680 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1274 : Nonempty (CofiniteTopology ℕ) := by
  have h2796 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2796
  have h2795 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2796
    exact (inferInstance))
  exact h2795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1275 : Nonempty (sp38) := by
  have h2797 : Nonempty (CofiniteTopology ℕ) := condition1274
  let : Nonempty (CofiniteTopology ℕ) := h2797
  have h2794 : Nonempty (sp38) := inferInstance
  exact h2794
private theorem fact1276 : ¬(T1Space (sp17)) :=
  have _h2798 : Nonempty (sp38) := condition1275
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1277 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2801 : Nonempty (sp38) := condition1275
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1278 : ¬(T2Space (sp17)) :=
  have _h2804 : Nonempty (sp38) := condition1275
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1279 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact686 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1280 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic35 _ _ fact687 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1281 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic35 _ _ fact688 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic88 _ _ fact689 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic89 _ _ _ fact690 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic35 _ _ fact691 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic35 _ _ fact692 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic35 _ _ fact693 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1287 : CompactSpace (sp17) :=
  propLogic36 _ _ fact694 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1288 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic35 _ _ fact695 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1289 : ¬(PrespectralSpace (sp17)) :=
  propLogic35 _ _ fact696 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1290 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic35 _ _ fact697 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic35 _ _ fact698 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2833 : Nonempty (sp38) := condition1275
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1293 : ¬(Finite (sp17)) :=
  propLogic35 _ _ fact700 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1294 : Countable (sp17) :=
  propLogic36 _ _ fact701 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1295 : FirstCountableTopology (sp17) :=
  propLogic36 _ _ fact702 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1296 : SecondCountableTopology (sp17) :=
  propLogic36 _ _ fact703 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1297 : BaireSpace (sp17) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1298 : T0Space (sp17) :=
  propLogic36 _ _ fact705 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1299 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic35 _ _ fact786 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1300 : Nonempty (sp55) := by
  have h2851 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h2851
  have h2850 : Nonempty (sp55) := inferInstance
  exact h2850
private theorem fact1301 : ¬(T1Space (sp36)) :=
  have _h2852 : Nonempty (sp55) := condition1300
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2855 : Nonempty (sp55) := condition1300
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1303 : ¬(T2Space (sp36)) :=
  have _h2858 : Nonempty (sp55) := condition1300
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1304 : TopologyByExample.DSpace (sp36) :=
  propLogic36 _ _ fact790 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1305 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic35 _ _ fact791 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1306 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic35 _ _ fact792 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1307 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic88 _ _ fact793 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1308 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic89 _ _ _ fact794 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1309 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic35 _ _ fact795 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1310 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic35 _ _ fact796 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1311 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic35 _ _ fact797 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1312 : ¬(CompactSpace (sp36)) :=
  propLogic35 _ _ fact798 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1313 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic35 _ _ fact799 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1314 : ¬(PrespectralSpace (sp36)) :=
  propLogic35 _ _ fact800 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1315 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic36 _ _ fact801 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1316 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic35 _ _ fact802 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2887 : Nonempty (sp55) := condition1300
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1318 : ¬(Finite (sp36)) :=
  propLogic35 _ _ fact804 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1319 : Countable (sp36) :=
  propLogic36 _ _ fact805 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1320 : FirstCountableTopology (sp36) :=
  propLogic36 _ _ fact806 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1321 : SecondCountableTopology (sp36) :=
  propLogic36 _ _ fact807 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1322 : BaireSpace (sp36) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1323 : T0Space (sp36) :=
  propLogic36 _ _ fact809 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1324 : TopologyByExample.TDSpace (sp57) :=
  propLogic36 _ _ fact834 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1325 : Nonempty (sp69) := by
  have h2905 : Nonempty ℚ := condition134
  let : Nonempty ℚ := h2905
  have h2904 : Nonempty (sp69) := inferInstance
  exact h2904
private theorem fact1326 : ¬(T1Space (sp57)) :=
  have _h2906 : Nonempty (sp69) := condition1325
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2909 : Nonempty (sp69) := condition1325
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1328 : ¬(T2Space (sp57)) :=
  have _h2912 : Nonempty (sp69) := condition1325
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1329 : TopologyByExample.DSpace (sp57) :=
  propLogic36 _ _ fact838 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic35 _ _ fact839 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1331 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic35 _ _ fact840 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1332 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic88 _ _ fact841 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic89 _ _ _ fact842 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic35 _ _ fact843 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic35 _ _ fact844 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1336 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic35 _ _ fact845 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1337 : ¬(CompactSpace (sp57)) :=
  propLogic35 _ _ fact846 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1338 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic35 _ _ fact847 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1339 : ¬(PrespectralSpace (sp57)) :=
  propLogic35 _ _ fact848 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1340 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic36 _ _ fact849 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic35 _ _ fact850 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2941 : Nonempty (sp69) := condition1325
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1343 : ¬(Finite (sp57)) :=
  propLogic35 _ _ fact852 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1344 : Countable (sp57) :=
  propLogic36 _ _ fact853 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1345 : FirstCountableTopology (sp57) :=
  propLogic36 _ _ fact854 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1346 : SecondCountableTopology (sp57) :=
  propLogic36 _ _ fact855 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1347 : BaireSpace (sp57) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1348 : T0Space (sp57) :=
  propLogic36 _ _ fact857 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1349 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic35 _ _ fact933 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1350 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2961 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2961
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1351 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2960 : Nonempty (CofiniteTopology ℕ) := condition1274
  let : Nonempty (CofiniteTopology ℕ) := h2960
  have h2962 : Nonempty TopologyByExample.NatTopScottSpace := condition1350
  let : Nonempty TopologyByExample.NatTopScottSpace := h2962
  have h2959 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2959
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1352 : Nonempty (sp37) := by
  have h2963 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1351
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2963
  have h2958 : Nonempty (sp37) := inferInstance
  exact h2958
private theorem fact1353 : ¬(T1Space (sp16)) :=
  have _h2964 : Nonempty (sp37) := condition1352
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1354 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2967 : Nonempty (sp37) := condition1352
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1355 : ¬(T2Space (sp16)) :=
  have _h2970 : Nonempty (sp37) := condition1352
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1356 : TopologyByExample.DSpace (sp16) :=
  propLogic36 _ _ fact938 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1357 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic35 _ _ fact939 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1358 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic35 _ _ fact940 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1359 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic88 _ _ fact941 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1360 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic89 _ _ _ fact942 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1361 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic35 _ _ fact943 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1362 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic35 _ _ fact944 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1363 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic35 _ _ fact945 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1364 : CompactSpace (sp16) :=
  propLogic36 _ _ fact946 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1365 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic35 _ _ fact947 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1366 : ¬(PrespectralSpace (sp16)) :=
  propLogic35 _ _ fact948 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1367 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic36 _ _ fact949 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1368 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic35 _ _ fact950 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1369 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2999 : Nonempty (sp37) := condition1352
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1370 : ¬(Finite (sp16)) :=
  propLogic35 _ _ fact952 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1371 : Countable (sp16) :=
  propLogic36 _ _ fact953 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1372 : FirstCountableTopology (sp16) :=
  propLogic36 _ _ fact954 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1373 : SecondCountableTopology (sp16) :=
  propLogic36 _ _ fact955 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1374 : BaireSpace (sp16) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1375 : T0Space (sp16) :=
  propLogic36 _ _ fact957 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1376 : TopologyByExample.TDSpace (sp39) :=
  propLogic36 _ _ fact958 («conditional_rule.closed-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1377 : Nonempty (sp60) := by
  have h3017 : Nonempty (CofiniteTopology ℕ) := condition1274
  let : Nonempty (CofiniteTopology ℕ) := h3017
  have h3016 : Nonempty (sp60) := inferInstance
  exact h3016
private theorem fact1378 : ¬(T1Space (sp39)) :=
  have _h3018 : Nonempty (sp60) := condition1377
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1379 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3021 : Nonempty (sp60) := condition1377
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1380 : ¬(T2Space (sp39)) :=
  have _h3024 : Nonempty (sp60) := condition1377
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1381 : TopologyByExample.DSpace (sp39) :=
  propLogic36 _ _ fact963 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1382 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic35 _ _ fact964 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1383 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic35 _ _ fact965 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1384 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic88 _ _ fact966 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1385 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic89 _ _ _ fact967 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic35 _ _ fact968 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1387 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic35 _ _ fact969 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1388 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic35 _ _ fact970 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1389 : CompactSpace (sp39) :=
  propLogic36 _ _ fact971 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1390 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic35 _ _ fact972 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1391 : ¬(PrespectralSpace (sp39)) :=
  propLogic35 _ _ fact973 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1392 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic36 _ _ fact974 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic35 _ _ fact975 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3053 : Nonempty (sp60) := condition1377
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1395 : ¬(Finite (sp39)) :=
  propLogic35 _ _ fact977 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1396 : Countable (sp39) :=
  propLogic36 _ _ fact978 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1397 : FirstCountableTopology (sp39) :=
  propLogic36 _ _ fact979 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1398 : SecondCountableTopology (sp39) :=
  propLogic36 _ _ fact980 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1399 : BaireSpace (sp39) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1400 : T0Space (sp39) :=
  propLogic36 _ _ fact982 («conditional_rule.closed-extension-t0» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1401 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h3069 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h3069
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1402 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3072 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3073 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3072
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3073
  have h3071 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3072
    let h_nonempty := h3073
    exact (inferInstance))
  exact h3071
private theorem fact1403 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3070 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3074 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1404 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3077 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3077
  have h3078 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3078
  have h3076 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3076
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1405 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3080
private theorem fact1406 : ¬(TopologyByExample.TDSpace (sp15)) :=
  have _h3079 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3081 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1403 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1407 : ¬(T1Space (sp15)) :=
  have _h3084 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3085 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared02.fact817 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3088 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3089 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic46 _ _ _ Shared01.fact138 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1409 : ¬(T2Space (sp15)) :=
  have _h3092 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3093 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared01.fact145 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1410 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3097 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3098 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic40 _ _ _ Shared03.fact143 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1411 : ¬(TopologyByExample.DSpace (sp15)) :=
  have _h3100 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3101 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1410 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1412 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3105 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3106 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic61 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1413 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  have _h3108 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic48 _ _ _ _ _ fact1412 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1414 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3113 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3114 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic41 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1415 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  have _h3116 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3117 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1414 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1416 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3121 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3122 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic41 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp15)) :=
  have _h3124 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3125 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1416 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1418 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3129 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3130 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic61 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1419 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  have _h3132 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic48 _ _ _ _ _ fact1418 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3137 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3138 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic41 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp15)) :=
  have _h3140 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3141 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1420 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1422 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3145 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3146 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic41 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1423 : ¬(TopologyByExample.CSpace (sp15)) :=
  have _h3148 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3149 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1422 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1424 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ Shared03.fact10 Shared03.fact139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1425 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic8 _ _ _ fact1424 Shared03.fact669 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ Shared03.fact7 Shared03.fact134 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1427 : CompactSpace (sp15) :=
  propLogic8 _ _ _ fact1426 Shared03.fact661 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ Shared03.fact9 Shared03.fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1429 : LocallyCompactSpace (sp15) :=
  propLogic8 _ _ _ fact1428 Shared03.fact648 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1430 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3165 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3166 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic40 _ _ _ Shared03.fact126 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1431 : ¬(PrespectralSpace (sp15)) :=
  have _h3168 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3169 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1430 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1432 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  have _h3172 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3173 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic45 _ _ _ _ _ Shared03.fact658 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  have _h3176 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3177 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared03.fact687 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3180 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3181 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared01.fact148 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : ¬(Finite (sp15)) :=
  have _h3184 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3185 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared01.fact136 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1436 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ Shared03.fact11 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1437 : Countable (sp15) :=
  propLogic8 _ _ _ fact1436 Shared03.fact778 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1438 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3193 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic17 _ _ Shared03.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1439 : ¬(FirstCountableTopology (sp15)) :=
  have _h3195 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic17 _ _ fact1438 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1440 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3199 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic17 _ _ Shared03.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1441 : ¬(SecondCountableTopology (sp15)) :=
  have _h3201 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic17 _ _ fact1440 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1442 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3205 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1401
  have _h3206 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic87 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1443 : ¬(BaireSpace (sp15)) :=
  have _h3208 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1404
  have _h3209 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic42 _ _ _ _ _ _ _ fact1442 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1444 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ Shared03.fact22 Shared03.fact145 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1445 : T0Space (sp15) :=
  propLogic8 _ _ _ fact1444 Shared03.fact695 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3217 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3218 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic43 _ _ _ Shared03.fact161 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1447 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3221 : Nonempty (CofiniteTopology ℕ) := condition1274
  let : Nonempty (CofiniteTopology ℕ) := h3221
  have h3222 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3222
  have h3220 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3220
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp30)) :=
  have _h3223 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1446 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1449 : ¬(T1Space (sp30)) :=
  have _h3227 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared02.fact817 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3231 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic46 _ _ _ Shared01.fact138 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : ¬(T2Space (sp30)) :=
  have _h3235 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared01.fact145 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3240 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3241 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic43 _ _ _ Shared03.fact143 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1453 : ¬(TopologyByExample.DSpace (sp30)) :=
  have _h3243 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1452 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3248 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3249 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic48 _ _ _ _ _ Shared03.fact550 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  have _h3251 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic48 _ _ _ _ _ fact1454 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3256 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3257 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic39 _ _ _ Shared03.fact551 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1457 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  have _h3259 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3260 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1456 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3264 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3265 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic39 _ _ _ Shared03.fact714 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1459 : ¬(AlexandrovDiscrete (sp30)) :=
  have _h3267 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3268 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1458 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3272 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3273 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic48 _ _ _ _ _ Shared03.fact753 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  have _h3275 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic48 _ _ _ _ _ fact1460 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3280 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3281 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic39 _ _ _ Shared03.fact718 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp30)) :=
  have _h3283 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3284 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1462 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3288 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3289 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic39 _ _ _ Shared03.fact717 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1465 : ¬(TopologyByExample.CSpace (sp30)) :=
  have _h3291 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3292 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1464 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact733 Shared03.fact139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1467 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic8 _ _ _ fact1466 Shared03.fact669 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1468 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact726 Shared03.fact134 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1469 : CompactSpace (sp30) :=
  propLogic8 _ _ _ fact1468 Shared03.fact661 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1470 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact732 Shared03.fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1471 : LocallyCompactSpace (sp30) :=
  propLogic8 _ _ _ fact1470 Shared03.fact648 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1472 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3308 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3309 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic43 _ _ _ Shared03.fact126 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1473 : ¬(PrespectralSpace (sp30)) :=
  have _h3311 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3312 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic39 _ _ _ fact1472 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1474 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  have _h3315 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic45 _ _ _ _ _ Shared03.fact658 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  have _h3319 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3320 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared03.fact687 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1476 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3323 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared01.fact148 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1477 : ¬(Finite (sp30)) :=
  have _h3327 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3328 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic43 _ _ _ Shared01.fact136 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1478 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact520 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1479 : Countable (sp30) :=
  propLogic8 _ _ _ fact1478 Shared03.fact778 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1480 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact539 Shared03.fact150 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1481 : FirstCountableTopology (sp30) :=
  propLogic8 _ _ _ fact1480 Shared03.fact680 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1482 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact538 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1483 : SecondCountableTopology (sp30) :=
  propLogic8 _ _ _ fact1482 Shared03.fact787 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1484 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3344 : Nonempty (CofiniteTopology ℕ) := condition1274
  have _h3345 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1402
  propLogic42 _ _ _ _ _ _ _ Shared03.fact524 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1485 : ¬(BaireSpace (sp30)) :=
  have _h3347 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1447
  have _h3348 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1405
  propLogic42 _ _ _ _ _ _ _ fact1484 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1486 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ Shared03.fact557 Shared03.fact145 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1487 : T0Space (sp30) :=
  propLogic8 _ _ _ fact1486 Shared03.fact695 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1488 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact162 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1489 : ¬(T1Space (sp28)) :=
  propLogic39 _ _ _ Shared03.fact164 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1490 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1491 : ¬(T2Space (sp28)) :=
  propLogic39 _ _ _ Shared03.fact165 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1492 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact144 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1493 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1494 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact160 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1495 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic39 _ _ _ Shared03.fact129 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1496 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact945 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1497 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact130 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1498 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact923 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1499 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact140 Shared03.fact935 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1500 : CompactSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact135 Shared02.fact1189 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1501 : LocallyCompactSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact154 Shared03.fact934 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1502 : ¬(PrespectralSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1503 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact930 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1504 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1505 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1506 : ¬(Finite (sp28)) :=
  propLogic39 _ _ _ Shared03.fact148 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1507 : Countable (sp28) :=
  propLogic37 _ _ _ Shared03.fact142 Shared03.fact938 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1508 : FirstCountableTopology (sp28) :=
  propLogic37 _ _ _ Shared03.fact151 Shared03.fact942 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1509 : SecondCountableTopology (sp28) :=
  propLogic37 _ _ _ Shared03.fact157 Shared03.fact937 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1510 : BaireSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact131 Shared03.fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1511 : T0Space (sp28) :=
  propLogic37 _ _ _ Shared03.fact163 Shared03.fact951 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1512 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1513 : ¬(T1Space (sp42)) :=
  propLogic40 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1515 : ¬(T2Space (sp42)) :=
  propLogic41 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1516 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact143 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1517 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1518 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1519 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic41 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1520 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1521 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1522 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1523 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic38 _ _ _ Shared03.fact10 Shared03.fact139 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1524 : CompactSpace (sp42) :=
  propLogic38 _ _ _ Shared03.fact7 Shared03.fact134 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1525 : LocallyCompactSpace (sp42) :=
  propLogic38 _ _ _ Shared03.fact9 Shared03.fact138 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1526 : ¬(PrespectralSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact126 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1527 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic38 _ _ _ Shared03.fact6 Shared03.fact132 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1528 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1529 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1530 : ¬(Finite (sp42)) :=
  propLogic41 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1531 : Countable (sp42) :=
  propLogic38 _ _ _ Shared03.fact11 Shared03.fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1532 : ¬(FirstCountableTopology (sp42)) :=
  propLogic41 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1533 : ¬(SecondCountableTopology (sp42)) :=
  propLogic41 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1534 : ¬(BaireSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1535 : T0Space (sp42) :=
  propLogic38 _ _ _ Shared03.fact22 Shared03.fact145 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1536 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic43 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1537 : ¬(T1Space (sp59)) :=
  propLogic43 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1538 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1539 : ¬(T2Space (sp59)) :=
  propLogic39 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1540 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic43 _ _ _ Shared03.fact143 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1541 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1542 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact551 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1543 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic39 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1544 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1545 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact718 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1546 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact717 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1547 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic37 _ _ _ Shared03.fact733 Shared03.fact139 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1548 : CompactSpace (sp59) :=
  propLogic37 _ _ _ Shared03.fact726 Shared03.fact134 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1549 : LocallyCompactSpace (sp59) :=
  propLogic37 _ _ _ Shared03.fact732 Shared03.fact138 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1550 : ¬(PrespectralSpace (sp59)) :=
  propLogic43 _ _ _ Shared03.fact126 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1551 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic37 _ _ _ Shared02.fact319 Shared03.fact132 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1552 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic43 _ _ _ Shared03.fact155 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1553 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1554 : ¬(Finite (sp59)) :=
  propLogic39 _ _ _ Shared03.fact746 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1555 : Countable (sp59) :=
  propLogic37 _ _ _ Shared03.fact520 Shared03.fact141 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1556 : FirstCountableTopology (sp59) :=
  propLogic37 _ _ _ Shared03.fact539 Shared03.fact150 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1557 : SecondCountableTopology (sp59) :=
  propLogic37 _ _ _ Shared03.fact538 Shared03.fact149 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1558 : ¬(BaireSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1559 : T0Space (sp59) :=
  propLogic37 _ _ _ Shared03.fact557 Shared03.fact145 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1560 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1561 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic39 _ _ _ fact1560 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1562 : ¬(T1Space (sp20)) :=
  propLogic43 _ _ _ Shared03.fact615 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1563 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic43 _ _ _ Shared02.fact1063 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1564 : ¬(T2Space (sp20)) :=
  propLogic43 _ _ _ Shared02.fact1073 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1565 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact220 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1566 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact987 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1567 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1568 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic40 _ _ _ Shared03.fact128 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1569 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic39 _ _ _ fact1568 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1570 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared03.fact1097 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1571 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic39 _ _ _ fact1570 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1572 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic40 _ _ _ Shared03.fact127 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic39 _ _ _ fact1572 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1574 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1074 Shared03.fact137 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1575 : TopologyByExample.CSpace (sp20) :=
  propLogic37 _ _ _ fact1574 Shared03.fact1073 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1576 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1087 Shared03.fact139 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1577 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic37 _ _ _ fact1576 Shared03.fact208 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1578 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1080 Shared03.fact134 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1579 : CompactSpace (sp20) :=
  propLogic37 _ _ _ fact1578 Shared03.fact287 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1580 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1086 Shared03.fact138 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1581 : LocallyCompactSpace (sp20) :=
  propLogic37 _ _ _ fact1580 Shared03.fact207 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1582 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic40 _ _ _ Shared03.fact126 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1583 : ¬(PrespectralSpace (sp20)) :=
  propLogic39 _ _ _ fact1582 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1584 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared02.fact103 Shared03.fact132 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1585 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic37 _ _ _ fact1584 Shared01.fact1123 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1586 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared02.fact153 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic39 _ _ _ fact1586 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1588 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic43 _ _ _ Shared02.fact1077 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1589 : ¬(Finite (sp20)) :=
  propLogic43 _ _ _ Shared02.fact1062 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1590 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared02.fact131 Shared03.fact141 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1591 : Countable (sp20) :=
  propLogic37 _ _ _ fact1590 Shared03.fact215 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1592 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1092 Shared03.fact150 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1593 : FirstCountableTopology (sp20) :=
  propLogic37 _ _ _ fact1592 Shared03.fact978 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1594 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1091 Shared03.fact149 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1595 : SecondCountableTopology (sp20) :=
  propLogic37 _ _ _ fact1594 Shared03.fact985 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1596 : ¬(BaireSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact970 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1597 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ Shared03.fact1103 Shared03.fact145 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1598 : T0Space (sp20) :=
  propLogic37 _ _ _ fact1597 Shared03.fact259 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1599 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact162 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1600 : ¬(T1Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact164 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(T2Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact165 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact144 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact160 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic41 _ _ _ Shared03.fact129 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic40 _ _ _ Shared03.fact1097 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact130 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic36 _ _ Shared03.fact137 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1610 : TopologyByExample.CSpace (sp22) :=
  propLogic38 _ _ _ fact1609 Shared03.fact1074 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic38 _ _ _ Shared03.fact140 Shared03.fact1087 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1612 : CompactSpace (sp22) :=
  propLogic38 _ _ _ Shared03.fact135 Shared03.fact1080 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1613 : LocallyCompactSpace (sp22) :=
  propLogic38 _ _ _ Shared03.fact154 Shared03.fact1086 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(PrespectralSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1615 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic38 _ _ _ Shared03.fact133 Shared02.fact103 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1616 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1618 : ¬(Finite (sp22)) :=
  propLogic41 _ _ _ Shared03.fact148 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1619 : Countable (sp22) :=
  propLogic38 _ _ _ Shared03.fact142 Shared02.fact131 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1620 : FirstCountableTopology (sp22) :=
  propLogic38 _ _ _ Shared03.fact151 Shared03.fact1092 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1621 : SecondCountableTopology (sp22) :=
  propLogic38 _ _ _ Shared03.fact157 Shared03.fact1091 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1622 : BaireSpace (sp22) :=
  propLogic38 _ _ _ Shared03.fact131 Shared02.fact289 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1623 : T0Space (sp22) :=
  propLogic38 _ _ _ Shared03.fact163 Shared03.fact1103 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1624 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact271 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1625 : ¬(T1Space (sp0)) :=
  propLogic41 _ _ _ Shared02.fact281 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1626 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1627 : ¬(T2Space (sp0)) :=
  propLogic41 _ _ _ Shared02.fact282 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1628 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact235 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1629 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact286 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1630 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1631 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic41 _ _ _ Shared02.fact184 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1632 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1633 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact189 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1634 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact194 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1635 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic38 _ _ _ Shared02.fact222 fact1499 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1636 : ¬(CompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact208 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1637 : LocallyCompactSpace (sp0) :=
  propLogic38 _ _ _ Shared02.fact249 fact1501 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1638 : ¬(PrespectralSpace (sp0)) :=
  propLogic40 _ _ _ fact1502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1639 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact201 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1640 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact254 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1641 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact287 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1642 : ¬(Finite (sp0)) :=
  propLogic41 _ _ _ Shared02.fact238 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1643 : Countable (sp0) :=
  propLogic38 _ _ _ Shared02.fact230 fact1507 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1644 : ¬(FirstCountableTopology (sp0)) :=
  propLogic41 _ _ _ Shared02.fact242 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1645 : ¬(SecondCountableTopology (sp0)) :=
  propLogic41 _ _ _ Shared02.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1646 : BaireSpace (sp0) :=
  propLogic38 _ _ _ Shared02.fact190 fact1510 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1647 : T0Space (sp0) :=
  propLogic38 _ _ _ Shared02.fact280 fact1511 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp28)))
private theorem fact1648 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic39 _ _ _ fact1488 («conditional_rule.sum-t-d» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1649 : ¬(T1Space (sp11)) :=
  propLogic43 _ _ _ Shared03.fact390 («conditional_rule.sum-t1» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact380 («conditional_rule.sum-kc-space» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1651 : ¬(T2Space (sp11)) :=
  propLogic43 _ _ _ Shared03.fact391 («conditional_rule.sum-t2» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1652 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic39 _ _ _ fact1492 («conditional_rule.sum-d-space» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1653 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic39 _ _ _ fact1493 («conditional_rule.sum-well-filtered» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1654 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic39 _ _ _ fact1494 («conditional_rule.sum-sober» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1655 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic39 _ _ _ fact1495 («conditional_rule.sum-alexandrov» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1656 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic39 _ _ _ fact1496 («conditional_rule.sum-scott» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1657 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic39 _ _ _ fact1497 («conditional_rule.sum-b-space» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1658 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic39 _ _ _ fact1498 («conditional_rule.sum-c-space» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1659 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic37 _ _ _ fact1499 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1660 : ¬(CompactSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1661 : LocallyCompactSpace (sp11) :=
  propLogic37 _ _ _ fact1501 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1662 : ¬(PrespectralSpace (sp11)) :=
  propLogic39 _ _ _ fact1502 («conditional_rule.sum-compact-open-basis» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1663 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic39 _ _ _ fact1503 («conditional_rule.sum-coherent» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1664 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact239 («conditional_rule.sum-noetherian» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1665 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact379 («conditional_rule.sum-zero-dimensional» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1666 : ¬(Finite (sp11)) :=
  propLogic43 _ _ _ Shared03.fact375 («conditional_rule.sum-finite» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1667 : Countable (sp11) :=
  propLogic37 _ _ _ fact1507 Shared03.fact214 («conditional_rule.sum-countable» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1668 : FirstCountableTopology (sp11) :=
  propLogic37 _ _ _ fact1508 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1669 : SecondCountableTopology (sp11) :=
  propLogic37 _ _ _ fact1509 Shared03.fact385 («conditional_rule.sum-second-countable» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1670 : BaireSpace (sp11) :=
  propLogic37 _ _ _ fact1510 Shared03.fact369 («conditional_rule.sum-baire» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1671 : T0Space (sp11) :=
  propLogic37 _ _ _ fact1511 Shared03.fact258 («conditional_rule.sum-t0» (X := (sp28)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1672 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact326 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1673 : ¬(T1Space (sp1)) :=
  propLogic41 _ _ _ Shared03.fact332 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1674 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact310 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1675 : ¬(T2Space (sp1)) :=
  propLogic41 _ _ _ Shared03.fact333 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1676 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact302 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1677 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact335 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1678 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact323 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1679 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic41 _ _ _ Shared03.fact273 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1680 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact319 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1681 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact275 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1682 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact278 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1683 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact296 fact1499 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1684 : CompactSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact290 fact1500 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1685 : LocallyCompactSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact313 fact1501 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1686 : ¬(PrespectralSpace (sp1)) :=
  propLogic40 _ _ _ fact1502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1687 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact283 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1688 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact317 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1689 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1690 : ¬(Finite (sp1)) :=
  propLogic41 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1691 : Countable (sp1) :=
  propLogic38 _ _ _ Shared03.fact300 fact1507 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1692 : ¬(FirstCountableTopology (sp1)) :=
  propLogic41 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1693 : ¬(SecondCountableTopology (sp1)) :=
  propLogic41 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1694 : BaireSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact276 fact1510 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1695 : T0Space (sp1) :=
  propLogic38 _ _ _ Shared03.fact331 fact1511 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp28)))
private theorem fact1696 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic39 _ _ _ fact1561 («conditional_rule.sum-t-d» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1697 : ¬(T1Space (sp2)) :=
  propLogic43 _ _ _ Shared03.fact792 («conditional_rule.sum-t1» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1698 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact783 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1699 : ¬(T2Space (sp2)) :=
  propLogic43 _ _ _ Shared03.fact793 («conditional_rule.sum-t2» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1700 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic39 _ _ _ fact1565 («conditional_rule.sum-d-space» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1701 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic39 _ _ _ fact1566 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1702 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic39 _ _ _ fact1567 («conditional_rule.sum-sober» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1703 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic39 _ _ _ fact1569 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1704 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic39 _ _ _ fact1571 («conditional_rule.sum-scott» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1705 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic39 _ _ _ fact1573 («conditional_rule.sum-b-space» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1706 : TopologyByExample.CSpace (sp2) :=
  propLogic37 _ _ _ fact1575 Shared03.fact773 («conditional_rule.sum-c-space» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1707 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic37 _ _ _ fact1577 Shared03.fact777 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1708 : ¬(CompactSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact775 («conditional_rule.sum-compact» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1709 : LocallyCompactSpace (sp2) :=
  propLogic37 _ _ _ fact1581 Shared03.fact784 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1710 : ¬(PrespectralSpace (sp2)) :=
  propLogic39 _ _ _ fact1583 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1711 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact774 («conditional_rule.sum-coherent» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1712 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact785 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1713 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact795 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1714 : ¬(Finite (sp2)) :=
  propLogic43 _ _ _ Shared03.fact781 («conditional_rule.sum-finite» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1715 : Countable (sp2) :=
  propLogic37 _ _ _ fact1591 Shared03.fact779 («conditional_rule.sum-countable» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1716 : FirstCountableTopology (sp2) :=
  propLogic37 _ _ _ fact1593 Shared03.fact782 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1717 : SecondCountableTopology (sp2) :=
  propLogic37 _ _ _ fact1595 Shared03.fact788 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1718 : ¬(BaireSpace (sp2)) :=
  propLogic39 _ _ _ fact1596 («conditional_rule.sum-baire» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1719 : T0Space (sp2) :=
  propLogic37 _ _ _ fact1598 Shared03.fact791 («conditional_rule.sum-t0» (X := (sp20)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1720 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic39 _ _ _ fact1599 («conditional_rule.sum-t-d» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1721 : ¬(T1Space (sp3)) :=
  propLogic43 _ _ _ Shared03.fact792 («conditional_rule.sum-t1» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1722 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact783 («conditional_rule.sum-kc-space» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1723 : ¬(T2Space (sp3)) :=
  propLogic43 _ _ _ Shared03.fact793 («conditional_rule.sum-t2» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1724 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic39 _ _ _ fact1603 («conditional_rule.sum-d-space» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1725 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic39 _ _ _ fact1604 («conditional_rule.sum-well-filtered» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1726 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic39 _ _ _ fact1605 («conditional_rule.sum-sober» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1727 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic39 _ _ _ fact1606 («conditional_rule.sum-alexandrov» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1728 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic39 _ _ _ fact1607 («conditional_rule.sum-scott» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1729 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic39 _ _ _ fact1608 («conditional_rule.sum-b-space» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1730 : TopologyByExample.CSpace (sp3) :=
  propLogic37 _ _ _ fact1610 Shared03.fact773 («conditional_rule.sum-c-space» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1731 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic37 _ _ _ fact1611 Shared03.fact777 («conditional_rule.sum-core-compact» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1732 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact775 («conditional_rule.sum-compact» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1733 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ _ fact1613 Shared03.fact784 («conditional_rule.sum-locally-compact» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1734 : ¬(PrespectralSpace (sp3)) :=
  propLogic39 _ _ _ fact1614 («conditional_rule.sum-compact-open-basis» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1735 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact774 («conditional_rule.sum-coherent» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1736 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact785 («conditional_rule.sum-noetherian» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1737 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact795 («conditional_rule.sum-zero-dimensional» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1738 : ¬(Finite (sp3)) :=
  propLogic43 _ _ _ Shared03.fact781 («conditional_rule.sum-finite» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1739 : Countable (sp3) :=
  propLogic37 _ _ _ fact1619 Shared03.fact779 («conditional_rule.sum-countable» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1740 : FirstCountableTopology (sp3) :=
  propLogic37 _ _ _ fact1620 Shared03.fact782 («conditional_rule.sum-first-countable» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1741 : SecondCountableTopology (sp3) :=
  propLogic37 _ _ _ fact1621 Shared03.fact788 («conditional_rule.sum-second-countable» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1742 : BaireSpace (sp3) :=
  propLogic37 _ _ _ fact1622 Shared03.fact772 («conditional_rule.sum-baire» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1743 : T0Space (sp3) :=
  propLogic37 _ _ _ fact1623 Shared03.fact791 («conditional_rule.sum-t0» (X := (sp22)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1744 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic39 _ _ _ fact1561 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1745 : ¬(T1Space (sp5)) :=
  propLogic43 _ _ _ Shared03.fact390 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1746 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact380 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1747 : ¬(T2Space (sp5)) :=
  propLogic43 _ _ _ Shared03.fact391 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1748 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic39 _ _ _ fact1565 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1749 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic39 _ _ _ fact1566 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1750 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic39 _ _ _ fact1567 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1751 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic39 _ _ _ fact1569 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1752 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic39 _ _ _ fact1571 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1753 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic39 _ _ _ fact1573 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1754 : TopologyByExample.CSpace (sp5) :=
  propLogic37 _ _ _ fact1575 Shared03.fact371 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1755 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic37 _ _ _ fact1577 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1756 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1757 : LocallyCompactSpace (sp5) :=
  propLogic37 _ _ _ fact1581 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1758 : ¬(PrespectralSpace (sp5)) :=
  propLogic39 _ _ _ fact1583 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1759 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic37 _ _ _ fact1585 Shared03.fact186 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1760 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact239 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1761 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact379 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1762 : ¬(Finite (sp5)) :=
  propLogic43 _ _ _ Shared03.fact375 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1763 : Countable (sp5) :=
  propLogic37 _ _ _ fact1591 Shared03.fact214 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1764 : FirstCountableTopology (sp5) :=
  propLogic37 _ _ _ fact1593 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1765 : SecondCountableTopology (sp5) :=
  propLogic37 _ _ _ fact1595 Shared03.fact385 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1766 : ¬(BaireSpace (sp5)) :=
  propLogic39 _ _ _ fact1596 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1767 : T0Space (sp5) :=
  propLogic37 _ _ _ fact1598 Shared03.fact258 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1768 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic39 _ _ _ fact1599 («conditional_rule.sum-t-d» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1769 : ¬(T1Space (sp7)) :=
  propLogic43 _ _ _ Shared03.fact390 («conditional_rule.sum-t1» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1770 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact380 («conditional_rule.sum-kc-space» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1771 : ¬(T2Space (sp7)) :=
  propLogic43 _ _ _ Shared03.fact391 («conditional_rule.sum-t2» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1772 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic39 _ _ _ fact1603 («conditional_rule.sum-d-space» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1773 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic39 _ _ _ fact1604 («conditional_rule.sum-well-filtered» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1774 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic39 _ _ _ fact1605 («conditional_rule.sum-sober» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1775 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic39 _ _ _ fact1606 («conditional_rule.sum-alexandrov» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1776 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic39 _ _ _ fact1607 («conditional_rule.sum-scott» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1777 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic39 _ _ _ fact1608 («conditional_rule.sum-b-space» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1778 : TopologyByExample.CSpace (sp7) :=
  propLogic37 _ _ _ fact1610 Shared03.fact371 («conditional_rule.sum-c-space» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1779 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic37 _ _ _ fact1611 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1780 : ¬(CompactSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1781 : LocallyCompactSpace (sp7) :=
  propLogic37 _ _ _ fact1613 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1782 : ¬(PrespectralSpace (sp7)) :=
  propLogic39 _ _ _ fact1614 («conditional_rule.sum-compact-open-basis» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1783 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic37 _ _ _ fact1615 Shared03.fact186 («conditional_rule.sum-coherent» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1784 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact239 («conditional_rule.sum-noetherian» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1785 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact379 («conditional_rule.sum-zero-dimensional» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1786 : ¬(Finite (sp7)) :=
  propLogic43 _ _ _ Shared03.fact375 («conditional_rule.sum-finite» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1787 : Countable (sp7) :=
  propLogic37 _ _ _ fact1619 Shared03.fact214 («conditional_rule.sum-countable» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1788 : FirstCountableTopology (sp7) :=
  propLogic37 _ _ _ fact1620 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1789 : SecondCountableTopology (sp7) :=
  propLogic37 _ _ _ fact1621 Shared03.fact385 («conditional_rule.sum-second-countable» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1790 : BaireSpace (sp7) :=
  propLogic37 _ _ _ fact1622 Shared03.fact369 («conditional_rule.sum-baire» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1791 : T0Space (sp7) :=
  propLogic37 _ _ _ fact1623 Shared03.fact258 («conditional_rule.sum-t0» (X := (sp22)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1792 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic39 _ _ _ fact1561 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1793 : ¬(T1Space (sp6)) :=
  propLogic43 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1794 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1795 : ¬(T2Space (sp6)) :=
  propLogic43 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1796 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic39 _ _ _ fact1565 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1797 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic39 _ _ _ fact1566 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1798 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic39 _ _ _ fact1567 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1799 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic39 _ _ _ fact1569 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1800 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic39 _ _ _ fact1571 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1801 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic39 _ _ _ fact1573 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1802 : TopologyByExample.CSpace (sp6) :=
  propLogic37 _ _ _ fact1575 Shared03.fact816 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1803 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic37 _ _ _ fact1577 Shared03.fact293 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1804 : CompactSpace (sp6) :=
  propLogic37 _ _ _ fact1579 Shared03.fact284 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1805 : LocallyCompactSpace (sp6) :=
  propLogic37 _ _ _ fact1581 Shared03.fact292 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1806 : ¬(PrespectralSpace (sp6)) :=
  propLogic39 _ _ _ fact1583 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1807 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1808 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact314 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1809 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1810 : ¬(Finite (sp6)) :=
  propLogic43 _ _ _ Shared01.fact445 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1811 : Countable (sp6) :=
  propLogic37 _ _ _ fact1591 Shared03.fact297 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1812 : FirstCountableTopology (sp6) :=
  propLogic37 _ _ _ fact1593 Shared03.fact835 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1813 : SecondCountableTopology (sp6) :=
  propLogic37 _ _ _ fact1595 Shared03.fact1111 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1814 : ¬(BaireSpace (sp6)) :=
  propLogic39 _ _ _ fact1596 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1815 : T0Space (sp6) :=
  propLogic37 _ _ _ fact1598 Shared03.fact328 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1816 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic39 _ _ _ fact1599 («conditional_rule.sum-t-d» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1817 : ¬(T1Space (sp8)) :=
  propLogic43 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1818 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1819 : ¬(T2Space (sp8)) :=
  propLogic43 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1820 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic39 _ _ _ fact1603 («conditional_rule.sum-d-space» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1821 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic39 _ _ _ fact1604 («conditional_rule.sum-well-filtered» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1822 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic39 _ _ _ fact1605 («conditional_rule.sum-sober» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1823 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic39 _ _ _ fact1606 («conditional_rule.sum-alexandrov» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1824 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic39 _ _ _ fact1607 («conditional_rule.sum-scott» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1825 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic39 _ _ _ fact1608 («conditional_rule.sum-b-space» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1826 : TopologyByExample.CSpace (sp8) :=
  propLogic37 _ _ _ fact1610 Shared03.fact816 («conditional_rule.sum-c-space» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1827 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic37 _ _ _ fact1611 Shared03.fact293 («conditional_rule.sum-core-compact» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1828 : CompactSpace (sp8) :=
  propLogic37 _ _ _ fact1612 Shared03.fact284 («conditional_rule.sum-compact» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1829 : LocallyCompactSpace (sp8) :=
  propLogic37 _ _ _ fact1613 Shared03.fact292 («conditional_rule.sum-locally-compact» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1830 : ¬(PrespectralSpace (sp8)) :=
  propLogic39 _ _ _ fact1614 («conditional_rule.sum-compact-open-basis» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1831 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1832 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact314 («conditional_rule.sum-noetherian» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1833 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1834 : ¬(Finite (sp8)) :=
  propLogic43 _ _ _ Shared01.fact445 («conditional_rule.sum-finite» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1835 : Countable (sp8) :=
  propLogic37 _ _ _ fact1619 Shared03.fact297 («conditional_rule.sum-countable» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1836 : FirstCountableTopology (sp8) :=
  propLogic37 _ _ _ fact1620 Shared03.fact835 («conditional_rule.sum-first-countable» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1837 : SecondCountableTopology (sp8) :=
  propLogic37 _ _ _ fact1621 Shared03.fact1111 («conditional_rule.sum-second-countable» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1838 : BaireSpace (sp8) :=
  propLogic37 _ _ _ fact1622 Shared03.fact806 («conditional_rule.sum-baire» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1839 : T0Space (sp8) :=
  propLogic37 _ _ _ fact1623 Shared03.fact328 («conditional_rule.sum-t0» (X := (sp22)) (Y := (TopologyByExample.PosetTwoZeros)))
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact4, fact8, fact11, fact13, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact4) (dec_false fact8) (dec_false fact11) (dec_false fact13) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact36, realises69⟩
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact60, realises134⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact61, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact81, fact82, fact83, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact86) (dec_false fact87) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact89, realises269⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact99, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact117, fact118, fact119, fact121, fact122, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact121) (dec_false fact122) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact126, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact127, fact128, fact130, fact129, fact131, fact133, fact132, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact127) (dec_true fact128) (dec_true fact130) (dec_true fact129) (dec_true fact131) (dec_true fact133) (dec_true fact132) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact152, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact163, fact165, fact167, fact169, fact170, fact172, fact173, fact175, fact176, fact178, fact180, fact182, fact184, fact185, fact187, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact178) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_true fact185) (dec_true fact187) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact189, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact213, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact237, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact238, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact262, realises332⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared01.fact906, Shared01.fact909, Shared01.fact902, Shared01.fact910, Shared01.fact900, Shared01.fact911, Shared01.fact904, fact162, fact164, fact166, fact168, Shared01.fact899, fact171, Shared01.fact903, fact174, Shared01.fact895, fact177, fact179, fact181, fact183, Shared01.fact901, fact186, Shared01.fact894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared01.fact906) (dec_false Shared01.fact909) (dec_false Shared01.fact902) (dec_false Shared01.fact910) (dec_false Shared01.fact900) (dec_false Shared01.fact911) (dec_false Shared01.fact904) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_true Shared01.fact899) (dec_false fact171) (dec_true Shared01.fact903) (dec_false fact174) (dec_false Shared01.fact895) (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_true Shared01.fact901) (dec_true fact186) (dec_false Shared01.fact894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact907, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_true fact284) (dec_false fact285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact286, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_true fact309) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact311, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact312, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact336, realises354⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact360, realises371⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact361, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact361) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact385, realises377⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_true fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact410, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared02.fact961, Shared02.fact962, Shared02.fact959, Shared02.fact963, Shared03.fact571, Shared03.fact587, Shared03.fact588, Shared02.fact949, Shared03.fact580, Shared02.fact951, Shared02.fact953, Shared02.fact957, Shared02.fact955, Shared02.fact956, Shared02.fact950, Shared03.fact565, Shared02.fact960, Shared02.fact964, Shared02.fact958, Shared02.fact948, Shared03.fact575, Shared03.fact574, Shared02.fact952⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared02.fact961) (dec_false Shared02.fact962) (dec_false Shared02.fact959) (dec_false Shared02.fact963) (dec_false Shared03.fact571) (dec_false Shared03.fact587) (dec_false Shared03.fact588) (dec_false Shared02.fact949) (dec_true Shared03.fact580) (dec_false Shared02.fact951) (dec_true Shared02.fact953) (dec_true Shared02.fact957) (dec_false Shared02.fact955) (dec_true Shared02.fact956) (dec_false Shared02.fact950) (dec_true Shared03.fact565) (dec_false Shared02.fact960) (dec_false Shared02.fact964) (dec_false Shared02.fact958) (dec_false Shared02.fact948) (dec_true Shared03.fact575) (dec_true Shared03.fact574) (dec_false Shared02.fact952)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact586, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_true fact421) (dec_true fact422) (dec_true fact423) (dec_true fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_true fact432) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact434, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact436, fact435, fact438, fact437, fact439, fact440, fact441, fact447, fact448, fact452, fact451, fact453, fact454, fact450, fact455, fact456, fact457, fact458, fact459, fact461, fact462, fact463, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact436) (dec_true fact435) (dec_true fact438) (dec_true fact437) (dec_true fact439) (dec_true fact440) (dec_true fact441) (dec_false fact447) (dec_false fact448) (dec_false fact452) (dec_false fact451) (dec_false fact453) (dec_false fact454) (dec_false fact450) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact461) (dec_true fact462) (dec_true fact463) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact468, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_true fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact492, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact493, fact494, fact495, fact496, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact507, fact509, fact511, fact513, fact515, fact517, fact518, fact519, fact521, fact523, fact525, fact526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact507) (dec_false fact509) (dec_false fact511) (dec_false fact513) (dec_false fact515) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact521) (dec_true fact523) (dec_true fact525) (dec_false fact526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact528, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_false fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact552, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_true fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_true fact573) (dec_true fact574) (dec_false fact575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact576, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact577, fact578, fact579, fact580, fact497, fact582, fact581, fact583, fact584, fact585, fact586, fact506, fact508, fact510, fact512, fact514, fact516, fact587, fact588, fact520, fact522, fact524, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact497) (dec_true fact582) (dec_true fact581) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact506) (dec_false fact508) (dec_false fact510) (dec_false fact512) (dec_false fact514) (dec_false fact516) (dec_false fact587) (dec_false fact588) (dec_true fact520) (dec_true fact522) (dec_true fact524) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact527, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact590, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact590) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_true fact611) (dec_true fact612) (dec_false fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact614, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact624, fact626, fact628, fact630, fact632, fact634, fact636, fact638, fact640, fact642, fact643, fact644, fact646, fact648, fact650, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_true fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact646) (dec_true fact648) (dec_true fact650) (dec_false fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact653, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact654, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact654) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_false fact678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact679, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact680, fact682, fact683, fact684, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact680) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact705, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact706, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact706) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_false fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact730, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact615, fact681, fact731, fact732, fact685, fact733, fact734, fact623, fact625, fact627, fact629, fact631, fact633, fact635, fact637, fact639, fact641, fact735, fact736, fact645, fact647, fact649, fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact615) (dec_false fact681) (dec_false fact731) (dec_false fact732) (dec_true fact685) (dec_true fact733) (dec_true fact734) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_true fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact735) (dec_false fact736) (dec_true fact645) (dec_true fact647) (dec_true fact649) (dec_false fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact652, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact761, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact785, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact809, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_false fact832)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact833, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_false fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact857, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_true fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_false fact880)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact881, realises459⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact882, fact883, fact884, fact885, fact887, fact889, fact891, fact892, fact895, fact897, fact899, fact901, fact903, fact905, fact907, fact909, fact911, fact912, fact913, fact916, fact918, fact921, fact923⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact887) (dec_false fact889) (dec_false fact891) (dec_false fact892) (dec_false fact895) (dec_false fact897) (dec_false fact899) (dec_false fact901) (dec_true fact903) (dec_false fact905) (dec_false fact907) (dec_true fact909) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact916) (dec_true fact918) (dec_true fact921) (dec_false fact923)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact925, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact926, fact927, fact928, fact929, fact886, fact888, fact890, fact930, fact894, fact896, fact898, fact900, fact902, fact904, fact906, fact908, fact910, fact931, fact932, fact915, fact917, fact920, fact922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact886) (dec_false fact888) (dec_false fact890) (dec_false fact930) (dec_false fact894) (dec_false fact896) (dec_false fact898) (dec_false fact900) (dec_true fact902) (dec_false fact904) (dec_false fact906) (dec_true fact908) (dec_false fact910) (dec_false fact931) (dec_false fact932) (dec_true fact915) (dec_true fact917) (dec_true fact920) (dec_false fact922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact924, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact933, fact934, fact935, fact936, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_true fact954) (dec_true fact955) (dec_false fact956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact957, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact958, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact958) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_true fact979) (dec_true fact980) (dec_false fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact982, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact983, fact984, fact985, fact986, fact987, fact989, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_true fact989) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_true fact1005) (dec_true fact1006) (dec_false fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1008, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact90, fact959, fact1009, fact1010, fact937, fact988, fact990, fact98, fact893, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact1011, fact1012, fact914, fact120, fact919, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact90) (dec_false fact959) (dec_false fact1009) (dec_false fact1010) (dec_true fact937) (dec_true fact988) (dec_true fact990) (dec_false fact98) (dec_false fact893) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_true fact107) (dec_false fact109) (dec_false fact111) (dec_true fact113) (dec_false fact115) (dec_false fact1011) (dec_false fact1012) (dec_true fact914) (dec_true fact120) (dec_true fact919) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact125, realises467⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1013, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact1013) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1037, realises676⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1061, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1062, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_true fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1086, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1087, fact1089, fact1091, fact1095, fact1088, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1090, fact1106, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1087) (dec_false fact1089) (dec_false fact1091) (dec_false fact1095) (dec_false fact1088) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1090) (dec_false fact1106) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_true fact1113) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1115, realises896⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1139, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1140, fact1142, fact1144, fact1148, fact1141, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1143, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1140) (dec_false fact1142) (dec_false fact1144) (dec_false fact1148) (dec_false fact1141) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1143) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1166, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1190, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1191, fact1193, fact1195, fact1199, fact1192, fact1194, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1191) (dec_false fact1193) (dec_false fact1195) (dec_false fact1199) (dec_false fact1192) (dec_false fact1194) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1219, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_true fact1240) (dec_true fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1243, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1244, fact1245, fact1247, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1246, fact1263, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1244) (dec_false fact1245) (dec_false fact1247) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1246) (dec_false fact1263) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1272, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1273, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1273) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1298, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1299, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1299) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1323, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1324, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1324) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1348, realises1061⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1349, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1349) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_true fact1374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1375, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1376, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1376) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1400, realises1068⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared03.fact108, Shared03.fact109, Shared03.fact111, Shared03.fact122, Shared03.fact93, Shared03.fact124, Shared03.fact119, Shared03.fact60, Shared03.fact115, Shared03.fact69, Shared03.fact72, Shared03.fact85, Shared03.fact78, Shared03.fact113, Shared03.fact81, Shared03.fact76, Shared03.fact103, Shared03.fact125, Shared03.fact97, Shared03.fact87, Shared03.fact100, Shared03.fact117, Shared03.fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false Shared03.fact108) (dec_false Shared03.fact109) (dec_false Shared03.fact111) (dec_false Shared03.fact122) (dec_true Shared03.fact93) (dec_true Shared03.fact124) (dec_true Shared03.fact119) (dec_false Shared03.fact60) (dec_true Shared03.fact115) (dec_false Shared03.fact69) (dec_false Shared03.fact72) (dec_false Shared03.fact85) (dec_true Shared03.fact78) (dec_false Shared03.fact113) (dec_false Shared03.fact81) (dec_true Shared03.fact76) (dec_false Shared03.fact103) (dec_false Shared03.fact125) (dec_false Shared03.fact97) (dec_false Shared03.fact87) (dec_true Shared03.fact100) (dec_true Shared03.fact117) (dec_true Shared03.fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, Shared03.fact121, realises1122⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1406, fact1407, fact1408, fact1409, fact1411, fact1413, fact1415, fact1417, fact1419, fact1421, fact1423, fact1425, fact1427, fact1429, fact1431, fact1432, fact1433, fact1434, fact1435, fact1437, fact1439, fact1441, fact1443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1411) (dec_false fact1413) (dec_false fact1415) (dec_false fact1417) (dec_false fact1419) (dec_false fact1421) (dec_false fact1423) (dec_true fact1425) (dec_true fact1427) (dec_true fact1429) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1437) (dec_false fact1439) (dec_false fact1441) (dec_false fact1443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1445, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1453, fact1455, fact1457, fact1459, fact1461, fact1463, fact1465, fact1467, fact1469, fact1471, fact1473, fact1474, fact1475, fact1476, fact1477, fact1479, fact1481, fact1483, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_false fact1457) (dec_false fact1459) (dec_false fact1461) (dec_false fact1463) (dec_false fact1465) (dec_true fact1467) (dec_true fact1469) (dec_true fact1471) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1479) (dec_true fact1481) (dec_true fact1483) (dec_false fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1487, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1511, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_true fact1524) (dec_true fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1535, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1559, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1569, fact1571, fact1573, fact1575, fact1577, fact1579, fact1581, fact1583, fact1585, fact1587, fact1588, fact1589, fact1591, fact1593, fact1595, fact1596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1569) (dec_false fact1571) (dec_false fact1573) (dec_true fact1575) (dec_true fact1577) (dec_true fact1579) (dec_true fact1581) (dec_false fact1583) (dec_true fact1585) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1591) (dec_true fact1593) (dec_true fact1595) (dec_false fact1596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1598, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_false fact1614) (dec_true fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1623, realises1134⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_false fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1647, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1671, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1695, realises1146⟩
-- 00000000001101000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1148 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1148 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  Core.mk_realises 3681280 (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_true fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_false fact1718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1719, realises1148⟩
-- 00000000001101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1149 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1149 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  Core.mk_realises 7875584 (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_true fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_true fact1740) (dec_true fact1741) (dec_true fact1742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1743, realises1149⟩
-- 00000000001101010001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1150 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1150 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  Core.mk_realises 3714048 (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_true fact1755) (dec_false fact1756) (dec_true fact1757) (dec_false fact1758) (dec_true fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765) (dec_false fact1766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1767, realises1150⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_true fact1779) (dec_false fact1780) (dec_true fact1781) (dec_false fact1782) (dec_true fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_true fact1788) (dec_true fact1789) (dec_true fact1790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1791, realises1151⟩
-- 00000000001111000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1152 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1152 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  Core.mk_realises 3685376 (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1802) (dec_true fact1803) (dec_true fact1804) (dec_true fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_true fact1811) (dec_true fact1812) (dec_true fact1813) (dec_false fact1814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1815, realises1152⟩
-- 00000000001111000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1153 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1153 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  Core.mk_realises 7879680 (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_true fact1826) (dec_true fact1827) (dec_true fact1828) (dec_true fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_true fact1836) (dec_true fact1837) (dec_true fact1838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1839, realises1153⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
