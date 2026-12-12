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
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp22 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp28 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp29 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp32 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp33 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp37 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp39 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp40 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp42 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp45 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp50 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp51 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp52 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp53 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp58 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp59 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp63 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp64 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp65 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp67 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : T0Space Prop := inferInstance
private theorem fact1 : Finite Prop := inferInstance
private theorem fact2 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact3 : TopologyByExample.TDSpace Prop :=
  propLogic27 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact4 : TopologyByExample.TDSpace (sp59) :=
  propLogic63 _ _ _ Shared03.fact372 fact3 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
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
private theorem fact8 : ¬(T1Space (sp59)) :=
  have _h9 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h11 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact5 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact9 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact10 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact11 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h18 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h19 : Nonempty Prop := condition7
  propLogic64 _ _ _ fact10 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact12 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact13 : ¬(T2Space (sp59)) :=
  have _h24 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h25 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact12 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact14 : TopologyByExample.SoberSpace Prop :=
  propLogic36 _ _ _ fact1 fact0 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact15 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact16 : TopologyByExample.DSpace Prop :=
  propLogic7 _ _ _ fact0 fact15 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact17 : TopologyByExample.DSpace (sp59) :=
  propLogic63 _ _ _ Shared03.fact393 fact16 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact18 : TopologyByExample.WellFilteredSpace (sp59) :=
  have _h36 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h37 : Nonempty Prop := condition7
  propLogic129 _ _ _ _ _ Shared03.fact403 fact1 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact19 : TopologyByExample.SoberSpace (sp59) :=
  propLogic63 _ _ _ Shared03.fact388 fact14 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact20 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h42 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h43 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact369 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact21 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h46 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h47 : Nonempty Prop := condition7
  propLogic65 _ _ _ _ _ Shared03.fact398 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact22 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h50 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h51 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact374 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact23 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h54 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h55 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact373 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact24 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h58 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h59 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact389 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact25 : ¬(CompactSpace (sp59)) :=
  have _h62 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h63 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact382 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact26 : ¬(LocallyCompactSpace (sp59)) :=
  have _h66 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h67 : Nonempty Prop := condition7
  propLogic100 _ _ _ Shared03.fact386 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact27 : ¬(PrespectralSpace (sp59)) :=
  have _h70 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h71 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact387 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact28 : TopologyByExample.CoherentSpace (sp59) :=
  have _h74 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h75 : Nonempty Prop := condition7
  propLogic130 _ _ _ _ _ Shared03.fact379 fact1 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h78 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h79 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact397 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact30 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h82 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h83 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact404 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact31 : ¬(Finite (sp59)) :=
  have _h86 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h87 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact395 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact32 : ¬(Countable (sp59)) :=
  have _h90 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h91 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared03.fact392 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact33 : ¬(FirstCountableTopology (sp59)) :=
  have _h94 : Nonempty Prop := condition7
  propLogic18 _ _ Shared03.fact396 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact34 : ¬(SecondCountableTopology (sp59)) :=
  have _h97 : Nonempty Prop := condition7
  propLogic18 _ _ Shared03.fact399 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact35 : ¬(BaireSpace (sp59)) :=
  have _h100 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition6
  have _h101 : Nonempty Prop := condition7
  propLogic97 _ _ _ _ _ _ _ Shared03.fact377 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact36 : T0Space (sp59) :=
  propLogic63 _ _ _ Shared03.fact400 fact0 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact37 : TopologyByExample.TDSpace (sp65) :=
  propLogic63 _ _ _ Shared01.fact1158 fact3 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty TopologyByExample.Tangora := by
  have h108 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h108
private theorem fact39 : ¬(T1Space (sp65)) :=
  have _h109 : Nonempty TopologyByExample.Tangora := condition38
  have _h110 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact5 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact40 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h113 : Nonempty TopologyByExample.Tangora := condition38
  have _h114 : Nonempty Prop := condition7
  propLogic64 _ _ _ fact10 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact41 : ¬(T2Space (sp65)) :=
  have _h117 : Nonempty TopologyByExample.Tangora := condition38
  have _h118 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact12 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact42 : TopologyByExample.DSpace (sp65) :=
  propLogic63 _ _ _ Shared01.fact1188 fact16 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact43 : TopologyByExample.WellFilteredSpace (sp65) :=
  have _h123 : Nonempty TopologyByExample.Tangora := condition38
  have _h124 : Nonempty Prop := condition7
  propLogic129 _ _ _ _ _ Shared01.fact1197 fact1 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact44 : TopologyByExample.SoberSpace (sp65) :=
  propLogic63 _ _ _ Shared01.fact1182 fact14 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact45 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h129 : Nonempty TopologyByExample.Tangora := condition38
  have _h130 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1155 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact46 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h133 : Nonempty TopologyByExample.Tangora := condition38
  have _h134 : Nonempty Prop := condition7
  propLogic65 _ _ _ _ _ Shared01.fact1194 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact47 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h137 : Nonempty TopologyByExample.Tangora := condition38
  have _h138 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1160 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact48 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h141 : Nonempty TopologyByExample.Tangora := condition38
  have _h142 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1159 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact49 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h145 : Nonempty TopologyByExample.Tangora := condition38
  have _h146 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1185 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact50 : ¬(CompactSpace (sp65)) :=
  have _h149 : Nonempty TopologyByExample.Tangora := condition38
  have _h150 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1175 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact51 : ¬(LocallyCompactSpace (sp65)) :=
  have _h153 : Nonempty TopologyByExample.Tangora := condition38
  have _h154 : Nonempty Prop := condition7
  propLogic100 _ _ _ Shared01.fact1184 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact52 : ¬(PrespectralSpace (sp65)) :=
  have _h157 : Nonempty TopologyByExample.Tangora := condition38
  have _h158 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1180 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact53 : TopologyByExample.CoherentSpace (sp65) :=
  have _h161 : Nonempty TopologyByExample.Tangora := condition38
  have _h162 : Nonempty Prop := condition7
  propLogic130 _ _ _ _ _ Shared01.fact1172 fact1 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h165 : Nonempty TopologyByExample.Tangora := condition38
  have _h166 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1193 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact55 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact56 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic5 _ _ _ fact0 fact55 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact57 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h173 : Nonempty TopologyByExample.Tangora := condition38
  have _h174 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact56 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact58 : ¬(Finite (sp65)) :=
  have _h177 : Nonempty TopologyByExample.Tangora := condition38
  have _h178 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1190 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact59 : ¬(Countable (sp65)) :=
  have _h181 : Nonempty TopologyByExample.Tangora := condition38
  have _h182 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared01.fact1186 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact60 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact61 : FirstCountableTopology Prop :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact62 : FirstCountableTopology (sp65) :=
  propLogic63 _ _ _ Shared01.fact1191 fact61 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact63 : ¬(SecondCountableTopology (sp65)) :=
  have _h191 : Nonempty Prop := condition7
  propLogic18 _ _ Shared01.fact1195 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact64 : ¬(BaireSpace (sp65)) :=
  have _h194 : Nonempty TopologyByExample.Tangora := condition38
  have _h195 : Nonempty Prop := condition7
  propLogic97 _ _ _ _ _ _ _ Shared01.fact1163 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact65 : T0Space (sp65) :=
  propLogic63 _ _ _ Shared01.fact1196 fact0 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact66 : TopologyByExample.TDSpace (sp66) :=
  propLogic21 _ _ Shared02.fact1067 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact67 : TopologyByExample.TDSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact568 fact66 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact68 : ¬(T1Space (sp39)) :=
  propLogic45 _ _ _ Shared03.fact572 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact69 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic45 _ _ _ Shared03.fact560 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact70 : ¬(T2Space (sp39)) :=
  propLogic45 _ _ _ Shared03.fact574 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact71 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic45 _ _ _ Shared03.fact550 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact72 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic45 _ _ _ Shared03.fact559 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact73 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic45 _ _ _ Shared03.fact566 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact74 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic19 _ _ Shared01.fact854 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact75 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic40 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact76 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic45 _ _ _ Shared03.fact552 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact77 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic19 _ _ Shared01.fact856 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact78 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic40 _ _ _ fact77 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact79 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic19 _ _ Shared01.fact855 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact80 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic40 _ _ _ fact79 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact81 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic19 _ _ Shared01.fact875 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact82 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic40 _ _ _ fact81 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact83 : CompactSpace (sp66) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact84 : CompactSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact539 fact83 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact85 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic19 _ _ Shared02.fact1054 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact86 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic40 _ _ _ fact85 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact87 : ¬(PrespectralSpace (sp66)) :=
  propLogic19 _ _ Shared01.fact867 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact88 : ¬(PrespectralSpace (sp39)) :=
  propLogic40 _ _ _ fact87 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact89 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic21 _ _ Shared01.fact865 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact90 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic47 _ _ _ Shared00.fact148 fact89 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact91 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic19 _ _ Shared01.fact880 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact92 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic40 _ _ _ fact91 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic45 _ _ _ Shared03.fact582 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact94 : ¬(Finite (sp39)) :=
  propLogic45 _ _ _ Shared03.fact553 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact95 : ¬(Countable (sp39)) :=
  propLogic45 _ _ _ Shared03.fact548 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact96 : FirstCountableTopology (sp66) :=
  propLogic21 _ _ Shared03.fact877 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact97 : FirstCountableTopology (sp39) :=
  propLogic47 _ _ _ Shared03.fact555 fact96 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact98 : ¬(SecondCountableTopology (sp39)) :=
  propLogic45 _ _ _ Shared03.fact564 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact99 : ¬(BaireSpace (sp66)) :=
  propLogic19 _ _ Shared02.fact1055 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact100 : ¬(BaireSpace (sp39)) :=
  propLogic40 _ _ _ fact99 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact101 : T0Space (sp66) :=
  propLogic21 _ _ Shared02.fact1069 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact102 : T0Space (sp39) :=
  propLogic47 _ _ _ Shared03.fact558 fact101 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp66)))
private theorem fact103 : TopologyByExample.TDSpace (sp68) :=
  propLogic67 _ _ _ Shared02.fact1067 Shared01.fact104 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact104 : T1Space (sp68) :=
  propLogic67 _ _ _ Shared02.fact1060 Shared03.fact994 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact105 : T2Space (sp68) :=
  propLogic67 _ _ _ Shared03.fact887 Shared03.fact993 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact106 : TopologyByExample.KCSpace (sp68) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp68)))
private theorem fact107 : TopologyByExample.DSpace (sp68) :=
  propLogic67 _ _ _ Shared02.fact1061 Shared03.fact995 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact108 : TopologyByExample.SoberSpace (sp68) :=
  propLogic67 _ _ _ Shared02.fact1065 Shared01.fact102 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty ℚ := by
  have h288 : Nonempty ℚ := inferInstance
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nonempty (WithDiscreteTopology ℝ) := by
  have h291 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h291
  have h292 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h291
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h292
  have h290 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h291
    let h_infinite := h292
    exact (inferInstance))
  exact h290
private theorem fact112 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h289 : Nonempty ℚ := condition110
  have _h293 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic32 _ _ _ Shared01.fact854 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  have _h296 : Nonempty ℚ := condition110
  have _h297 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic131 _ _ _ _ _ Shared01.fact882 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp68)) :=
  have _h300 : Nonempty ℚ := condition110
  have _h301 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic32 _ _ _ Shared01.fact856 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp68)) :=
  have _h304 : Nonempty ℚ := condition110
  have _h305 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic32 _ _ _ Shared01.fact855 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  have _h308 : Nonempty ℚ := condition110
  have _h309 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic32 _ _ _ Shared01.fact875 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact117 : ¬(CompactSpace (sp68)) :=
  have _h312 : Nonempty ℚ := condition110
  have _h313 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic132 _ _ _ Shared03.fact967 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact118 : ¬(LocallyCompactSpace (sp68)) :=
  have _h316 : Nonempty ℚ := condition110
  have _h317 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic133 _ _ _ Shared02.fact1054 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact119 : ¬(PrespectralSpace (sp68)) :=
  have _h320 : Nonempty ℚ := condition110
  have _h321 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic32 _ _ _ Shared01.fact867 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact120 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp68)))
private theorem fact121 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h326 : Nonempty ℚ := condition110
  have _h327 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic132 _ _ _ Shared03.fact986 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact122 : ZeroDimensionalSpace (sp68) :=
  propLogic67 _ _ _ Shared01.fact886 Shared03.fact989 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact123 : ¬(Finite (sp68)) :=
  have _h332 : Nonempty ℚ := condition110
  have _h333 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic132 _ _ _ Shared03.fact966 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact124 : ¬(Countable (sp68)) :=
  have _h336 : Nonempty ℚ := condition110
  have _h337 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic132 _ _ _ Shared03.fact977 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact125 : FirstCountableTopology (sp68) :=
  propLogic67 _ _ _ Shared03.fact877 Shared03.fact1030 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact126 : ¬(SecondCountableTopology (sp68)) :=
  have _h342 : Nonempty ℚ := condition110
  propLogic8 _ _ Shared03.fact1000 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact127 : ¬(BaireSpace (sp68)) :=
  have _h345 : Nonempty ℚ := condition110
  have _h346 : Nonempty (WithDiscreteTopology ℝ) := condition111
  propLogic134 _ _ _ _ _ _ _ Shared02.fact1055 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact128 : T0Space (sp68) :=
  propLogic67 _ _ _ Shared02.fact1069 Shared03.fact1003 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact129 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact782 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp44)))
private theorem fact130 : ¬(T1Space (sp41)) :=
  propLogic51 _ _ _ Shared03.fact785 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp44)))
private theorem fact131 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact775 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact132 : ¬(T2Space (sp41)) :=
  propLogic51 _ _ _ Shared03.fact786 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp44)))
private theorem fact133 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact771 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact134 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact787 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp44)))
private theorem fact135 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact780 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty TopologyByExample.RealScottSpace := by
  have h366 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h368
private theorem fact138 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h367 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared02.fact596 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic51 _ _ _ fact138 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp44)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h374 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic66 _ _ _ _ _ Shared02.fact628 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact141 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic51 _ _ _ fact140 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp44)))
private theorem fact142 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h380 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared02.fact600 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h386 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h387 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared02.fact599 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic51 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact147 : ¬(CompactSpace (sp44)) :=
  have _h394 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h395 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic50 _ _ _ Shared02.fact1118 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact148 : ¬(CompactSpace (sp41)) :=
  propLogic51 _ _ _ fact147 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact149 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact150 : ¬(PrespectralSpace (sp44)) :=
  have _h402 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h403 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic50 _ _ _ Shared02.fact1114 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact151 : ¬(PrespectralSpace (sp41)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp44)))
private theorem fact152 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact765 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp44)))
private theorem fact153 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h410 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared03.fact721 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact154 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic51 _ _ _ fact153 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp44)))
private theorem fact155 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h416 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared02.fact594 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic51 _ _ _ fact155 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp44)))
private theorem fact157 : ¬(Finite (sp44)) :=
  have _h422 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared02.fact745 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact158 : ¬(Finite (sp41)) :=
  propLogic51 _ _ _ fact157 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp44)))
private theorem fact159 : ¬(Countable (sp44)) :=
  have _h428 : Nonempty TopologyByExample.RealScottSpace := condition136
  have _h429 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  propLogic49 _ _ _ Shared02.fact742 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact160 : ¬(Countable (sp41)) :=
  propLogic51 _ _ _ fact159 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact161 : FirstCountableTopology (sp41) :=
  propLogic53 _ _ _ Shared03.fact877 Shared03.fact774 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact162 : SecondCountableTopology (sp44) :=
  propLogic63 _ _ _ Shared03.fact772 Shared03.fact690 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact163 : SecondCountableTopology (sp41) :=
  propLogic53 _ _ _ Shared03.fact878 fact162 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact164 : ¬(BaireSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact764 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp44)))
private theorem fact165 : T0Space (sp41) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared03.fact783 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp44)))
private theorem fact166 : TopologyByExample.TDSpace (sp32) :=
  propLogic48 _ _ _ Shared02.fact1067 Shared00.fact473 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact167 : ¬(T1Space (sp32)) :=
  propLogic49 _ _ _ Shared00.fact477 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact168 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact460 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact169 : ¬(T2Space (sp32)) :=
  propLogic49 _ _ _ Shared00.fact478 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact170 : TopologyByExample.DSpace (sp32) :=
  propLogic48 _ _ _ Shared02.fact1061 Shared00.fact452 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact171 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact480 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact172 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact470 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact173 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic49 _ _ _ Shared00.fact434 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact174 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact464 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact175 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact436 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact176 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact445 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact177 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic50 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact178 : ¬(CompactSpace (sp32)) :=
  propLogic50 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact179 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic50 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact180 : ¬(PrespectralSpace (sp32)) :=
  propLogic50 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact181 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact447 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact182 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact462 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact183 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact481 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact184 : ¬(Finite (sp32)) :=
  propLogic49 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact185 : ¬(Countable (sp32)) :=
  propLogic49 _ _ _ Shared00.fact449 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact186 : FirstCountableTopology (sp32) :=
  propLogic48 _ _ _ Shared03.fact877 Shared00.fact458 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact187 : SecondCountableTopology (sp32) :=
  propLogic48 _ _ _ Shared03.fact878 Shared00.fact466 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact188 : ¬(BaireSpace (sp32)) :=
  propLogic49 _ _ _ Shared00.fact443 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact189 : T0Space (sp32) :=
  propLogic48 _ _ _ Shared02.fact1069 Shared00.fact476 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact190 : TopologyByExample.TDSpace (sp50) :=
  propLogic53 _ _ _ Shared02.fact1067 Shared02.fact757 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : T1Space (sp50) :=
  propLogic53 _ _ _ Shared02.fact1060 Shared02.fact759 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact749 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(T2Space (sp50)) :=
  propLogic51 _ _ _ Shared02.fact761 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : TopologyByExample.DSpace (sp50) :=
  propLogic53 _ _ _ Shared02.fact1061 Shared02.fact744 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact762 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact755 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic51 _ _ _ Shared02.fact734 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact753 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact735 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact737 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(CompactSpace (sp50)) :=
  propLogic52 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(PrespectralSpace (sp50)) :=
  propLogic52 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact738 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact752 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact763 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(Finite (sp50)) :=
  propLogic51 _ _ _ Shared02.fact746 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(Countable (sp50)) :=
  propLogic51 _ _ _ Shared02.fact743 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : FirstCountableTopology (sp50) :=
  propLogic53 _ _ _ Shared03.fact877 Shared02.fact747 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : SecondCountableTopology (sp50) :=
  propLogic53 _ _ _ Shared03.fact878 Shared02.fact754 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(BaireSpace (sp50)) :=
  propLogic51 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : T0Space (sp50) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared02.fact758 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic9 _ _ fact129 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty (sp41) := by
  have h542 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h542
  have h541 : Nonempty (sp41) := inferInstance
  exact h541
private theorem fact216 : ¬(T1Space (sp20)) :=
  have _h543 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact217 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h546 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact218 : ¬(T2Space (sp20)) :=
  have _h549 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact219 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic9 _ _ fact133 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact220 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic9 _ _ fact134 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact221 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic9 _ _ fact135 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact222 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic9 _ _ fact139 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic9 _ _ fact141 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact224 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic9 _ _ fact143 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact225 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic9 _ _ fact145 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact226 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic9 _ _ fact146 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact227 : CompactSpace (sp20) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact228 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic9 _ _ fact149 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact229 : ¬(PrespectralSpace (sp20)) :=
  propLogic9 _ _ fact151 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact230 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic9 _ _ fact152 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact231 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic9 _ _ fact154 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h578 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact233 : ¬(Finite (sp20)) :=
  propLogic9 _ _ fact158 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact234 : ¬(Countable (sp20)) :=
  propLogic9 _ _ fact160 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact235 : FirstCountableTopology (sp20) :=
  propLogic11 _ _ fact161 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact236 : SecondCountableTopology (sp20) :=
  propLogic11 _ _ fact163 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact237 : ¬(BaireSpace (sp20)) :=
  propLogic9 _ _ fact164 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact238 : T0Space (sp20) :=
  propLogic11 _ _ fact165 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact239 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic50 _ _ _ Shared03.fact781 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact240 : ¬(T1Space (sp52)) :=
  propLogic49 _ _ _ Shared02.fact936 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact241 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact996 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact242 : ¬(T2Space (sp52)) :=
  propLogic49 _ _ _ Shared02.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact243 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic50 _ _ _ Shared03.fact770 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact244 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic50 _ _ _ Shared03.fact778 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact245 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic50 _ _ _ Shared03.fact779 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact246 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic50 _ _ _ Shared02.fact1113 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact247 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic48 _ _ _ Shared02.fact551 Shared02.fact1342 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact248 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic50 _ _ _ Shared02.fact1115 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact249 : TopologyByExample.CSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact766 Shared03.fact741 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact250 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact768 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact251 : ¬(CompactSpace (sp52)) :=
  propLogic50 _ _ _ Shared02.fact1118 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact252 : LocallyCompactSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact767 Shared03.fact212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact253 : ¬(PrespectralSpace (sp52)) :=
  propLogic50 _ _ _ Shared02.fact1114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact254 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact255 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact235 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact1009 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact257 : ¬(Finite (sp52)) :=
  propLogic49 _ _ _ Shared00.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact258 : ¬(Countable (sp52)) :=
  propLogic50 _ _ _ Shared02.fact1112 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact259 : FirstCountableTopology (sp52) :=
  propLogic48 _ _ _ Shared03.fact773 Shared03.fact751 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact260 : SecondCountableTopology (sp52) :=
  propLogic48 _ _ _ Shared03.fact772 Shared03.fact757 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact261 : ¬(BaireSpace (sp52)) :=
  propLogic50 _ _ _ Shared03.fact762 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact262 : T0Space (sp52) :=
  propLogic48 _ _ _ Shared03.fact777 Shared03.fact249 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact263 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic9 _ _ Shared03.fact782 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition264 : Nonempty (sp44) := by
  have h644 : Nonempty TopologyByExample.RealScottSpace := condition136
  let : Nonempty TopologyByExample.RealScottSpace := h644
  have h645 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition137
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h645
  have h643 : Nonempty (sp44) := inferInstance
  exact h643
private theorem fact265 : ¬(T1Space (sp26)) :=
  have _h646 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact266 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h649 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact267 : ¬(T2Space (sp26)) :=
  have _h652 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact268 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic9 _ _ Shared03.fact771 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact269 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic9 _ _ Shared03.fact787 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact270 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic9 _ _ Shared03.fact780 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact271 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic9 _ _ fact138 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact272 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic9 _ _ fact140 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact273 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic9 _ _ fact142 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact274 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic9 _ _ fact144 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact275 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic11 _ _ Shared03.fact769 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact276 : CompactSpace (sp26) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact277 : LocallyCompactSpace (sp26) :=
  propLogic11 _ _ Shared03.fact776 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact278 : ¬(PrespectralSpace (sp26)) :=
  propLogic9 _ _ fact150 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact279 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic9 _ _ Shared03.fact765 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic9 _ _ fact153 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h681 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact282 : ¬(Finite (sp26)) :=
  propLogic9 _ _ fact157 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact283 : ¬(Countable (sp26)) :=
  propLogic9 _ _ fact159 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact284 : FirstCountableTopology (sp26) :=
  propLogic11 _ _ Shared03.fact774 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact285 : SecondCountableTopology (sp26) :=
  propLogic11 _ _ fact162 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact286 : ¬(BaireSpace (sp26)) :=
  propLogic9 _ _ Shared03.fact764 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact287 : T0Space (sp26) :=
  propLogic11 _ _ Shared03.fact783 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact288 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic9 _ _ fact239 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty (sp52) := by
  have h699 : Nonempty TopologyByExample.RealScottSpace := condition136
  let : Nonempty TopologyByExample.RealScottSpace := h699
  have h698 : Nonempty (sp52) := inferInstance
  exact h698
private theorem fact290 : ¬(T1Space (sp34)) :=
  have _h700 : Nonempty (sp52) := condition289
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact291 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h703 : Nonempty (sp52) := condition289
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact292 : ¬(T2Space (sp34)) :=
  have _h706 : Nonempty (sp52) := condition289
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact293 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic9 _ _ fact243 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact294 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic9 _ _ fact244 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic9 _ _ fact245 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact296 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic9 _ _ fact246 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact297 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic11 _ _ fact247 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact298 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic9 _ _ fact248 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact299 : TopologyByExample.CSpace (sp34) :=
  propLogic11 _ _ fact249 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact300 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic11 _ _ fact250 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact301 : CompactSpace (sp34) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact302 : LocallyCompactSpace (sp34) :=
  propLogic11 _ _ fact252 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact303 : ¬(PrespectralSpace (sp34)) :=
  propLogic9 _ _ fact253 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact304 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic9 _ _ fact254 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic9 _ _ fact255 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h735 : Nonempty (sp52) := condition289
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact307 : ¬(Finite (sp34)) :=
  propLogic9 _ _ fact257 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact308 : ¬(Countable (sp34)) :=
  propLogic9 _ _ fact258 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact309 : FirstCountableTopology (sp34) :=
  propLogic11 _ _ fact259 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact310 : SecondCountableTopology (sp34) :=
  propLogic11 _ _ fact260 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact311 : ¬(BaireSpace (sp34)) :=
  propLogic9 _ _ fact261 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact312 : T0Space (sp34) :=
  propLogic11 _ _ fact262 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact313 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact781 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact314 : ¬(T1Space (sp61)) :=
  propLogic49 _ _ _ Shared03.fact784 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic49 _ _ _ Shared02.fact1122 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact316 : ¬(T2Space (sp61)) :=
  propLogic49 _ _ _ Shared02.fact1126 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact317 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact770 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact318 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact778 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact779 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic50 _ _ _ Shared01.fact854 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact882 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact856 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact855 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact325 : ¬(CompactSpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact326 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic50 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact327 : ¬(PrespectralSpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact328 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic48 _ _ _ Shared01.fact865 Shared02.fact536 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic50 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic49 _ _ _ Shared02.fact1127 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact331 : ¬(Finite (sp61)) :=
  propLogic50 _ _ _ Shared01.fact878 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact332 : ¬(Countable (sp61)) :=
  propLogic49 _ _ _ Shared02.fact1112 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact333 : FirstCountableTopology (sp61) :=
  propLogic48 _ _ _ Shared03.fact877 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact334 : SecondCountableTopology (sp61) :=
  propLogic48 _ _ _ Shared03.fact878 Shared03.fact772 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact335 : ¬(BaireSpace (sp61)) :=
  propLogic50 _ _ _ Shared02.fact1055 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact336 : T0Space (sp61) :=
  propLogic48 _ _ _ Shared02.fact1069 Shared03.fact777 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact337 : TopologyByExample.TDSpace (sp62) :=
  propLogic63 _ _ _ Shared02.fact387 fact3 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.ErdosSpace := by
  have h800 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h800
private theorem fact339 : ¬(T1Space (sp62)) :=
  have _h801 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h802 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact5 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h805 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h806 : Nonempty Prop := condition7
  propLogic64 _ _ _ fact10 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact341 : ¬(T2Space (sp62)) :=
  have _h809 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h810 : Nonempty Prop := condition7
  propLogic49 _ _ _ fact12 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact342 : TopologyByExample.DSpace (sp62) :=
  propLogic63 _ _ _ Shared02.fact383 fact16 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact343 : TopologyByExample.WellFilteredSpace (sp62) :=
  have _h815 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h816 : Nonempty Prop := condition7
  propLogic129 _ _ _ _ _ Shared02.fact390 fact1 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact344 : TopologyByExample.SoberSpace (sp62) :=
  propLogic63 _ _ _ Shared02.fact380 fact14 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact345 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h821 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h822 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact365 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact346 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h825 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h826 : Nonempty Prop := condition7
  propLogic65 _ _ _ _ _ Shared02.fact388 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact347 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h829 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h830 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact368 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact348 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h833 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h834 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact377 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact349 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h837 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h838 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact381 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact350 : ¬(CompactSpace (sp62)) :=
  have _h841 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h842 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact379 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact351 : ¬(LocallyCompactSpace (sp62)) :=
  have _h845 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h846 : Nonempty Prop := condition7
  propLogic100 _ _ _ Shared02.fact376 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact352 : ¬(PrespectralSpace (sp62)) :=
  have _h849 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h850 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact367 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact353 : TopologyByExample.CoherentSpace (sp62) :=
  have _h853 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h854 : Nonempty Prop := condition7
  propLogic130 _ _ _ _ _ Shared02.fact378 fact1 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact354 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h857 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h858 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact386 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h861 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h862 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact363 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact356 : ¬(Finite (sp62)) :=
  have _h865 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h866 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact384 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact357 : ¬(Countable (sp62)) :=
  have _h869 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h870 : Nonempty Prop := condition7
  propLogic50 _ _ _ Shared02.fact382 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact358 : FirstCountableTopology (sp62) :=
  propLogic63 _ _ _ Shared02.fact385 fact61 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact359 : SecondCountableTopology (sp62) :=
  propLogic63 _ _ _ Shared02.fact372 fact60 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact360 : ¬(BaireSpace (sp62)) :=
  have _h877 : Nonempty TopologyByExample.ErdosSpace := condition338
  have _h878 : Nonempty Prop := condition7
  propLogic97 _ _ _ _ _ _ _ Shared02.fact371 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact361 : T0Space (sp62) :=
  propLogic63 _ _ _ Shared02.fact389 fact0 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact362 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic9 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty (sp61) := by
  have h886 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h886
  have h885 : Nonempty (sp61) := inferInstance
  exact h885
private theorem fact364 : ¬(T1Space (sp48)) :=
  have _h887 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h890 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact366 : ¬(T2Space (sp48)) :=
  have _h893 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact367 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic9 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact368 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic9 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact369 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic9 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic9 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic9 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact372 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic9 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact373 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic9 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact374 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic9 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact375 : CompactSpace (sp48) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact376 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic9 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact377 : ¬(PrespectralSpace (sp48)) :=
  propLogic9 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact378 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic11 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic9 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h922 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact381 : ¬(Finite (sp48)) :=
  propLogic9 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact382 : ¬(Countable (sp48)) :=
  propLogic9 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact383 : FirstCountableTopology (sp48) :=
  propLogic11 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact384 : SecondCountableTopology (sp48) :=
  propLogic11 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact385 : ¬(BaireSpace (sp48)) :=
  propLogic9 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact386 : T0Space (sp48) :=
  propLogic11 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact387 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic19 _ _ Shared03.fact781 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact388 : ¬(T1Space (sp54)) :=
  have _h939 : Nonempty TopologyByExample.RealScottSpace := condition136
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h942 : Nonempty TopologyByExample.RealScottSpace := condition136
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact390 : ¬(T2Space (sp54)) :=
  have _h945 : Nonempty TopologyByExample.RealScottSpace := condition136
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact391 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic19 _ _ Shared03.fact770 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic19 _ _ Shared03.fact778 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact393 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic19 _ _ Shared03.fact779 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic19 _ _ Shared02.fact1113 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact395 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic21 _ _ Shared02.fact551 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact396 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic19 _ _ Shared02.fact1115 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact397 : TopologyByExample.CSpace (sp54) :=
  propLogic21 _ _ Shared03.fact766 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic21 _ _ Shared03.fact768 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact399 : CompactSpace (sp54) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact400 : LocallyCompactSpace (sp54) :=
  propLogic21 _ _ Shared03.fact767 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact401 : ¬(PrespectralSpace (sp54)) :=
  propLogic19 _ _ Shared02.fact1114 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact402 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic21 _ _ Shared02.fact536 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic19 _ _ Shared02.fact1123 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h974 : Nonempty TopologyByExample.RealScottSpace := condition136
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact405 : ¬(Finite (sp54)) :=
  propLogic19 _ _ Shared02.fact1121 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact406 : ¬(Countable (sp54)) :=
  propLogic19 _ _ Shared02.fact1112 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact407 : FirstCountableTopology (sp54) :=
  propLogic21 _ _ Shared03.fact773 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact408 : SecondCountableTopology (sp54) :=
  propLogic21 _ _ Shared03.fact772 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact409 : ¬(BaireSpace (sp54)) :=
  propLogic19 _ _ Shared03.fact762 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact410 : T0Space (sp54) :=
  propLogic21 _ _ Shared03.fact777 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact411 : T1Space (ℕ → ℚ) :=
  propLogic21 _ _ Shared02.fact1060 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact412 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact413 : T2Space (ℕ → ℚ) :=
  propLogic21 _ _ Shared03.fact887 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact414 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact415 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact416 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact417 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact418 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact419 : ¬(Subsingleton ℚ) :=
  have _h1007 : Nonempty ℚ := condition110
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact420 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic60 _ _ _ Shared03.fact875 fact419 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact421 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic30 _ _ _ Shared03.fact887 fact420 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact422 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic80 _ _ _ fact421 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact423 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact424 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic30 _ _ _ fact412 fact423 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact425 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared01.fact866 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact426 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact425 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact427 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact428 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact429 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic25 _ _ _ fact417 fact426 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact430 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic19 _ _ Shared01.fact866 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact431 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact432 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact433 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact434 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic21 _ _ Shared01.fact886 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact435 : ¬(Finite (ℕ → ℚ)) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact436 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared01.fact866 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact437 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact438 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic21 _ _ Shared03.fact877 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact439 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic21 _ _ Shared03.fact878 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact440 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic41 _ _ _ _ Shared03.fact875 Shared02.fact1060 fact418 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact441 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic18 _ _ fact440 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition442 : Nonempty (ℕ → ℚ) := by
  have h1050 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1050
private theorem fact443 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1051 : Nonempty (ℕ → ℚ) := condition442
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact444 : T0Space (ℕ → ℚ) :=
  propLogic21 _ _ Shared02.fact1069 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact445 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1180 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact446 : ¬(T1Space (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1183 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact448 : ¬(T2Space (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1185 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1163 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1186 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1179 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact452 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic52 _ _ _ Shared01.fact854 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact453 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact882 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact856 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact855 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact457 : ¬(CompactSpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact458 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact459 : ¬(PrespectralSpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1156 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic52 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact1189 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact463 : ¬(Finite (sp22)) :=
  propLogic52 _ _ _ Shared01.fact878 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact464 : Countable (sp22) :=
  propLogic53 _ _ _ Shared03.fact875 Shared03.fact1162 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact465 : FirstCountableTopology (sp22) :=
  propLogic53 _ _ _ Shared03.fact877 Shared03.fact1165 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact466 : SecondCountableTopology (sp22) :=
  propLogic53 _ _ _ Shared03.fact878 Shared03.fact1176 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact467 : ¬(BaireSpace (sp22)) :=
  propLogic52 _ _ _ Shared02.fact1055 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact468 : T0Space (sp22) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared03.fact1181 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(T1Space (sp33)) :=
  propLogic49 _ _ _ Shared03.fact606 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(T2Space (sp33)) :=
  propLogic49 _ _ _ Shared03.fact608 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : TopologyByExample.DSpace (sp63) :=
  propLogic7 _ _ _ Shared03.fact749 Shared02.fact1061 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact474 : TopologyByExample.DSpace (sp33) :=
  propLogic48 _ _ _ fact473 Shared03.fact595 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic49 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact601 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact585 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact587 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition481 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1129 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1129
private theorem fact482 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1130 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1131 : Nonempty ℚ := condition110
  propLogic40 _ _ _ Shared01.fact875 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact483 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic50 _ _ _ fact482 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(CompactSpace (sp63)) :=
  have _h1136 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1137 : Nonempty ℚ := condition110
  propLogic40 _ _ _ Shared01.fact866 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact485 : ¬(CompactSpace (sp33)) :=
  propLogic50 _ _ _ fact484 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1142 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1143 : Nonempty ℚ := condition110
  propLogic83 _ _ _ Shared02.fact1054 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact487 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic50 _ _ _ fact486 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(PrespectralSpace (sp63)) :=
  have _h1148 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1149 : Nonempty ℚ := condition110
  propLogic40 _ _ _ Shared01.fact867 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact489 : ¬(PrespectralSpace (sp33)) :=
  propLogic50 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h1154 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1155 : Nonempty ℚ := condition110
  propLogic56 _ _ _ _ _ Shared03.fact198 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact491 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic50 _ _ _ fact490 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1160 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1161 : Nonempty ℚ := condition110
  propLogic45 _ _ _ Shared03.fact235 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic50 _ _ _ fact492 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact612 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(Finite (sp33)) :=
  propLogic49 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : Countable (sp63) :=
  propLogic7 _ _ _ Shared03.fact217 Shared03.fact875 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact497 : Countable (sp33) :=
  propLogic48 _ _ _ fact496 Shared03.fact594 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : FirstCountableTopology (sp63) :=
  propLogic7 _ _ _ Shared03.fact751 Shared03.fact877 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact499 : FirstCountableTopology (sp33) :=
  propLogic48 _ _ _ fact498 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : SecondCountableTopology (sp63) :=
  propLogic7 _ _ _ Shared03.fact757 Shared03.fact878 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact501 : SecondCountableTopology (sp33) :=
  propLogic48 _ _ _ fact500 Shared03.fact602 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(BaireSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : T0Space (sp63) :=
  propLogic7 _ _ _ Shared03.fact249 Shared02.fact1069 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact504 : T0Space (sp33) :=
  propLogic48 _ _ _ fact503 Shared03.fact605 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : TopologyByExample.TDSpace (sp45) :=
  propLogic53 _ _ _ Shared02.fact1067 Shared01.fact630 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(T1Space (sp45)) :=
  propLogic51 _ _ _ Shared01.fact632 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact624 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(T2Space (sp45)) :=
  propLogic51 _ _ _ Shared01.fact634 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : TopologyByExample.DSpace (sp45) :=
  propLogic53 _ _ _ Shared02.fact1061 Shared01.fact620 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact635 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact629 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic51 _ _ _ Shared01.fact612 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact627 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact613 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact615 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(CompactSpace (sp45)) :=
  propLogic52 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(PrespectralSpace (sp45)) :=
  propLogic52 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact616 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact626 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact638 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(Finite (sp45)) :=
  propLogic51 _ _ _ Shared01.fact621 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : Countable (sp45) :=
  propLogic53 _ _ _ Shared03.fact875 Shared01.fact619 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : FirstCountableTopology (sp45) :=
  propLogic53 _ _ _ Shared03.fact877 Shared01.fact622 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : SecondCountableTopology (sp45) :=
  propLogic53 _ _ _ Shared03.fact878 Shared01.fact628 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact527 : ¬(BaireSpace (sp45)) :=
  propLogic51 _ _ _ Shared01.fact614 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact528 : T0Space (sp45) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared01.fact631 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact529 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact245 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(T1Space (sp43)) :=
  propLogic51 _ _ _ Shared02.fact973 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic51 _ _ _ Shared02.fact962 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(T2Space (sp43)) :=
  propLogic51 _ _ _ Shared02.fact975 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : TopologyByExample.DSpace (sp43) :=
  propLogic53 _ _ _ Shared02.fact1061 Shared03.fact1171 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic53 _ _ _ Shared01.fact885 Shared02.fact976 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : TopologyByExample.SoberSpace (sp43) :=
  propLogic53 _ _ _ Shared02.fact1065 Shared02.fact969 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic51 _ _ _ Shared03.fact1149 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic52 _ _ _ Shared01.fact882 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic52 _ _ _ Shared01.fact856 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic52 _ _ _ Shared01.fact855 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(CompactSpace (sp43)) :=
  propLogic52 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(PrespectralSpace (sp43)) :=
  propLogic52 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact200 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact236 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic51 _ _ _ Shared02.fact979 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(Finite (sp43)) :=
  propLogic51 _ _ _ Shared02.fact958 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : Countable (sp43) :=
  propLogic53 _ _ _ Shared03.fact875 Shared03.fact218 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : FirstCountableTopology (sp43) :=
  propLogic53 _ _ _ Shared03.fact877 Shared03.fact1164 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : SecondCountableTopology (sp43) :=
  propLogic53 _ _ _ Shared03.fact878 Shared03.fact1175 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(BaireSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact1055 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : T0Space (sp43) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared03.fact250 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : TopologyByExample.TDSpace (sp63) :=
  propLogic7 _ _ _ Shared02.fact929 Shared02.fact1067 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact554 : ¬(T1Space (sp63)) :=
  have _h1285 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1286 : Nonempty ℚ := condition110
  propLogic45 _ _ _ Shared02.fact936 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact555 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1289 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1290 : Nonempty ℚ := condition110
  propLogic54 _ _ _ Shared02.fact996 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact556 : ¬(T2Space (sp63)) :=
  have _h1293 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1294 : Nonempty ℚ := condition110
  propLogic45 _ _ _ Shared02.fact1004 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact557 : TopologyByExample.SoberSpace (sp63) :=
  propLogic7 _ _ _ Shared02.fact968 Shared02.fact1065 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact558 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic2 _ _ fact557 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1301 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1302 : Nonempty ℚ := condition110
  propLogic40 _ _ _ Shared01.fact854 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact560 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1305 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1306 : Nonempty ℚ := condition110
  propLogic44 _ _ _ _ _ Shared01.fact882 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact561 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1309 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1310 : Nonempty ℚ := condition110
  propLogic40 _ _ _ Shared01.fact856 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact562 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1313 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1314 : Nonempty ℚ := condition110
  propLogic40 _ _ _ Shared01.fact855 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact563 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1317 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1318 : Nonempty ℚ := condition110
  propLogic45 _ _ _ Shared02.fact1009 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact564 : ¬(Finite (sp63)) :=
  have _h1321 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1322 : Nonempty ℚ := condition110
  propLogic45 _ _ _ Shared00.fact564 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact565 : ¬(BaireSpace (sp63)) :=
  have _h1325 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  have _h1326 : Nonempty ℚ := condition110
  propLogic55 _ _ _ _ _ _ _ Shared02.fact1055 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact566 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic9 _ _ fact445 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition567 : Nonempty (sp22) := by
  have h1332 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h1332
  have h1331 : Nonempty (sp22) := inferInstance
  exact h1331
private theorem fact568 : ¬(T1Space (sp10)) :=
  have _h1333 : Nonempty (sp22) := condition567
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1336 : Nonempty (sp22) := condition567
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact570 : ¬(T2Space (sp10)) :=
  have _h1339 : Nonempty (sp22) := condition567
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact571 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic9 _ _ fact449 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic9 _ _ fact450 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic9 _ _ fact451 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact574 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic9 _ _ fact452 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic9 _ _ fact453 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic9 _ _ fact454 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic9 _ _ fact455 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact578 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic9 _ _ fact456 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact579 : CompactSpace (sp10) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact580 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic9 _ _ fact458 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact581 : ¬(PrespectralSpace (sp10)) :=
  propLogic9 _ _ fact459 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact582 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic9 _ _ fact460 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic9 _ _ fact461 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1368 : Nonempty (sp22) := condition567
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact585 : ¬(Finite (sp10)) :=
  propLogic9 _ _ fact463 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact586 : Countable (sp10) :=
  propLogic11 _ _ fact464 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact587 : FirstCountableTopology (sp10) :=
  propLogic11 _ _ fact465 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact588 : SecondCountableTopology (sp10) :=
  propLogic11 _ _ fact466 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact589 : ¬(BaireSpace (sp10)) :=
  propLogic9 _ _ fact467 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact590 : T0Space (sp10) :=
  propLogic11 _ _ fact468 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact591 : TopologyByExample.TDSpace (sp49) :=
  propLogic11 _ _ fact553 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact592 : TopologyByExample.TDSpace (sp28) :=
  propLogic47 _ _ _ Shared03.fact569 fact591 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact593 : ¬(T1Space (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1182 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1167 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact595 : ¬(T2Space (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1184 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact596 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic45 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact599 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic9 _ _ fact559 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic40 _ _ _ fact599 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact601 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic9 _ _ fact560 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic40 _ _ _ fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic9 _ _ fact561 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact604 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic40 _ _ _ fact603 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact605 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic9 _ _ fact562 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic40 _ _ _ fact605 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact607 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic9 _ _ fact482 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact608 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic40 _ _ _ fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact609 : CompactSpace (sp49) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact610 : CompactSpace (sp28) :=
  propLogic47 _ _ _ Shared03.fact207 fact609 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact611 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic9 _ _ fact486 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact612 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic40 _ _ _ fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact613 : ¬(PrespectralSpace (sp49)) :=
  propLogic9 _ _ fact488 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact614 : ¬(PrespectralSpace (sp28)) :=
  propLogic40 _ _ _ fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic9 _ _ fact490 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact616 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic40 _ _ _ fact615 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic9 _ _ fact492 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic40 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1188 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact620 : ¬(Finite (sp28)) :=
  propLogic45 _ _ _ Shared03.fact1166 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact621 : Countable (sp49) :=
  propLogic11 _ _ fact496 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact622 : Countable (sp28) :=
  propLogic47 _ _ _ Shared03.fact126 fact621 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact623 : FirstCountableTopology (sp49) :=
  propLogic11 _ _ fact498 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact624 : FirstCountableTopology (sp28) :=
  propLogic47 _ _ _ Shared03.fact556 fact623 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact625 : SecondCountableTopology (sp49) :=
  propLogic11 _ _ fact500 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact626 : SecondCountableTopology (sp28) :=
  propLogic47 _ _ _ Shared03.fact1174 fact625 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact627 : ¬(BaireSpace (sp28)) :=
  propLogic45 _ _ _ Shared03.fact530 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact628 : T0Space (sp49) :=
  propLogic11 _ _ fact503 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact629 : T0Space (sp28) :=
  propLogic47 _ _ _ Shared03.fact177 fact628 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic9 _ _ fact469 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition631 : Nonempty (sp63) := by
  have h1465 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  let : Nonempty TopologyByExample.PosetTwoZeros := h1465
  have h1466 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h1466
  have h1464 : Nonempty (sp63) := inferInstance
  exact h1464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition632 : Nonempty (sp33) := by
  have h1467 : Nonempty (sp63) := condition631
  let : Nonempty (sp63) := h1467
  have h1463 : Nonempty (sp33) := inferInstance
  exact h1463
private theorem fact633 : ¬(T1Space (sp14)) :=
  have _h1468 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1471 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact635 : ¬(T2Space (sp14)) :=
  have _h1474 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact636 : TopologyByExample.DSpace (sp14) :=
  propLogic11 _ _ fact474 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic9 _ _ fact475 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact638 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic9 _ _ fact476 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic9 _ _ fact477 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic9 _ _ fact478 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic9 _ _ fact479 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact642 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic9 _ _ fact480 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact643 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic9 _ _ fact483 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact644 : CompactSpace (sp14) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact645 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic9 _ _ fact487 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact646 : ¬(PrespectralSpace (sp14)) :=
  propLogic9 _ _ fact489 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact647 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic9 _ _ fact491 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact648 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic9 _ _ fact493 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact649 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1503 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact650 : ¬(Finite (sp14)) :=
  propLogic9 _ _ fact495 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact651 : Countable (sp14) :=
  propLogic11 _ _ fact497 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact652 : FirstCountableTopology (sp14) :=
  propLogic11 _ _ fact499 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact653 : SecondCountableTopology (sp14) :=
  propLogic11 _ _ fact501 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact654 : ¬(BaireSpace (sp14)) :=
  propLogic9 _ _ fact502 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact655 : T0Space (sp14) :=
  propLogic11 _ _ fact504 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact656 : TopologyByExample.TDSpace (sp37) :=
  propLogic47 _ _ _ Shared03.fact513 fact591 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact657 : ¬(T1Space (sp49)) :=
  have _h1521 : Nonempty (sp63) := condition631
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact658 : ¬(T1Space (sp37)) :=
  propLogic40 _ _ _ fact657 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact660 : ¬(T2Space (sp37)) :=
  propLogic45 _ _ _ Shared03.fact607 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact661 : TopologyByExample.DSpace (sp49) :=
  propLogic11 _ _ fact473 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact662 : TopologyByExample.DSpace (sp37) :=
  propLogic47 _ _ _ Shared03.fact481 fact661 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact663 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact664 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact483 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact665 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic45 _ _ _ Shared03.fact478 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact666 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact667 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact668 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact484 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact669 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic40 _ _ _ fact607 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact670 : CompactSpace (sp37) :=
  propLogic47 _ _ _ Shared03.fact590 fact609 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact671 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic40 _ _ _ fact611 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact672 : ¬(PrespectralSpace (sp37)) :=
  propLogic40 _ _ _ fact613 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact673 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic40 _ _ _ fact615 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact674 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic40 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact675 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact676 : ¬(Finite (sp37)) :=
  propLogic45 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact677 : Countable (sp37) :=
  propLogic47 _ _ _ Shared03.fact487 fact621 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact678 : FirstCountableTopology (sp37) :=
  propLogic47 _ _ _ Shared03.fact509 fact623 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact679 : SecondCountableTopology (sp37) :=
  propLogic47 _ _ _ Shared03.fact508 fact625 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact680 : ¬(BaireSpace (sp37)) :=
  propLogic45 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact681 : T0Space (sp37) :=
  propLogic47 _ _ _ Shared03.fact519 fact628 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp49)))
private theorem fact682 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic9 _ _ fact529 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition683 : Nonempty (sp43) := by
  have h1574 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h1574
  have h1573 : Nonempty (sp43) := inferInstance
  exact h1573
private theorem fact684 : ¬(T1Space (sp24)) :=
  have _h1575 : Nonempty (sp43) := condition683
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact685 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1578 : Nonempty (sp43) := condition683
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact686 : ¬(T2Space (sp24)) :=
  have _h1581 : Nonempty (sp43) := condition683
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact687 : TopologyByExample.DSpace (sp24) :=
  propLogic11 _ _ fact533 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact688 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic11 _ _ fact534 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact689 : TopologyByExample.SoberSpace (sp24) :=
  propLogic11 _ _ fact535 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact690 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic9 _ _ fact536 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact691 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic9 _ _ fact537 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact692 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic9 _ _ fact538 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact693 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic9 _ _ fact539 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact694 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic9 _ _ fact540 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact695 : CompactSpace (sp24) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact696 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic9 _ _ fact542 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact697 : ¬(PrespectralSpace (sp24)) :=
  propLogic9 _ _ fact543 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact698 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic9 _ _ fact544 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic9 _ _ fact545 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1610 : Nonempty (sp43) := condition683
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact701 : ¬(Finite (sp24)) :=
  propLogic9 _ _ fact547 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact702 : Countable (sp24) :=
  propLogic11 _ _ fact548 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact703 : FirstCountableTopology (sp24) :=
  propLogic11 _ _ fact549 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact704 : SecondCountableTopology (sp24) :=
  propLogic11 _ _ fact550 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact705 : ¬(BaireSpace (sp24)) :=
  propLogic9 _ _ fact551 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact706 : T0Space (sp24) :=
  propLogic11 _ _ fact552 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1625 : Nonempty (sp63) := condition631
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact708 : ¬(T2Space (sp49)) :=
  have _h1628 : Nonempty (sp63) := condition631
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact709 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic11 _ _ fact558 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact710 : TopologyByExample.SoberSpace (sp49) :=
  propLogic11 _ _ fact557 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1635 : Nonempty (sp63) := condition631
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact712 : ¬(Finite (sp49)) :=
  propLogic9 _ _ fact564 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact713 : ¬(BaireSpace (sp49)) :=
  propLogic9 _ _ fact565 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact714 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1267 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact715 : ¬(T1Space (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1269 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1257 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact717 : ¬(T2Space (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1270 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact718 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1254 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1271 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1266 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact721 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic52 _ _ _ Shared01.fact854 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact882 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact856 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact855 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact725 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact726 : ¬(CompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact727 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact728 : ¬(PrespectralSpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact729 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic53 _ _ _ Shared01.fact865 Shared02.fact1249 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic52 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic51 _ _ _ Shared02.fact1272 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact732 : ¬(Finite (sp42)) :=
  propLogic52 _ _ _ Shared01.fact878 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact733 : Countable (sp42) :=
  propLogic53 _ _ _ Shared03.fact875 Shared02.fact1253 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact734 : FirstCountableTopology (sp42) :=
  propLogic53 _ _ _ Shared03.fact877 Shared02.fact1256 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact735 : SecondCountableTopology (sp42) :=
  propLogic53 _ _ _ Shared03.fact878 Shared02.fact1263 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact736 : ¬(BaireSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact1055 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact737 : T0Space (sp42) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared02.fact1268 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact738 : TopologyByExample.TDSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact1067 Shared03.fact569 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : ¬(T1Space (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1182 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1167 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(T2Space (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1184 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1178 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic50 _ _ _ Shared01.fact854 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact882 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact856 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact855 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(CompactSpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic50 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(PrespectralSpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic48 _ _ _ Shared01.fact865 Shared03.fact1194 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic50 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1188 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : ¬(Finite (sp64)) :=
  propLogic49 _ _ _ Shared03.fact1166 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : Countable (sp64) :=
  propLogic48 _ _ _ Shared03.fact875 Shared03.fact126 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : FirstCountableTopology (sp64) :=
  propLogic48 _ _ _ Shared03.fact877 Shared03.fact556 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : SecondCountableTopology (sp64) :=
  propLogic48 _ _ _ Shared03.fact878 Shared03.fact1174 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(BaireSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact530 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : T0Space (sp64) :=
  propLogic48 _ _ _ Shared02.fact1069 Shared03.fact177 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(T1Space (sp53)) :=
  propLogic51 _ _ _ Shared03.fact606 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(T2Space (sp53)) :=
  propLogic51 _ _ _ Shared03.fact608 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : TopologyByExample.DSpace (sp53) :=
  propLogic53 _ _ _ Shared02.fact1061 Shared03.fact595 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic51 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact601 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact585 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact587 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(CompactSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic52 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(PrespectralSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic53 _ _ _ Shared01.fact865 Shared03.fact589 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact612 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(Finite (sp53)) :=
  propLogic51 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : Countable (sp53) :=
  propLogic53 _ _ _ Shared03.fact875 Shared03.fact594 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : FirstCountableTopology (sp53) :=
  propLogic53 _ _ _ Shared03.fact877 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : SecondCountableTopology (sp53) :=
  propLogic53 _ _ _ Shared03.fact878 Shared03.fact602 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(BaireSpace (sp53)) :=
  propLogic51 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : T0Space (sp53) :=
  propLogic53 _ _ _ Shared02.fact1069 Shared03.fact605 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : TopologyByExample.TDSpace (sp56) :=
  propLogic48 _ _ _ Shared02.fact1067 Shared03.fact518 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact787 : ¬(T1Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact521 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact788 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact789 : ¬(T2Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact522 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : TopologyByExample.DSpace (sp56) :=
  propLogic48 _ _ _ Shared02.fact1061 Shared03.fact503 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic49 _ _ _ Shared03.fact479 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact515 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact486 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact493 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic50 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(CompactSpace (sp56)) :=
  propLogic50 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic50 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(PrespectralSpace (sp56)) :=
  propLogic50 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic48 _ _ _ Shared01.fact865 Shared03.fact496 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic50 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact524 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : ¬(Finite (sp56)) :=
  propLogic49 _ _ _ Shared03.fact507 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : Countable (sp56) :=
  propLogic48 _ _ _ Shared03.fact875 Shared03.fact502 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : FirstCountableTopology (sp56) :=
  propLogic48 _ _ _ Shared03.fact877 Shared03.fact510 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : SecondCountableTopology (sp56) :=
  propLogic48 _ _ _ Shared03.fact878 Shared03.fact516 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(BaireSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact492 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : T0Space (sp56) :=
  propLogic48 _ _ _ Shared02.fact1069 Shared03.fact520 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : TopologyByExample.TDSpace (sp67) :=
  propLogic48 _ _ _ Shared02.fact1067 Shared03.fact513 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : T1Space (sp67) :=
  propLogic48 _ _ _ Shared02.fact1060 Shared03.fact480 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(T2Space (sp67)) :=
  propLogic49 _ _ _ Shared03.fact607 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : TopologyByExample.DSpace (sp67) :=
  propLogic48 _ _ _ Shared02.fact1061 Shared03.fact481 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact483 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic49 _ _ _ Shared03.fact478 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact484 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic50 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(CompactSpace (sp67)) :=
  propLogic50 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic50 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(PrespectralSpace (sp67)) :=
  propLogic50 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic48 _ _ _ Shared01.fact865 Shared03.fact495 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic50 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(Finite (sp67)) :=
  propLogic49 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : Countable (sp67) :=
  propLogic48 _ _ _ Shared03.fact875 Shared03.fact487 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : FirstCountableTopology (sp67) :=
  propLogic48 _ _ _ Shared03.fact877 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : SecondCountableTopology (sp67) :=
  propLogic48 _ _ _ Shared03.fact878 Shared03.fact508 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(BaireSpace (sp67)) :=
  propLogic49 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : T0Space (sp67) :=
  propLogic48 _ _ _ Shared02.fact1069 Shared03.fact519 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact835 : ¬(T1Space (sp60)) :=
  propLogic49 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact837 : ¬(T2Space (sp60)) :=
  propLogic49 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact838 : TopologyByExample.DSpace (sp60) :=
  propLogic48 _ _ _ Shared02.fact1061 Shared03.fact405 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact839 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic48 _ _ _ Shared01.fact885 Shared03.fact407 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact840 : TopologyByExample.SoberSpace (sp60) :=
  propLogic48 _ _ _ Shared02.fact1065 Shared03.fact406 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact841 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic49 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact842 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact882 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact843 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact856 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact844 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact855 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact845 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact846 : ¬(CompactSpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact847 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic50 _ _ _ Shared02.fact1054 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact848 : ¬(PrespectralSpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact849 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic48 _ _ _ Shared01.fact865 Shared03.fact91 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic50 _ _ _ Shared01.fact880 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact852 : ¬(Finite (sp60)) :=
  propLogic49 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact853 : Countable (sp60) :=
  propLogic48 _ _ _ Shared03.fact875 Shared03.fact123 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact854 : FirstCountableTopology (sp60) :=
  propLogic48 _ _ _ Shared03.fact877 Shared03.fact411 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact855 : SecondCountableTopology (sp60) :=
  propLogic48 _ _ _ Shared03.fact878 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact856 : ¬(BaireSpace (sp60)) :=
  propLogic50 _ _ _ Shared02.fact1055 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact857 : T0Space (sp60) :=
  propLogic48 _ _ _ Shared02.fact1069 Shared03.fact72 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact858 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact859 : ¬(T1Space (sp25)) :=
  propLogic50 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact860 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact861 : ¬(T2Space (sp25)) :=
  propLogic50 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact862 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic45 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact863 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic49 _ _ _ fact862 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact864 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic49 _ _ _ fact864 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact867 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic49 _ _ _ fact866 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic50 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact869 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic19 _ _ Shared01.fact882 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact870 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic40 _ _ _ fact869 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact871 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic49 _ _ _ fact870 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact872 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic40 _ _ _ fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact873 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic49 _ _ _ fact872 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact874 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic40 _ _ _ fact79 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact875 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic49 _ _ _ fact874 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact876 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic40 _ _ _ fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact877 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic49 _ _ _ fact876 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact878 : CompactSpace (sp51) :=
  propLogic47 _ _ _ Shared03.fact207 fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact879 : CompactSpace (sp25) :=
  propLogic48 _ _ _ Shared03.fact204 fact878 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact880 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic40 _ _ _ fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact881 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic49 _ _ _ fact880 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact882 : ¬(PrespectralSpace (sp51)) :=
  propLogic40 _ _ _ fact87 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact883 : ¬(PrespectralSpace (sp25)) :=
  propLogic49 _ _ _ fact882 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic47 _ _ _ Shared03.fact1194 fact89 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact885 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic48 _ _ _ Shared03.fact91 fact884 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic40 _ _ _ fact91 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic49 _ _ _ fact886 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact889 : ¬(Finite (sp25)) :=
  propLogic50 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact890 : Countable (sp66) :=
  propLogic21 _ _ Shared03.fact875 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact891 : Countable (sp51) :=
  propLogic47 _ _ _ Shared03.fact126 fact890 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact892 : Countable (sp25) :=
  propLogic48 _ _ _ Shared03.fact123 fact891 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact893 : FirstCountableTopology (sp51) :=
  propLogic47 _ _ _ Shared03.fact556 fact96 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact894 : FirstCountableTopology (sp25) :=
  propLogic48 _ _ _ Shared03.fact411 fact893 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact895 : SecondCountableTopology (sp66) :=
  propLogic21 _ _ Shared03.fact878 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact896 : SecondCountableTopology (sp51) :=
  propLogic47 _ _ _ Shared03.fact1174 fact895 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact897 : SecondCountableTopology (sp25) :=
  propLogic48 _ _ _ Shared03.fact410 fact896 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact898 : ¬(BaireSpace (sp51)) :=
  propLogic45 _ _ _ Shared03.fact530 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact899 : ¬(BaireSpace (sp25)) :=
  propLogic49 _ _ _ fact898 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact900 : T0Space (sp51) :=
  propLogic47 _ _ _ Shared03.fact177 fact101 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact901 : T0Space (sp25) :=
  propLogic48 _ _ _ Shared03.fact72 fact900 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact902 : TopologyByExample.TDSpace (sp51) :=
  propLogic47 _ _ _ Shared03.fact569 fact66 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact903 : ¬(T1Space (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1182 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1167 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact905 : ¬(T2Space (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1184 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact906 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic40 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact907 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1188 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact908 : ¬(Finite (sp51)) :=
  propLogic45 _ _ _ Shared03.fact1166 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact909 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact910 : ¬(T1Space (sp36)) :=
  propLogic51 _ _ _ Shared03.fact606 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact912 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ Shared03.fact608 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact913 : TopologyByExample.DSpace (sp66) :=
  propLogic21 _ _ Shared02.fact1061 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact914 : TopologyByExample.DSpace (sp36) :=
  propLogic53 _ _ _ fact913 Shared03.fact595 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact915 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact916 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact917 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic51 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact918 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact601 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact919 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact585 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact920 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact587 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact921 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic52 _ _ _ fact81 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact922 : CompactSpace (sp36) :=
  propLogic53 _ _ _ fact83 Shared03.fact591 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact923 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic52 _ _ _ fact85 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact924 : ¬(PrespectralSpace (sp36)) :=
  propLogic52 _ _ _ fact87 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact925 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic53 _ _ _ fact89 Shared03.fact589 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact926 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic52 _ _ _ fact91 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact612 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact928 : ¬(Finite (sp36)) :=
  propLogic51 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact929 : Countable (sp36) :=
  propLogic53 _ _ _ fact890 Shared03.fact594 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : FirstCountableTopology (sp36) :=
  propLogic53 _ _ _ fact96 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : SecondCountableTopology (sp36) :=
  propLogic53 _ _ _ fact895 Shared03.fact602 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : ¬(BaireSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : T0Space (sp36) :=
  propLogic53 _ _ _ fact101 Shared03.fact605 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : TopologyByExample.TDSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact513 fact66 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact935 : ¬(T1Space (sp66)) :=
  have _h2085 : Nonempty ℚ := condition110
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact936 : ¬(T1Space (sp58)) :=
  propLogic40 _ _ _ fact935 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact937 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact938 : ¬(T2Space (sp58)) :=
  propLogic45 _ _ _ Shared03.fact607 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact939 : TopologyByExample.DSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact481 fact913 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact940 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact941 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact483 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact942 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic45 _ _ _ Shared03.fact478 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact943 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact944 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact945 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact484 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact946 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic40 _ _ _ fact81 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact947 : CompactSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact590 fact83 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact948 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic40 _ _ _ fact85 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact949 : ¬(PrespectralSpace (sp58)) :=
  propLogic40 _ _ _ fact87 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact950 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact495 fact89 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact951 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic40 _ _ _ fact91 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact952 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact953 : ¬(Finite (sp58)) :=
  propLogic45 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact954 : Countable (sp58) :=
  propLogic47 _ _ _ Shared03.fact487 fact890 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact955 : FirstCountableTopology (sp58) :=
  propLogic47 _ _ _ Shared03.fact509 fact96 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact956 : SecondCountableTopology (sp58) :=
  propLogic47 _ _ _ Shared03.fact508 fact895 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact957 : ¬(BaireSpace (sp58)) :=
  propLogic45 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact958 : T0Space (sp58) :=
  propLogic47 _ _ _ Shared03.fact519 fact101 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp66)))
private theorem fact959 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic45 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact960 : ¬(T1Space (sp47)) :=
  propLogic45 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic45 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact962 : ¬(T2Space (sp47)) :=
  propLogic45 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact963 : TopologyByExample.DSpace (sp47) :=
  propLogic47 _ _ _ Shared03.fact405 fact913 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact964 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic21 _ _ Shared01.fact885 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact965 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic47 _ _ _ Shared03.fact407 fact964 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact966 : TopologyByExample.SoberSpace (sp66) :=
  propLogic21 _ _ Shared02.fact1065 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact967 : TopologyByExample.SoberSpace (sp47) :=
  propLogic47 _ _ _ Shared03.fact406 fact966 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact968 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic45 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact969 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic40 _ _ _ fact869 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact970 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic40 _ _ _ fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact971 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic40 _ _ _ fact79 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact972 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic40 _ _ _ fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact973 : CompactSpace (sp47) :=
  propLogic47 _ _ _ Shared03.fact204 fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact974 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic40 _ _ _ fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact975 : ¬(PrespectralSpace (sp47)) :=
  propLogic40 _ _ _ fact87 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact976 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic47 _ _ _ Shared03.fact91 fact89 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact977 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic40 _ _ _ fact91 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact978 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic45 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact979 : ¬(Finite (sp47)) :=
  propLogic45 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact980 : Countable (sp47) :=
  propLogic47 _ _ _ Shared03.fact123 fact890 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact981 : FirstCountableTopology (sp47) :=
  propLogic47 _ _ _ Shared03.fact411 fact96 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact982 : SecondCountableTopology (sp47) :=
  propLogic47 _ _ _ Shared03.fact410 fact895 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact983 : ¬(BaireSpace (sp47)) :=
  propLogic40 _ _ _ fact99 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact984 : T0Space (sp47) :=
  propLogic47 _ _ _ Shared03.fact72 fact101 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2185 : Nonempty ℚ := condition110
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact986 : ¬(T2Space (sp66)) :=
  have _h2188 : Nonempty ℚ := condition110
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2191 : Nonempty ℚ := condition110
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact988 : ¬(Finite (sp66)) :=
  propLogic19 _ _ Shared01.fact878 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic9 _ _ fact129 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact990 : ¬(T1Space (sp18)) :=
  have _h2198 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact991 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2201 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact992 : ¬(T2Space (sp18)) :=
  have _h2204 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact993 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic9 _ _ fact133 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic9 _ _ fact134 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic9 _ _ fact135 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic8 _ _ fact139 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic90 _ _ _ fact141 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic9 _ _ fact143 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic9 _ _ fact145 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1000 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic9 _ _ fact146 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1001 : ¬(CompactSpace (sp18)) :=
  propLogic9 _ _ fact148 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1002 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic9 _ _ fact149 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1003 : ¬(PrespectralSpace (sp18)) :=
  propLogic9 _ _ fact151 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1004 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic9 _ _ fact152 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic9 _ _ fact154 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2233 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1007 : ¬(Finite (sp18)) :=
  propLogic9 _ _ fact158 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1008 : ¬(Countable (sp18)) :=
  propLogic9 _ _ fact160 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1009 : FirstCountableTopology (sp18) :=
  propLogic11 _ _ fact161 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1010 : SecondCountableTopology (sp18) :=
  propLogic11 _ _ fact163 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1011 : BaireSpace (sp18) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1012 : T0Space (sp18) :=
  propLogic11 _ _ fact165 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1013 : TopologyByExample.TDSpace (sp31) :=
  propLogic11 _ _ fact190 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1014 : Nonempty (sp50) := by
  have h2251 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h2251
  have h2250 : Nonempty (sp50) := inferInstance
  exact h2250
private theorem fact1015 : ¬(T1Space (sp31)) :=
  have _h2252 : Nonempty (sp50) := condition1014
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2255 : Nonempty (sp50) := condition1014
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1017 : ¬(T2Space (sp31)) :=
  have _h2258 : Nonempty (sp50) := condition1014
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1018 : TopologyByExample.DSpace (sp31) :=
  propLogic11 _ _ fact194 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic9 _ _ fact195 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic9 _ _ fact196 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic8 _ _ fact197 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1022 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic90 _ _ _ fact198 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic9 _ _ fact199 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic9 _ _ fact200 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1025 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic9 _ _ fact201 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1026 : ¬(CompactSpace (sp31)) :=
  propLogic9 _ _ fact202 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1027 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic9 _ _ fact203 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1028 : ¬(PrespectralSpace (sp31)) :=
  propLogic9 _ _ fact204 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1029 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic9 _ _ fact205 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic9 _ _ fact206 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2287 : Nonempty (sp50) := condition1014
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1032 : ¬(Finite (sp31)) :=
  propLogic9 _ _ fact208 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1033 : ¬(Countable (sp31)) :=
  propLogic9 _ _ fact209 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1034 : FirstCountableTopology (sp31) :=
  propLogic11 _ _ fact210 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1035 : SecondCountableTopology (sp31) :=
  propLogic11 _ _ fact211 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1036 : BaireSpace (sp31) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1037 : T0Space (sp31) :=
  propLogic11 _ _ fact213 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1038 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic19 _ _ fact214 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1039 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic19 _ _ fact219 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1040 : ¬(T1Space (sp9)) :=
  propLogic3 _ _ fact1039 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp9)))
private theorem fact1041 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic19 _ _ fact230 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic3 _ _ fact1041 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1043 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1044 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2316 : Nonempty (sp41) := condition215
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1045 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic18 _ _ fact1044 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1046 : ¬(T2Space (sp9)) :=
  propLogic15 _ _ _ fact1043 fact1045 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1047 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic19 _ _ fact220 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1048 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic19 _ _ fact221 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1049 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic18 _ _ fact222 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic98 _ _ _ fact223 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1051 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic19 _ _ fact224 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic19 _ _ fact225 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1053 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic19 _ _ fact226 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1054 : CompactSpace (sp9) :=
  propLogic21 _ _ fact227 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1055 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic19 _ _ fact228 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1056 : ¬(PrespectralSpace (sp9)) :=
  propLogic19 _ _ fact229 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic19 _ _ fact231 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1058 : PreconnectedSpace (sp9) :=
  propLogic1 _ _ fact1043 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1059 : ¬(IndiscreteTopology (sp9)) :=
  propLogic0 _ _ fact1057 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp9)))
private theorem fact1060 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic34 _ _ _ fact1058 fact1059 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp9)))
private theorem fact1061 : ¬(Finite (sp9)) :=
  propLogic19 _ _ fact233 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1062 : ¬(Countable (sp9)) :=
  propLogic19 _ _ fact234 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1063 : FirstCountableTopology (sp9) :=
  propLogic21 _ _ fact235 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1064 : SecondCountableTopology (sp9) :=
  propLogic21 _ _ fact236 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1065 : BaireSpace (sp9) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1066 : T0Space (sp9) :=
  propLogic21 _ _ fact238 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1067 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic9 _ _ Shared03.fact782 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1068 : ¬(T1Space (sp23)) :=
  have _h2363 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2366 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1070 : ¬(T2Space (sp23)) :=
  have _h2369 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1071 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic9 _ _ Shared03.fact771 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1072 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic9 _ _ Shared03.fact787 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1073 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic9 _ _ Shared03.fact780 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1074 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic8 _ _ fact138 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1075 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic90 _ _ _ fact140 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1076 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic9 _ _ fact142 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1077 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic9 _ _ fact144 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1078 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic11 _ _ Shared03.fact769 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1079 : ¬(CompactSpace (sp23)) :=
  propLogic9 _ _ fact147 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1080 : LocallyCompactSpace (sp23) :=
  propLogic11 _ _ Shared03.fact776 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1081 : ¬(PrespectralSpace (sp23)) :=
  propLogic9 _ _ fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1082 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic9 _ _ Shared03.fact765 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic9 _ _ fact153 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2398 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1085 : ¬(Finite (sp23)) :=
  propLogic9 _ _ fact157 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1086 : ¬(Countable (sp23)) :=
  propLogic9 _ _ fact159 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1087 : FirstCountableTopology (sp23) :=
  propLogic11 _ _ Shared03.fact774 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1088 : SecondCountableTopology (sp23) :=
  propLogic11 _ _ fact162 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1089 : BaireSpace (sp23) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1090 : T0Space (sp23) :=
  propLogic11 _ _ Shared03.fact783 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1091 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic19 _ _ fact263 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1092 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic19 _ _ fact268 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1093 : ¬(T1Space (sp12)) :=
  propLogic3 _ _ fact1092 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1094 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic19 _ _ fact279 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic3 _ _ fact1094 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact1096 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1097 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have _h2427 : Nonempty (sp44) := condition264
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1098 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic18 _ _ fact1097 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1099 : ¬(T2Space (sp12)) :=
  propLogic15 _ _ _ fact1096 fact1098 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1100 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic19 _ _ fact269 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1101 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic19 _ _ fact270 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1102 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ fact271 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1103 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic98 _ _ _ fact272 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1104 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic19 _ _ fact273 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1105 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic19 _ _ fact274 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1106 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic21 _ _ fact275 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1107 : CompactSpace (sp12) :=
  propLogic21 _ _ fact276 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1108 : LocallyCompactSpace (sp12) :=
  propLogic21 _ _ fact277 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1109 : ¬(PrespectralSpace (sp12)) :=
  propLogic19 _ _ fact278 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic19 _ _ fact280 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic15 _ _ _ fact1108 fact1109 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp12)))
private theorem fact1112 : ¬(Finite (sp12)) :=
  propLogic19 _ _ fact282 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1113 : ¬(Countable (sp12)) :=
  propLogic19 _ _ fact283 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1114 : FirstCountableTopology (sp12) :=
  propLogic21 _ _ fact284 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1115 : SecondCountableTopology (sp12) :=
  propLogic21 _ _ fact285 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1116 : BaireSpace (sp12) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1117 : T0Space (sp12) :=
  propLogic21 _ _ fact287 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1118 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic9 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1119 : ¬(T1Space (sp46)) :=
  have _h2470 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1120 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2473 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1121 : ¬(T2Space (sp46)) :=
  have _h2476 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1122 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic9 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1123 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic9 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1124 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic9 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1125 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic8 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1126 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic90 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1127 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic9 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic9 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1129 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic9 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1130 : ¬(CompactSpace (sp46)) :=
  propLogic9 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1131 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic9 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1132 : ¬(PrespectralSpace (sp46)) :=
  propLogic9 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1133 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic11 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1134 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic9 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1135 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2505 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1136 : ¬(Finite (sp46)) :=
  propLogic9 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1137 : ¬(Countable (sp46)) :=
  propLogic9 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1138 : FirstCountableTopology (sp46) :=
  propLogic11 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1139 : SecondCountableTopology (sp46) :=
  propLogic11 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1140 : BaireSpace (sp46) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1141 : T0Space (sp46) :=
  propLogic11 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1142 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic19 _ _ fact362 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1143 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic19 _ _ fact367 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1144 : ¬(T1Space (sp30)) :=
  propLogic3 _ _ fact1143 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp30)))
private theorem fact1145 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic19 _ _ fact368 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic0 _ _ fact1145 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1147 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h2534 : Nonempty (sp61) := condition363
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1149 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic18 _ _ fact1148 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1150 : ¬(T2Space (sp30)) :=
  propLogic15 _ _ _ fact1147 fact1149 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic19 _ _ fact369 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic18 _ _ fact370 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic98 _ _ _ fact371 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ fact372 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic19 _ _ fact373 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1156 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic19 _ _ fact374 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1157 : CompactSpace (sp30) :=
  propLogic21 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1158 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic19 _ _ fact376 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1159 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ fact377 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1160 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic21 _ _ fact378 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ fact379 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1162 : PreconnectedSpace (sp30) :=
  propLogic1 _ _ fact1147 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp30)))
private theorem fact1163 : ¬(IndiscreteTopology (sp30)) :=
  propLogic0 _ _ fact1161 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp30)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic34 _ _ _ fact1162 fact1163 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp30)))
private theorem fact1165 : ¬(Finite (sp30)) :=
  propLogic19 _ _ fact381 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1166 : ¬(Countable (sp30)) :=
  propLogic19 _ _ fact382 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1167 : FirstCountableTopology (sp30) :=
  propLogic21 _ _ fact383 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1168 : SecondCountableTopology (sp30) :=
  propLogic21 _ _ fact384 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1169 : BaireSpace (sp30) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1170 : T0Space (sp30) :=
  propLogic21 _ _ fact386 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic9 _ _ fact469 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1172 : ¬(T1Space (sp13)) :=
  have _h2581 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2584 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1174 : ¬(T2Space (sp13)) :=
  have _h2587 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1175 : TopologyByExample.DSpace (sp13) :=
  propLogic11 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1176 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic9 _ _ fact475 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1177 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic9 _ _ fact476 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic8 _ _ fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic90 _ _ _ fact478 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic9 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic9 _ _ fact480 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1182 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic9 _ _ fact483 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1183 : ¬(CompactSpace (sp13)) :=
  propLogic9 _ _ fact485 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1184 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic9 _ _ fact487 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1185 : ¬(PrespectralSpace (sp13)) :=
  propLogic9 _ _ fact489 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1186 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic9 _ _ fact491 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic9 _ _ fact493 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2616 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1189 : ¬(Finite (sp13)) :=
  propLogic9 _ _ fact495 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1190 : Countable (sp13) :=
  propLogic11 _ _ fact497 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1191 : FirstCountableTopology (sp13) :=
  propLogic11 _ _ fact499 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1192 : SecondCountableTopology (sp13) :=
  propLogic11 _ _ fact501 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1193 : BaireSpace (sp13) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1194 : T0Space (sp13) :=
  propLogic11 _ _ fact504 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1195 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic19 _ _ fact630 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1196 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1195 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic19 _ _ fact647 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic3 _ _ fact1197 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1199 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1200 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2643 : Nonempty (sp33) := condition632
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact1201 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic18 _ _ fact1200 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1202 : ¬(T2Space (sp4)) :=
  propLogic15 _ _ _ fact1199 fact1201 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1203 : TopologyByExample.DSpace (sp4) :=
  propLogic21 _ _ fact636 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1204 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic19 _ _ fact637 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1205 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic19 _ _ fact638 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1206 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic18 _ _ fact639 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1207 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact640 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1208 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic19 _ _ fact641 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1209 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic19 _ _ fact642 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1210 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic19 _ _ fact643 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1211 : CompactSpace (sp4) :=
  propLogic21 _ _ fact644 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1212 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic19 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1213 : ¬(PrespectralSpace (sp4)) :=
  propLogic19 _ _ fact646 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1214 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic19 _ _ fact648 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1215 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1199 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1216 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1214 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1217 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic34 _ _ _ fact1215 fact1216 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1218 : ¬(Finite (sp4)) :=
  propLogic19 _ _ fact650 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1219 : Countable (sp4) :=
  propLogic21 _ _ fact651 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1220 : FirstCountableTopology (sp4) :=
  propLogic21 _ _ fact652 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1221 : SecondCountableTopology (sp4) :=
  propLogic21 _ _ fact653 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1222 : BaireSpace (sp4) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1223 : T0Space (sp4) :=
  propLogic21 _ _ fact655 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1224 : TopologyByExample.TDSpace (sp17) :=
  propLogic11 _ _ fact656 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1225 : Nonempty (CofiniteTopology ℕ) := by
  have h2694 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2694
  have h2693 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2694
    exact (inferInstance))
  exact h2693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1226 : Nonempty (sp37) := by
  have h2695 : Nonempty (CofiniteTopology ℕ) := condition1225
  let : Nonempty (CofiniteTopology ℕ) := h2695
  have h2692 : Nonempty (sp37) := inferInstance
  exact h2692
private theorem fact1227 : ¬(T1Space (sp17)) :=
  have _h2696 : Nonempty (sp37) := condition1226
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1228 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2699 : Nonempty (sp37) := condition1226
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1229 : ¬(T2Space (sp17)) :=
  have _h2702 : Nonempty (sp37) := condition1226
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1230 : TopologyByExample.DSpace (sp17) :=
  propLogic11 _ _ fact662 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1231 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic9 _ _ fact663 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1232 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic9 _ _ fact664 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1233 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic8 _ _ fact665 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1234 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic90 _ _ _ fact666 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1235 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic9 _ _ fact667 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1236 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic9 _ _ fact668 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1237 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic9 _ _ fact669 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1238 : CompactSpace (sp17) :=
  propLogic11 _ _ fact670 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1239 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic9 _ _ fact671 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1240 : ¬(PrespectralSpace (sp17)) :=
  propLogic9 _ _ fact672 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1241 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic9 _ _ fact673 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic9 _ _ fact674 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2731 : Nonempty (sp37) := condition1226
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1244 : ¬(Finite (sp17)) :=
  propLogic9 _ _ fact676 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1245 : Countable (sp17) :=
  propLogic11 _ _ fact677 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1246 : FirstCountableTopology (sp17) :=
  propLogic11 _ _ fact678 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1247 : SecondCountableTopology (sp17) :=
  propLogic11 _ _ fact679 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1248 : BaireSpace (sp17) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1249 : T0Space (sp17) :=
  propLogic11 _ _ fact681 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1250 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic9 _ _ fact762 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1251 : Nonempty (sp53) := by
  have h2749 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h2749
  have h2748 : Nonempty (sp53) := inferInstance
  exact h2748
private theorem fact1252 : ¬(T1Space (sp35)) :=
  have _h2750 : Nonempty (sp53) := condition1251
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2753 : Nonempty (sp53) := condition1251
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1254 : ¬(T2Space (sp35)) :=
  have _h2756 : Nonempty (sp53) := condition1251
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1255 : TopologyByExample.DSpace (sp35) :=
  propLogic11 _ _ fact766 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1256 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic9 _ _ fact767 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1257 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic9 _ _ fact768 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1258 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic8 _ _ fact769 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1259 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic90 _ _ _ fact770 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic9 _ _ fact771 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1261 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic9 _ _ fact772 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1262 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic9 _ _ fact773 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1263 : ¬(CompactSpace (sp35)) :=
  propLogic9 _ _ fact774 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1264 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic9 _ _ fact775 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1265 : ¬(PrespectralSpace (sp35)) :=
  propLogic9 _ _ fact776 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1266 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic11 _ _ fact777 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic9 _ _ fact778 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1268 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2785 : Nonempty (sp53) := condition1251
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1269 : ¬(Finite (sp35)) :=
  propLogic9 _ _ fact780 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1270 : Countable (sp35) :=
  propLogic11 _ _ fact781 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1271 : FirstCountableTopology (sp35) :=
  propLogic11 _ _ fact782 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1272 : SecondCountableTopology (sp35) :=
  propLogic11 _ _ fact783 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1273 : BaireSpace (sp35) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1274 : T0Space (sp35) :=
  propLogic11 _ _ fact785 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1275 : TopologyByExample.TDSpace (sp55) :=
  propLogic11 _ _ fact810 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1276 : Nonempty (sp67) := by
  have h2803 : Nonempty ℚ := condition110
  let : Nonempty ℚ := h2803
  have h2802 : Nonempty (sp67) := inferInstance
  exact h2802
private theorem fact1277 : ¬(T1Space (sp55)) :=
  have _h2804 : Nonempty (sp67) := condition1276
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1278 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2807 : Nonempty (sp67) := condition1276
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1279 : ¬(T2Space (sp55)) :=
  have _h2810 : Nonempty (sp67) := condition1276
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1280 : TopologyByExample.DSpace (sp55) :=
  propLogic11 _ _ fact814 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1281 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic9 _ _ fact815 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1282 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic9 _ _ fact816 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic8 _ _ fact817 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1284 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic90 _ _ _ fact818 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1285 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic9 _ _ fact819 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1286 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic9 _ _ fact820 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1287 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic9 _ _ fact821 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1288 : ¬(CompactSpace (sp55)) :=
  propLogic9 _ _ fact822 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1289 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic9 _ _ fact823 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1290 : ¬(PrespectralSpace (sp55)) :=
  propLogic9 _ _ fact824 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1291 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic11 _ _ fact825 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic9 _ _ fact826 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2839 : Nonempty (sp67) := condition1276
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1294 : ¬(Finite (sp55)) :=
  propLogic9 _ _ fact828 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1295 : Countable (sp55) :=
  propLogic11 _ _ fact829 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1296 : FirstCountableTopology (sp55) :=
  propLogic11 _ _ fact830 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1297 : SecondCountableTopology (sp55) :=
  propLogic11 _ _ fact831 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1298 : BaireSpace (sp55) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1299 : T0Space (sp55) :=
  propLogic11 _ _ fact833 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1300 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic9 _ _ fact909 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1301 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2859 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2859
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1302 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2858 : Nonempty (CofiniteTopology ℕ) := condition1225
  let : Nonempty (CofiniteTopology ℕ) := h2858
  have h2860 : Nonempty TopologyByExample.NatTopScottSpace := condition1301
  let : Nonempty TopologyByExample.NatTopScottSpace := h2860
  have h2857 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1303 : Nonempty (sp36) := by
  have h2861 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1302
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2861
  have h2856 : Nonempty (sp36) := inferInstance
  exact h2856
private theorem fact1304 : ¬(T1Space (sp16)) :=
  have _h2862 : Nonempty (sp36) := condition1303
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1305 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2865 : Nonempty (sp36) := condition1303
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1306 : ¬(T2Space (sp16)) :=
  have _h2868 : Nonempty (sp36) := condition1303
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1307 : TopologyByExample.DSpace (sp16) :=
  propLogic11 _ _ fact914 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1308 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic9 _ _ fact915 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1309 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic9 _ _ fact916 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1310 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic8 _ _ fact917 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1311 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic90 _ _ _ fact918 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1312 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic9 _ _ fact919 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1313 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic9 _ _ fact920 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1314 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic9 _ _ fact921 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1315 : CompactSpace (sp16) :=
  propLogic11 _ _ fact922 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1316 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic9 _ _ fact923 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1317 : ¬(PrespectralSpace (sp16)) :=
  propLogic9 _ _ fact924 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1318 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic11 _ _ fact925 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1319 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic9 _ _ fact926 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1320 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2897 : Nonempty (sp36) := condition1303
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1321 : ¬(Finite (sp16)) :=
  propLogic9 _ _ fact928 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1322 : Countable (sp16) :=
  propLogic11 _ _ fact929 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1323 : FirstCountableTopology (sp16) :=
  propLogic11 _ _ fact930 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1324 : SecondCountableTopology (sp16) :=
  propLogic11 _ _ fact931 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1325 : BaireSpace (sp16) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1326 : T0Space (sp16) :=
  propLogic11 _ _ fact933 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1327 : TopologyByExample.TDSpace (sp38) :=
  propLogic11 _ _ fact934 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1328 : Nonempty (sp58) := by
  have h2915 : Nonempty (CofiniteTopology ℕ) := condition1225
  let : Nonempty (CofiniteTopology ℕ) := h2915
  have h2914 : Nonempty (sp58) := inferInstance
  exact h2914
private theorem fact1329 : ¬(T1Space (sp38)) :=
  have _h2916 : Nonempty (sp58) := condition1328
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1330 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2919 : Nonempty (sp58) := condition1328
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1331 : ¬(T2Space (sp38)) :=
  have _h2922 : Nonempty (sp58) := condition1328
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1332 : TopologyByExample.DSpace (sp38) :=
  propLogic11 _ _ fact939 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1333 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic9 _ _ fact940 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1334 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic9 _ _ fact941 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic8 _ _ fact942 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1336 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic90 _ _ _ fact943 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1337 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic9 _ _ fact944 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1338 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic9 _ _ fact945 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1339 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic9 _ _ fact946 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1340 : CompactSpace (sp38) :=
  propLogic11 _ _ fact947 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1341 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic9 _ _ fact948 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1342 : ¬(PrespectralSpace (sp38)) :=
  propLogic9 _ _ fact949 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1343 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic11 _ _ fact950 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1344 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic9 _ _ fact951 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1345 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2951 : Nonempty (sp58) := condition1328
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1346 : ¬(Finite (sp38)) :=
  propLogic9 _ _ fact953 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1347 : Countable (sp38) :=
  propLogic11 _ _ fact954 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1348 : FirstCountableTopology (sp38) :=
  propLogic11 _ _ fact955 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1349 : SecondCountableTopology (sp38) :=
  propLogic11 _ _ fact956 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1350 : BaireSpace (sp38) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1351 : T0Space (sp38) :=
  propLogic11 _ _ fact958 («conditional_rule.closed-extension-t0» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1352 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h2967 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h2967
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1353 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2970 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2971 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2970
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2971
  have h2969 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2970
    let h_nonempty := h2971
    exact (inferInstance))
  exact h2969
private theorem fact1354 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2968 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h2972 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic49 _ _ _ Shared03.fact871 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1355 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2975 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2975
  have h2976 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2976
  have h2974 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2974
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1356 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2978
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp15)) :=
  have _h2977 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h2979 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1354 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1358 : ¬(T1Space (sp15)) :=
  have _h2982 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h2983 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact206 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2986 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h2987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic83 _ _ _ Shared01.fact200 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1360 : ¬(T2Space (sp15)) :=
  have _h2990 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h2991 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact207 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1361 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2995 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h2996 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic49 _ _ _ Shared03.fact859 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1362 : ¬(TopologyByExample.DSpace (sp15)) :=
  have _h2998 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h2999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1361 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3003 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3004 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic65 _ _ _ _ _ Shared03.fact165 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  have _h3006 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic46 _ _ _ _ _ fact1363 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3011 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3012 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic50 _ _ _ Shared03.fact166 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1366 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  have _h3014 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3015 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1365 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1367 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3019 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3020 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic50 _ _ _ Shared03.fact189 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp15)) :=
  have _h3022 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3023 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1367 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3027 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3028 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic65 _ _ _ _ _ Shared03.fact155 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  have _h3030 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3031 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic46 _ _ _ _ _ fact1369 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3035 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3036 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic50 _ _ _ Shared03.fact78 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1372 : ¬(TopologyByExample.BSpace (sp15)) :=
  have _h3038 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3039 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1371 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3043 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3044 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic50 _ _ _ Shared03.fact77 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp15)) :=
  have _h3046 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1373 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ Shared03.fact115 Shared03.fact857 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1376 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic7 _ _ _ fact1375 Shared03.fact1117 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1377 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ Shared03.fact206 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1378 : CompactSpace (sp15) :=
  propLogic7 _ _ _ fact1377 Shared02.fact647 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1379 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ Shared03.fact114 Shared03.fact856 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1380 : LocallyCompactSpace (sp15) :=
  propLogic7 _ _ _ fact1379 Shared03.fact1116 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1381 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3063 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3064 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic49 _ _ _ Shared03.fact850 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1382 : ¬(PrespectralSpace (sp15)) :=
  have _h3066 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3067 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1381 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1383 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  have _h3070 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3071 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic43 _ _ _ _ _ Shared03.fact1106 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  have _h3074 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3075 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact201 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3078 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3079 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact210 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1386 : ¬(Finite (sp15)) :=
  have _h3082 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3083 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact198 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1387 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ Shared03.fact125 Shared03.fact858 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1388 : Countable (sp15) :=
  propLogic7 _ _ _ fact1387 Shared03.fact1121 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1389 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3091 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic18 _ _ Shared03.fact139 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1390 : ¬(FirstCountableTopology (sp15)) :=
  have _h3093 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic18 _ _ fact1389 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1391 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3097 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic18 _ _ Shared03.fact160 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1392 : ¬(SecondCountableTopology (sp15)) :=
  have _h3099 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic18 _ _ fact1391 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1393 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3103 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1352
  have _h3104 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic97 _ _ _ _ _ _ _ Shared02.fact899 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1394 : ¬(BaireSpace (sp15)) :=
  have _h3106 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1355
  have _h3107 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic42 _ _ _ _ _ _ _ fact1393 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1395 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ Shared03.fact176 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1396 : T0Space (sp15) :=
  propLogic7 _ _ _ fact1395 Shared03.fact1143 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3115 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3116 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic40 _ _ _ Shared03.fact871 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1398 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3119 : Nonempty (CofiniteTopology ℕ) := condition1225
  let : Nonempty (CofiniteTopology ℕ) := h3119
  have h3120 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3120
  have h3118 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3118
private theorem fact1399 : ¬(TopologyByExample.TDSpace (sp29)) :=
  have _h3121 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1397 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1400 : ¬(T1Space (sp29)) :=
  have _h3125 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3126 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact206 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3129 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3130 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic83 _ _ _ Shared01.fact200 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1402 : ¬(T2Space (sp29)) :=
  have _h3133 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3134 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact207 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1403 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3138 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3139 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic40 _ _ _ Shared03.fact859 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1404 : ¬(TopologyByExample.DSpace (sp29)) :=
  have _h3141 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3142 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1403 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1405 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3146 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3147 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic46 _ _ _ _ _ Shared03.fact482 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  have _h3149 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3150 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic46 _ _ _ _ _ fact1405 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3154 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3155 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic45 _ _ _ Shared03.fact483 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  have _h3157 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3158 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1407 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1409 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3162 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3163 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic45 _ _ _ Shared03.fact478 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1410 : ¬(AlexandrovDiscrete (sp29)) :=
  have _h3165 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3166 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1409 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1411 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3170 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3171 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic46 _ _ _ _ _ Shared03.fact514 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1412 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  have _h3173 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3174 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic46 _ _ _ _ _ fact1411 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1413 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3178 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3179 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic45 _ _ _ Shared03.fact485 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1414 : ¬(TopologyByExample.BSpace (sp29)) :=
  have _h3181 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3182 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1413 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1415 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3186 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3187 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic45 _ _ _ Shared03.fact484 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1416 : ¬(TopologyByExample.CSpace (sp29)) :=
  have _h3189 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1415 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1417 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact500 Shared03.fact857 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1418 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic7 _ _ _ fact1417 Shared03.fact1117 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1419 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact590 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1420 : CompactSpace (sp29) :=
  propLogic7 _ _ _ fact1419 Shared02.fact647 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1421 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact499 Shared03.fact856 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1422 : LocallyCompactSpace (sp29) :=
  propLogic7 _ _ _ fact1421 Shared03.fact1116 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1423 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3206 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3207 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic40 _ _ _ Shared03.fact850 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1424 : ¬(PrespectralSpace (sp29)) :=
  have _h3209 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3210 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic45 _ _ _ fact1423 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1425 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  have _h3213 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3214 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic43 _ _ _ _ _ Shared03.fact1106 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  have _h3217 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3218 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact201 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3221 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3222 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact210 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : ¬(Finite (sp29)) :=
  have _h3225 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3226 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic40 _ _ _ Shared01.fact198 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1429 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact487 Shared03.fact858 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1430 : Countable (sp29) :=
  propLogic7 _ _ _ fact1429 Shared03.fact1121 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact509 Shared03.fact865 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1432 : FirstCountableTopology (sp29) :=
  propLogic7 _ _ _ fact1431 Shared02.fact656 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact508 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1434 : SecondCountableTopology (sp29) :=
  propLogic7 _ _ _ fact1433 Shared02.fact662 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3242 : Nonempty (CofiniteTopology ℕ) := condition1225
  have _h3243 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1353
  propLogic42 _ _ _ _ _ _ _ Shared03.fact491 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1436 : ¬(BaireSpace (sp29)) :=
  have _h3245 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1398
  have _h3246 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1356
  propLogic42 _ _ _ _ _ _ _ fact1435 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1437 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ _ _ Shared03.fact519 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1438 : T0Space (sp29) :=
  propLogic7 _ _ _ fact1437 Shared03.fact1143 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact87 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1440 : ¬(T1Space (sp27)) :=
  propLogic45 _ _ _ Shared00.fact89 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1442 : ¬(T2Space (sp27)) :=
  propLogic45 _ _ _ Shared00.fact90 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1443 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact69 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1444 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1445 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic45 _ _ _ Shared00.fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact1040 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1448 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1449 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact1018 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1450 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic47 _ _ _ Shared00.fact65 Shared02.fact1030 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1451 : CompactSpace (sp27) :=
  propLogic47 _ _ _ Shared00.fact60 Shared01.fact786 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1452 : LocallyCompactSpace (sp27) :=
  propLogic47 _ _ _ Shared00.fact79 Shared02.fact1029 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1453 : ¬(PrespectralSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact1025 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1456 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic45 _ _ _ Shared00.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1457 : ¬(Finite (sp27)) :=
  propLogic45 _ _ _ Shared00.fact73 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1458 : Countable (sp27) :=
  propLogic47 _ _ _ Shared00.fact67 Shared02.fact1033 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1459 : FirstCountableTopology (sp27) :=
  propLogic47 _ _ _ Shared00.fact76 Shared02.fact1037 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1460 : SecondCountableTopology (sp27) :=
  propLogic47 _ _ _ Shared00.fact82 Shared02.fact1032 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1461 : BaireSpace (sp27) :=
  propLogic47 _ _ _ Shared00.fact56 Shared02.fact1022 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1462 : T0Space (sp27) :=
  propLogic47 _ _ _ Shared00.fact88 Shared02.fact1046 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1463 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact871 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1464 : ¬(T1Space (sp40)) :=
  propLogic49 _ _ _ Shared03.fact873 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1465 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact919 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1466 : ¬(T2Space (sp40)) :=
  propLogic50 _ _ _ Shared02.fact939 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1467 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact859 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1468 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact165 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1469 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact166 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1470 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic50 _ _ _ Shared03.fact189 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1471 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1472 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact78 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1473 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact77 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1474 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact115 Shared03.fact857 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1475 : CompactSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact206 Shared03.fact855 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1476 : LocallyCompactSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact114 Shared03.fact856 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1477 : ¬(PrespectralSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact850 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1478 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic48 _ _ _ Shared01.fact251 Shared03.fact854 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1479 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact868 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1480 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact943 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1481 : ¬(Finite (sp40)) :=
  propLogic50 _ _ _ Shared03.fact223 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1482 : Countable (sp40) :=
  propLogic48 _ _ _ Shared03.fact125 Shared03.fact858 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1483 : ¬(FirstCountableTopology (sp40)) :=
  propLogic50 _ _ _ Shared03.fact139 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1484 : ¬(SecondCountableTopology (sp40)) :=
  propLogic50 _ _ _ Shared03.fact160 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1485 : ¬(BaireSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact899 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1486 : T0Space (sp40) :=
  propLogic48 _ _ _ Shared03.fact176 Shared03.fact862 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1487 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic40 _ _ _ Shared03.fact871 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1488 : ¬(T1Space (sp57)) :=
  propLogic40 _ _ _ Shared03.fact873 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1489 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1490 : ¬(T2Space (sp57)) :=
  propLogic45 _ _ _ Shared03.fact607 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1491 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic40 _ _ _ Shared03.fact859 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1492 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1493 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact483 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1494 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic45 _ _ _ Shared03.fact478 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1495 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1496 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1497 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact484 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1498 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact500 Shared03.fact857 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1499 : CompactSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact590 Shared03.fact855 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1500 : LocallyCompactSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact499 Shared03.fact856 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1501 : ¬(PrespectralSpace (sp57)) :=
  propLogic40 _ _ _ Shared03.fact850 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1502 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact495 Shared03.fact854 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic40 _ _ _ Shared03.fact868 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1504 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1505 : ¬(Finite (sp57)) :=
  propLogic45 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1506 : Countable (sp57) :=
  propLogic47 _ _ _ Shared03.fact487 Shared03.fact858 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1507 : FirstCountableTopology (sp57) :=
  propLogic47 _ _ _ Shared03.fact509 Shared03.fact865 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1508 : SecondCountableTopology (sp57) :=
  propLogic47 _ _ _ Shared03.fact508 Shared03.fact864 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1509 : ¬(BaireSpace (sp57)) :=
  propLogic45 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1510 : T0Space (sp57) :=
  propLogic47 _ _ _ Shared03.fact519 Shared03.fact862 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1511 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic49 _ _ _ Shared03.fact871 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1512 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic45 _ _ _ fact1511 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1513 : ¬(T1Space (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1182 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1167 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1515 : ¬(T2Space (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1184 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1516 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic40 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1517 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1518 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1178 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1519 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic49 _ _ _ Shared03.fact852 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic45 _ _ _ fact1519 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic50 _ _ _ Shared03.fact950 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1522 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic45 _ _ _ fact1521 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1523 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic49 _ _ _ Shared03.fact851 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1524 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic45 _ _ _ fact1523 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1525 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared02.fact644 Shared03.fact853 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1526 : TopologyByExample.CSpace (sp19) :=
  propLogic47 _ _ _ fact1525 Shared03.fact534 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1527 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact931 Shared03.fact857 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1528 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic47 _ _ _ fact1527 Shared03.fact118 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1529 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact926 Shared03.fact855 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1530 : CompactSpace (sp19) :=
  propLogic47 _ _ _ fact1529 Shared03.fact207 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1531 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact930 Shared03.fact856 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1532 : LocallyCompactSpace (sp19) :=
  propLogic47 _ _ _ fact1531 Shared03.fact117 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1533 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic49 _ _ _ Shared03.fact850 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1534 : ¬(PrespectralSpace (sp19)) :=
  propLogic45 _ _ _ fact1533 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1535 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact922 Shared03.fact854 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic47 _ _ _ fact1535 Shared03.fact1194 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic50 _ _ _ Shared03.fact948 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1538 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic45 _ _ _ fact1537 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1539 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1188 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1540 : ¬(Finite (sp19)) :=
  propLogic40 _ _ _ Shared03.fact1166 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1541 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact936 Shared03.fact858 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1542 : Countable (sp19) :=
  propLogic47 _ _ _ fact1541 Shared03.fact126 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1543 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared02.fact655 Shared03.fact865 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1544 : FirstCountableTopology (sp19) :=
  propLogic47 _ _ _ fact1543 Shared03.fact556 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1545 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact935 Shared03.fact864 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1546 : SecondCountableTopology (sp19) :=
  propLogic47 _ _ _ fact1545 Shared03.fact1174 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1547 : ¬(BaireSpace (sp19)) :=
  propLogic40 _ _ _ Shared03.fact530 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1548 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic48 _ _ _ Shared03.fact934 Shared03.fact862 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1549 : T0Space (sp19) :=
  propLogic47 _ _ _ fact1548 Shared03.fact177 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1550 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact87 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1551 : ¬(T1Space (sp21)) :=
  propLogic50 _ _ _ Shared00.fact89 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1552 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1553 : ¬(T2Space (sp21)) :=
  propLogic50 _ _ _ Shared00.fact90 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1554 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact69 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1555 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1556 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1557 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic50 _ _ _ Shared00.fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1558 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic49 _ _ _ Shared03.fact950 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1559 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1560 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic11 _ _ Shared03.fact853 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1561 : TopologyByExample.CSpace (sp21) :=
  propLogic48 _ _ _ fact1560 Shared02.fact644 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic48 _ _ _ Shared00.fact65 Shared03.fact931 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1563 : CompactSpace (sp21) :=
  propLogic48 _ _ _ Shared00.fact60 Shared03.fact926 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1564 : LocallyCompactSpace (sp21) :=
  propLogic48 _ _ _ Shared00.fact79 Shared03.fact930 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1565 : ¬(PrespectralSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic48 _ _ _ Shared00.fact58 Shared03.fact922 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic50 _ _ _ Shared00.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1569 : ¬(Finite (sp21)) :=
  propLogic50 _ _ _ Shared00.fact73 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1570 : Countable (sp21) :=
  propLogic48 _ _ _ Shared00.fact67 Shared03.fact936 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1571 : FirstCountableTopology (sp21) :=
  propLogic48 _ _ _ Shared00.fact76 Shared02.fact655 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1572 : SecondCountableTopology (sp21) :=
  propLogic48 _ _ _ Shared00.fact82 Shared03.fact935 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1573 : BaireSpace (sp21) :=
  propLogic48 _ _ _ Shared00.fact56 Shared02.fact638 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1574 : T0Space (sp21) :=
  propLogic48 _ _ _ Shared00.fact88 Shared03.fact934 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1575 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact303 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1576 : ¬(T1Space (sp0)) :=
  propLogic50 _ _ _ Shared02.fact313 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact276 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1578 : ¬(T2Space (sp0)) :=
  propLogic50 _ _ _ Shared02.fact314 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1579 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact267 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact318 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact301 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic50 _ _ _ Shared02.fact216 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact291 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1584 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact221 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1585 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact254 fact1450 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1587 : ¬(CompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact240 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1588 : LocallyCompactSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact281 fact1452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1589 : ¬(PrespectralSpace (sp0)) :=
  propLogic49 _ _ _ fact1453 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1590 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact286 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact319 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1593 : ¬(Finite (sp0)) :=
  propLogic50 _ _ _ Shared02.fact270 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1594 : Countable (sp0) :=
  propLogic48 _ _ _ Shared02.fact262 fact1458 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1595 : ¬(FirstCountableTopology (sp0)) :=
  propLogic50 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1596 : ¬(SecondCountableTopology (sp0)) :=
  propLogic50 _ _ _ Shared02.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1597 : BaireSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact222 fact1461 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1598 : T0Space (sp0) :=
  propLogic48 _ _ _ Shared02.fact312 fact1462 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp27)))
private theorem fact1599 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic45 _ _ _ fact1439 («conditional_rule.sum-t-d» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1600 : ¬(T1Space (sp11)) :=
  propLogic40 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic40 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1602 : ¬(T2Space (sp11)) :=
  propLogic40 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1603 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic45 _ _ _ fact1443 («conditional_rule.sum-d-space» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic45 _ _ _ fact1444 («conditional_rule.sum-well-filtered» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic45 _ _ _ fact1445 («conditional_rule.sum-sober» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic45 _ _ _ fact1446 («conditional_rule.sum-alexandrov» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic45 _ _ _ fact1447 («conditional_rule.sum-scott» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic45 _ _ _ fact1448 («conditional_rule.sum-b-space» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic45 _ _ _ fact1449 («conditional_rule.sum-c-space» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic47 _ _ _ fact1450 Shared03.fact112 («conditional_rule.sum-core-compact» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1611 : ¬(CompactSpace (sp11)) :=
  propLogic40 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1612 : LocallyCompactSpace (sp11) :=
  propLogic47 _ _ _ fact1452 Shared03.fact111 («conditional_rule.sum-locally-compact» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1613 : ¬(PrespectralSpace (sp11)) :=
  propLogic45 _ _ _ fact1453 («conditional_rule.sum-compact-open-basis» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1614 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic45 _ _ _ fact1454 («conditional_rule.sum-coherent» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic40 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic40 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1617 : ¬(Finite (sp11)) :=
  propLogic40 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1618 : Countable (sp11) :=
  propLogic47 _ _ _ fact1458 Shared03.fact124 («conditional_rule.sum-countable» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1619 : FirstCountableTopology (sp11) :=
  propLogic47 _ _ _ fact1459 Shared03.fact1063 («conditional_rule.sum-first-countable» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1620 : SecondCountableTopology (sp11) :=
  propLogic47 _ _ _ fact1460 Shared03.fact1077 («conditional_rule.sum-second-countable» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1621 : BaireSpace (sp11) :=
  propLogic47 _ _ _ fact1461 Shared03.fact1053 («conditional_rule.sum-baire» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : T0Space (sp11) :=
  propLogic47 _ _ _ fact1462 Shared03.fact174 («conditional_rule.sum-t0» (X := (sp27)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact247 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1624 : ¬(T1Space (sp1)) :=
  propLogic50 _ _ _ Shared03.fact253 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1626 : ¬(T2Space (sp1)) :=
  propLogic50 _ _ _ Shared03.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1627 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact222 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1629 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact244 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic50 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact240 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic48 _ _ _ Shared03.fact216 fact1450 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1635 : CompactSpace (sp1) :=
  propLogic48 _ _ _ Shared03.fact210 fact1451 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1636 : LocallyCompactSpace (sp1) :=
  propLogic48 _ _ _ Shared03.fact234 fact1452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1637 : ¬(PrespectralSpace (sp1)) :=
  propLogic49 _ _ _ fact1453 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1638 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact202 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact257 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1641 : ¬(Finite (sp1)) :=
  propLogic50 _ _ _ Shared03.fact226 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1642 : Countable (sp1) :=
  propLogic48 _ _ _ Shared03.fact220 fact1458 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1643 : ¬(FirstCountableTopology (sp1)) :=
  propLogic50 _ _ _ Shared03.fact228 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1644 : ¬(SecondCountableTopology (sp1)) :=
  propLogic50 _ _ _ Shared03.fact242 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1645 : BaireSpace (sp1) :=
  propLogic48 _ _ _ Shared03.fact195 fact1461 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1646 : T0Space (sp1) :=
  propLogic48 _ _ _ Shared03.fact252 fact1462 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp27)))
private theorem fact1647 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic45 _ _ _ fact1512 («conditional_rule.sum-t-d» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1648 : ¬(T1Space (sp2)) :=
  propLogic40 _ _ _ Shared00.fact808 («conditional_rule.sum-t1» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic40 _ _ _ Shared00.fact790 («conditional_rule.sum-kc-space» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1650 : ¬(T2Space (sp2)) :=
  propLogic40 _ _ _ Shared00.fact813 («conditional_rule.sum-t2» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1651 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic45 _ _ _ fact1516 («conditional_rule.sum-d-space» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1652 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic45 _ _ _ fact1517 («conditional_rule.sum-well-filtered» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1653 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic45 _ _ _ fact1518 («conditional_rule.sum-sober» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1654 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic45 _ _ _ fact1520 («conditional_rule.sum-alexandrov» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1655 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic45 _ _ _ fact1522 («conditional_rule.sum-scott» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1656 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic45 _ _ _ fact1524 («conditional_rule.sum-b-space» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1657 : TopologyByExample.CSpace (sp2) :=
  propLogic47 _ _ _ fact1526 Shared00.fact765 («conditional_rule.sum-c-space» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1658 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic47 _ _ _ fact1528 Shared03.fact1118 («conditional_rule.sum-core-compact» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1659 : ¬(CompactSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact1112 («conditional_rule.sum-compact» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1660 : LocallyCompactSpace (sp2) :=
  propLogic47 _ _ _ fact1532 Shared03.fact1130 («conditional_rule.sum-locally-compact» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1661 : ¬(PrespectralSpace (sp2)) :=
  propLogic45 _ _ _ fact1534 («conditional_rule.sum-compact-open-basis» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1662 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact1109 («conditional_rule.sum-coherent» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1663 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact1133 («conditional_rule.sum-noetherian» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1664 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic40 _ _ _ Shared00.fact815 («conditional_rule.sum-zero-dimensional» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1665 : ¬(Finite (sp2)) :=
  propLogic40 _ _ _ Shared00.fact782 («conditional_rule.sum-finite» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1666 : Countable (sp2) :=
  propLogic47 _ _ _ fact1542 Shared03.fact1122 («conditional_rule.sum-countable» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1667 : FirstCountableTopology (sp2) :=
  propLogic47 _ _ _ fact1544 Shared00.fact784 («conditional_rule.sum-first-countable» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1668 : SecondCountableTopology (sp2) :=
  propLogic47 _ _ _ fact1546 Shared00.fact797 («conditional_rule.sum-second-countable» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1669 : ¬(BaireSpace (sp2)) :=
  propLogic45 _ _ _ fact1547 («conditional_rule.sum-baire» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1670 : T0Space (sp2) :=
  propLogic47 _ _ _ fact1549 Shared03.fact1144 («conditional_rule.sum-t0» (X := (sp19)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1671 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic45 _ _ _ fact1550 («conditional_rule.sum-t-d» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1672 : ¬(T1Space (sp3)) :=
  propLogic40 _ _ _ Shared00.fact808 («conditional_rule.sum-t1» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact790 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1674 : ¬(T2Space (sp3)) :=
  propLogic40 _ _ _ Shared00.fact813 («conditional_rule.sum-t2» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1675 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic45 _ _ _ fact1554 («conditional_rule.sum-d-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic45 _ _ _ fact1555 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic45 _ _ _ fact1556 («conditional_rule.sum-sober» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1678 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic45 _ _ _ fact1557 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1679 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic45 _ _ _ fact1558 («conditional_rule.sum-scott» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1680 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic45 _ _ _ fact1559 («conditional_rule.sum-b-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1681 : TopologyByExample.CSpace (sp3) :=
  propLogic47 _ _ _ fact1561 Shared00.fact765 («conditional_rule.sum-c-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1682 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic47 _ _ _ fact1562 Shared03.fact1118 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1683 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact1112 («conditional_rule.sum-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1684 : LocallyCompactSpace (sp3) :=
  propLogic47 _ _ _ fact1564 Shared03.fact1130 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1685 : ¬(PrespectralSpace (sp3)) :=
  propLogic45 _ _ _ fact1565 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1686 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact1109 («conditional_rule.sum-coherent» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1687 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact1133 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact815 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1689 : ¬(Finite (sp3)) :=
  propLogic40 _ _ _ Shared00.fact782 («conditional_rule.sum-finite» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1690 : Countable (sp3) :=
  propLogic47 _ _ _ fact1570 Shared03.fact1122 («conditional_rule.sum-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1691 : FirstCountableTopology (sp3) :=
  propLogic47 _ _ _ fact1571 Shared00.fact784 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1692 : SecondCountableTopology (sp3) :=
  propLogic47 _ _ _ fact1572 Shared00.fact797 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1693 : BaireSpace (sp3) :=
  propLogic47 _ _ _ fact1573 Shared00.fact763 («conditional_rule.sum-baire» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1694 : T0Space (sp3) :=
  propLogic47 _ _ _ fact1574 Shared03.fact1144 («conditional_rule.sum-t0» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1695 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic45 _ _ _ fact1512 («conditional_rule.sum-t-d» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1696 : ¬(T1Space (sp5)) :=
  propLogic40 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1698 : ¬(T2Space (sp5)) :=
  propLogic40 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1699 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic45 _ _ _ fact1516 («conditional_rule.sum-d-space» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1700 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic45 _ _ _ fact1517 («conditional_rule.sum-well-filtered» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1701 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic45 _ _ _ fact1518 («conditional_rule.sum-sober» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1702 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic45 _ _ _ fact1520 («conditional_rule.sum-alexandrov» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1703 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic45 _ _ _ fact1522 («conditional_rule.sum-scott» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1704 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic45 _ _ _ fact1524 («conditional_rule.sum-b-space» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1705 : TopologyByExample.CSpace (sp5) :=
  propLogic47 _ _ _ fact1526 Shared03.fact1073 («conditional_rule.sum-c-space» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1706 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic47 _ _ _ fact1528 Shared03.fact112 («conditional_rule.sum-core-compact» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1707 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1708 : LocallyCompactSpace (sp5) :=
  propLogic47 _ _ _ fact1532 Shared03.fact111 («conditional_rule.sum-locally-compact» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1709 : ¬(PrespectralSpace (sp5)) :=
  propLogic45 _ _ _ fact1534 («conditional_rule.sum-compact-open-basis» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1710 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic47 _ _ _ fact1536 Shared03.fact92 («conditional_rule.sum-coherent» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1711 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1712 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1713 : ¬(Finite (sp5)) :=
  propLogic40 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1714 : Countable (sp5) :=
  propLogic47 _ _ _ fact1542 Shared03.fact124 («conditional_rule.sum-countable» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1715 : FirstCountableTopology (sp5) :=
  propLogic47 _ _ _ fact1544 Shared03.fact1063 («conditional_rule.sum-first-countable» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : SecondCountableTopology (sp5) :=
  propLogic47 _ _ _ fact1546 Shared03.fact1077 («conditional_rule.sum-second-countable» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1717 : ¬(BaireSpace (sp5)) :=
  propLogic45 _ _ _ fact1547 («conditional_rule.sum-baire» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1718 : T0Space (sp5) :=
  propLogic47 _ _ _ fact1549 Shared03.fact174 («conditional_rule.sum-t0» (X := (sp19)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1719 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic45 _ _ _ fact1550 («conditional_rule.sum-t-d» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1720 : ¬(T1Space (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1721 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1722 : ¬(T2Space (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1723 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic45 _ _ _ fact1554 («conditional_rule.sum-d-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1724 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic45 _ _ _ fact1555 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1725 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic45 _ _ _ fact1556 («conditional_rule.sum-sober» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1726 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic45 _ _ _ fact1557 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1727 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic45 _ _ _ fact1558 («conditional_rule.sum-scott» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1728 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic45 _ _ _ fact1559 («conditional_rule.sum-b-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1729 : TopologyByExample.CSpace (sp7) :=
  propLogic47 _ _ _ fact1561 Shared03.fact1073 («conditional_rule.sum-c-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1730 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic47 _ _ _ fact1562 Shared03.fact112 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1731 : ¬(CompactSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1732 : LocallyCompactSpace (sp7) :=
  propLogic47 _ _ _ fact1564 Shared03.fact111 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1733 : ¬(PrespectralSpace (sp7)) :=
  propLogic45 _ _ _ fact1565 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1734 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic47 _ _ _ fact1566 Shared03.fact92 («conditional_rule.sum-coherent» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1735 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1736 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1737 : ¬(Finite (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : Countable (sp7) :=
  propLogic47 _ _ _ fact1570 Shared03.fact124 («conditional_rule.sum-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : FirstCountableTopology (sp7) :=
  propLogic47 _ _ _ fact1571 Shared03.fact1063 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1740 : SecondCountableTopology (sp7) :=
  propLogic47 _ _ _ fact1572 Shared03.fact1077 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : BaireSpace (sp7) :=
  propLogic47 _ _ _ fact1573 Shared03.fact1053 («conditional_rule.sum-baire» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1742 : T0Space (sp7) :=
  propLogic47 _ _ _ fact1574 Shared03.fact174 («conditional_rule.sum-t0» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1743 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic45 _ _ _ fact1512 («conditional_rule.sum-t-d» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1744 : ¬(T1Space (sp6)) :=
  propLogic40 _ _ _ Shared02.fact936 («conditional_rule.sum-t1» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact996 («conditional_rule.sum-kc-space» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1746 : ¬(T2Space (sp6)) :=
  propLogic40 _ _ _ Shared02.fact1004 («conditional_rule.sum-t2» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1747 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic45 _ _ _ fact1516 («conditional_rule.sum-d-space» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1748 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic45 _ _ _ fact1517 («conditional_rule.sum-well-filtered» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1749 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic45 _ _ _ fact1518 («conditional_rule.sum-sober» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic45 _ _ _ fact1520 («conditional_rule.sum-alexandrov» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic45 _ _ _ fact1522 («conditional_rule.sum-scott» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic45 _ _ _ fact1524 («conditional_rule.sum-b-space» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1753 : TopologyByExample.CSpace (sp6) :=
  propLogic47 _ _ _ fact1526 Shared03.fact741 («conditional_rule.sum-c-space» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1754 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic47 _ _ _ fact1528 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1755 : CompactSpace (sp6) :=
  propLogic47 _ _ _ fact1530 Shared03.fact203 («conditional_rule.sum-compact» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1756 : LocallyCompactSpace (sp6) :=
  propLogic47 _ _ _ fact1532 Shared03.fact212 («conditional_rule.sum-locally-compact» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1757 : ¬(PrespectralSpace (sp6)) :=
  propLogic45 _ _ _ fact1534 («conditional_rule.sum-compact-open-basis» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1758 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact235 («conditional_rule.sum-noetherian» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact1009 («conditional_rule.sum-zero-dimensional» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1761 : ¬(Finite (sp6)) :=
  propLogic40 _ _ _ Shared00.fact564 («conditional_rule.sum-finite» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1762 : Countable (sp6) :=
  propLogic47 _ _ _ fact1542 Shared03.fact217 («conditional_rule.sum-countable» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1763 : FirstCountableTopology (sp6) :=
  propLogic47 _ _ _ fact1544 Shared03.fact751 («conditional_rule.sum-first-countable» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1764 : SecondCountableTopology (sp6) :=
  propLogic47 _ _ _ fact1546 Shared03.fact757 («conditional_rule.sum-second-countable» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1765 : ¬(BaireSpace (sp6)) :=
  propLogic45 _ _ _ fact1547 («conditional_rule.sum-baire» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1766 : T0Space (sp6) :=
  propLogic47 _ _ _ fact1549 Shared03.fact249 («conditional_rule.sum-t0» (X := (sp19)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic45 _ _ _ fact1550 («conditional_rule.sum-t-d» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1768 : ¬(T1Space (sp8)) :=
  propLogic40 _ _ _ Shared02.fact936 («conditional_rule.sum-t1» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1769 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic40 _ _ _ Shared02.fact996 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1770 : ¬(T2Space (sp8)) :=
  propLogic40 _ _ _ Shared02.fact1004 («conditional_rule.sum-t2» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1771 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic45 _ _ _ fact1554 («conditional_rule.sum-d-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1772 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic45 _ _ _ fact1555 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1773 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic45 _ _ _ fact1556 («conditional_rule.sum-sober» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1774 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic45 _ _ _ fact1557 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1775 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic45 _ _ _ fact1558 («conditional_rule.sum-scott» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1776 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic45 _ _ _ fact1559 («conditional_rule.sum-b-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1777 : TopologyByExample.CSpace (sp8) :=
  propLogic47 _ _ _ fact1561 Shared03.fact741 («conditional_rule.sum-c-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1778 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic47 _ _ _ fact1562 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1779 : CompactSpace (sp8) :=
  propLogic47 _ _ _ fact1563 Shared03.fact203 («conditional_rule.sum-compact» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1780 : LocallyCompactSpace (sp8) :=
  propLogic47 _ _ _ fact1564 Shared03.fact212 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1781 : ¬(PrespectralSpace (sp8)) :=
  propLogic45 _ _ _ fact1565 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1782 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic40 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1783 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic40 _ _ _ Shared03.fact235 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1784 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared02.fact1009 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1785 : ¬(Finite (sp8)) :=
  propLogic40 _ _ _ Shared00.fact564 («conditional_rule.sum-finite» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1786 : Countable (sp8) :=
  propLogic47 _ _ _ fact1570 Shared03.fact217 («conditional_rule.sum-countable» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1787 : FirstCountableTopology (sp8) :=
  propLogic47 _ _ _ fact1571 Shared03.fact751 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1788 : SecondCountableTopology (sp8) :=
  propLogic47 _ _ _ fact1572 Shared03.fact757 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1789 : BaireSpace (sp8) :=
  propLogic47 _ _ _ fact1573 Shared03.fact733 («conditional_rule.sum-baire» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1790 : T0Space (sp8) :=
  propLogic47 _ _ _ fact1574 Shared03.fact249 («conditional_rule.sum-t0» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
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
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact37, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact57, fact58, fact59, fact62, fact63, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact37) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact62) (dec_false fact63) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact65, realises269⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact75, fact76, fact78, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact93, fact94, fact95, fact97, fact98, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact82) (dec_true fact84) (dec_false fact86) (dec_false fact88) (dec_true fact90) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact97) (dec_false fact98) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact102, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact103, fact104, fact106, fact105, fact107, fact109, fact108, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact103) (dec_true fact104) (dec_true fact106) (dec_true fact105) (dec_true fact107) (dec_true fact109) (dec_true fact108) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact128, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact139, fact141, fact143, fact145, fact146, fact148, fact149, fact151, fact152, fact154, fact156, fact158, fact160, fact161, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_true fact161) (dec_true fact163) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact165, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact189, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact213, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact214, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact238, realises332⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact782, Shared03.fact785, Shared03.fact775, Shared03.fact786, Shared03.fact771, Shared03.fact787, Shared03.fact780, fact138, fact140, fact142, fact144, Shared03.fact769, fact147, Shared03.fact776, fact150, Shared03.fact765, fact153, fact155, fact157, fact159, Shared03.fact774, fact162, Shared03.fact764⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared03.fact782) (dec_false Shared03.fact785) (dec_false Shared03.fact775) (dec_false Shared03.fact786) (dec_false Shared03.fact771) (dec_false Shared03.fact787) (dec_false Shared03.fact780) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_true Shared03.fact769) (dec_false fact147) (dec_true Shared03.fact776) (dec_false fact150) (dec_false Shared03.fact765) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_true Shared03.fact774) (dec_true fact162) (dec_false Shared03.fact764)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact783, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact262, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact263, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact263) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact287, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact288, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact288) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact312, realises354⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact336, realises371⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact337, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact337) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact361, realises377⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact362, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact386, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact781, Shared03.fact784, Shared02.fact1122, Shared02.fact1126, Shared03.fact770, Shared03.fact778, Shared03.fact779, Shared02.fact1113, Shared02.fact551, Shared02.fact1115, Shared03.fact766, Shared03.fact768, Shared02.fact1118, Shared03.fact767, Shared02.fact1114, Shared02.fact536, Shared02.fact1123, Shared02.fact1127, Shared02.fact1121, Shared02.fact1112, Shared03.fact773, Shared03.fact772, Shared03.fact762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact781) (dec_false Shared03.fact784) (dec_false Shared02.fact1122) (dec_false Shared02.fact1126) (dec_false Shared03.fact770) (dec_false Shared03.fact778) (dec_false Shared03.fact779) (dec_false Shared02.fact1113) (dec_true Shared02.fact551) (dec_false Shared02.fact1115) (dec_true Shared03.fact766) (dec_true Shared03.fact768) (dec_false Shared02.fact1118) (dec_true Shared03.fact767) (dec_false Shared02.fact1114) (dec_true Shared02.fact536) (dec_false Shared02.fact1123) (dec_false Shared02.fact1127) (dec_false Shared02.fact1121) (dec_false Shared02.fact1112) (dec_true Shared03.fact773) (dec_true Shared03.fact772) (dec_false Shared03.fact762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact777, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_true fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_true fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact410, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact412, fact411, fact414, fact413, fact415, fact416, fact417, fact423, fact424, fact428, fact427, fact429, fact430, fact426, fact431, fact432, fact433, fact434, fact435, fact437, fact438, fact439, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact412) (dec_true fact411) (dec_true fact414) (dec_true fact413) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_false fact423) (dec_false fact424) (dec_false fact428) (dec_false fact427) (dec_false fact429) (dec_false fact430) (dec_false fact426) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact444, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_true fact466) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact468, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact469, fact470, fact471, fact472, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact483, fact485, fact487, fact489, fact491, fact493, fact494, fact495, fact497, fact499, fact501, fact502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact497) (dec_true fact499) (dec_true fact501) (dec_false fact502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact504, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_true fact525) (dec_true fact526) (dec_false fact527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact528, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_true fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_false fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact552, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact553, fact554, fact555, fact556, fact473, fact558, fact557, fact559, fact560, fact561, fact562, fact482, fact484, fact486, fact488, fact490, fact492, fact563, fact564, fact496, fact498, fact500, fact565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact473) (dec_true fact558) (dec_true fact557) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact563) (dec_false fact564) (dec_true fact496) (dec_true fact498) (dec_true fact500) (dec_false fact565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact503, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact566, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact566) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_true fact587) (dec_true fact588) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact590, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact614, fact616, fact618, fact619, fact620, fact622, fact624, fact626, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_true fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_true fact626) (dec_false fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact629, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact630, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact630) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact655, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact656, fact658, fact659, fact660, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact656) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_false fact680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact681, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact682, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact682) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_false fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact706, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact591, fact657, fact707, fact708, fact661, fact709, fact710, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact613, fact615, fact617, fact711, fact712, fact621, fact623, fact625, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact591) (dec_false fact657) (dec_false fact707) (dec_false fact708) (dec_true fact661) (dec_true fact709) (dec_true fact710) (dec_false fact599) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact711) (dec_false fact712) (dec_true fact621) (dec_true fact623) (dec_true fact625) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact628, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_false fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact737, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact761, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact785, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact809, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_false fact832)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact833, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_false fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact857, realises459⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact858, fact859, fact860, fact861, fact863, fact865, fact867, fact868, fact871, fact873, fact875, fact877, fact879, fact881, fact883, fact885, fact887, fact888, fact889, fact892, fact894, fact897, fact899⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact863) (dec_false fact865) (dec_false fact867) (dec_false fact868) (dec_false fact871) (dec_false fact873) (dec_false fact875) (dec_false fact877) (dec_true fact879) (dec_false fact881) (dec_false fact883) (dec_true fact885) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact892) (dec_true fact894) (dec_true fact897) (dec_false fact899)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact901, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact902, fact903, fact904, fact905, fact862, fact864, fact866, fact906, fact870, fact872, fact874, fact876, fact878, fact880, fact882, fact884, fact886, fact907, fact908, fact891, fact893, fact896, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact862) (dec_false fact864) (dec_false fact866) (dec_false fact906) (dec_false fact870) (dec_false fact872) (dec_false fact874) (dec_false fact876) (dec_true fact878) (dec_false fact880) (dec_false fact882) (dec_true fact884) (dec_false fact886) (dec_false fact907) (dec_false fact908) (dec_true fact891) (dec_true fact893) (dec_true fact896) (dec_false fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact900, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact909, fact910, fact911, fact912, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931) (dec_false fact932)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact933, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact934, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact934) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_true fact955) (dec_true fact956) (dec_false fact957)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact958, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact959, fact960, fact961, fact962, fact963, fact965, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_true fact965) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_true fact981) (dec_true fact982) (dec_false fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact984, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact66, fact935, fact985, fact986, fact913, fact964, fact966, fact74, fact869, fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact91, fact987, fact988, fact890, fact96, fact895, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact66) (dec_false fact935) (dec_false fact985) (dec_false fact986) (dec_true fact913) (dec_true fact964) (dec_true fact966) (dec_false fact74) (dec_false fact869) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_true fact83) (dec_false fact85) (dec_false fact87) (dec_true fact89) (dec_false fact91) (dec_false fact987) (dec_false fact988) (dec_true fact890) (dec_true fact96) (dec_true fact895) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact101, realises467⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_true fact1010) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1012, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1013, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1013) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1037, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1038, fact1040, fact1042, fact1046, fact1039, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1041, fact1057, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1038) (dec_false fact1040) (dec_false fact1042) (dec_false fact1046) (dec_false fact1039) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1041) (dec_false fact1057) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_true fact1064) (dec_true fact1065)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1066, realises896⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1090, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1091, fact1093, fact1095, fact1099, fact1092, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1094, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1091) (dec_false fact1093) (dec_false fact1095) (dec_false fact1099) (dec_false fact1092) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_true fact1107) (dec_true fact1108) (dec_false fact1109) (dec_false fact1094) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1117, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1141, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1142, fact1144, fact1146, fact1150, fact1143, fact1145, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1142) (dec_false fact1144) (dec_false fact1146) (dec_false fact1150) (dec_false fact1143) (dec_false fact1145) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1170, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1194, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1195, fact1196, fact1198, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1197, fact1214, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1195) (dec_false fact1196) (dec_false fact1198) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1197) (dec_false fact1214) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_true fact1221) (dec_true fact1222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1223, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1224, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1224) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1249, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1250, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1250) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1274, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1275, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1275) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1299, realises1061⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1300, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1300) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_true fact1325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1326, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1327, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1327) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1351, realises1068⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared03.fact898, Shared03.fact899, Shared03.fact901, Shared03.fact903, Shared03.fact894, Shared03.fact893, Shared03.fact892, Shared03.fact881, Shared03.fact897, Shared03.fact885, Shared03.fact884, Shared03.fact882, Shared03.fact889, Shared03.fact883, Shared03.fact890, Shared03.fact888, Shared03.fact902, Shared03.fact905, Shared03.fact895, Shared03.fact880, Shared03.fact896, Shared03.fact879, Shared03.fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false Shared03.fact898) (dec_false Shared03.fact899) (dec_false Shared03.fact901) (dec_false Shared03.fact903) (dec_true Shared03.fact894) (dec_true Shared03.fact893) (dec_true Shared03.fact892) (dec_false Shared03.fact881) (dec_true Shared03.fact897) (dec_false Shared03.fact885) (dec_false Shared03.fact884) (dec_false Shared03.fact882) (dec_false Shared03.fact889) (dec_false Shared03.fact883) (dec_false Shared03.fact890) (dec_true Shared03.fact888) (dec_false Shared03.fact902) (dec_false Shared03.fact905) (dec_false Shared03.fact895) (dec_false Shared03.fact880) (dec_true Shared03.fact896) (dec_true Shared03.fact879) (dec_false Shared03.fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, Shared03.fact874, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared00.fact137, Shared00.fact139, Shared00.fact128, Shared00.fact140, Shared00.fact122, Shared00.fact141, Shared00.fact135, Shared00.fact101, Shared00.fact133, Shared00.fact106, Shared00.fact108, Shared00.fact116, Shared00.fact113, Shared00.fact129, Shared00.fact115, Shared00.fact111, Shared00.fact131, Shared00.fact142, Shared00.fact124, Shared00.fact117, Shared00.fact126, Shared00.fact134, Shared00.fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false Shared00.fact137) (dec_false Shared00.fact139) (dec_false Shared00.fact128) (dec_false Shared00.fact140) (dec_true Shared00.fact122) (dec_true Shared00.fact141) (dec_true Shared00.fact135) (dec_false Shared00.fact101) (dec_true Shared00.fact133) (dec_false Shared00.fact106) (dec_false Shared00.fact108) (dec_false Shared00.fact116) (dec_false Shared00.fact113) (dec_false Shared00.fact129) (dec_false Shared00.fact115) (dec_true Shared00.fact111) (dec_false Shared00.fact131) (dec_false Shared00.fact142) (dec_false Shared00.fact124) (dec_false Shared00.fact117) (dec_true Shared00.fact126) (dec_true Shared00.fact134) (dec_true Shared00.fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared00.fact138, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact100, Shared02.fact533, Shared02.fact532, Shared02.fact534, Shared02.fact85, Shared02.fact116, Shared02.fact111, Shared02.fact52, Shared02.fact107, Shared02.fact61, Shared02.fact64, Shared02.fact77, Shared02.fact70, Shared02.fact105, Shared02.fact73, Shared02.fact68, Shared02.fact95, Shared02.fact535, Shared02.fact89, Shared02.fact79, Shared02.fact92, Shared02.fact109, Shared02.fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false Shared02.fact100) (dec_false Shared02.fact533) (dec_false Shared02.fact532) (dec_false Shared02.fact534) (dec_true Shared02.fact85) (dec_true Shared02.fact116) (dec_true Shared02.fact111) (dec_false Shared02.fact52) (dec_true Shared02.fact107) (dec_false Shared02.fact61) (dec_false Shared02.fact64) (dec_false Shared02.fact77) (dec_true Shared02.fact70) (dec_false Shared02.fact105) (dec_false Shared02.fact73) (dec_true Shared02.fact68) (dec_false Shared02.fact95) (dec_false Shared02.fact535) (dec_false Shared02.fact89) (dec_false Shared02.fact79) (dec_true Shared02.fact92) (dec_true Shared02.fact109) (dec_false Shared02.fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared02.fact113, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact101, Shared02.fact102, Shared02.fact104, Shared02.fact115, Shared02.fact86, Shared02.fact117, Shared02.fact112, Shared02.fact53, Shared02.fact108, Shared02.fact62, Shared02.fact65, Shared02.fact78, Shared02.fact71, Shared02.fact106, Shared02.fact74, Shared02.fact69, Shared02.fact96, Shared02.fact118, Shared02.fact90, Shared02.fact80, Shared02.fact93, Shared02.fact110, Shared02.fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false Shared02.fact101) (dec_false Shared02.fact102) (dec_false Shared02.fact104) (dec_false Shared02.fact115) (dec_true Shared02.fact86) (dec_true Shared02.fact117) (dec_true Shared02.fact112) (dec_false Shared02.fact53) (dec_true Shared02.fact108) (dec_false Shared02.fact62) (dec_false Shared02.fact65) (dec_false Shared02.fact78) (dec_true Shared02.fact71) (dec_false Shared02.fact106) (dec_false Shared02.fact74) (dec_true Shared02.fact69) (dec_false Shared02.fact96) (dec_false Shared02.fact118) (dec_false Shared02.fact90) (dec_false Shared02.fact80) (dec_true Shared02.fact93) (dec_true Shared02.fact110) (dec_true Shared02.fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, Shared02.fact114, realises1122⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1362, fact1364, fact1366, fact1368, fact1370, fact1372, fact1374, fact1376, fact1378, fact1380, fact1382, fact1383, fact1384, fact1385, fact1386, fact1388, fact1390, fact1392, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_false fact1366) (dec_false fact1368) (dec_false fact1370) (dec_false fact1372) (dec_false fact1374) (dec_true fact1376) (dec_true fact1378) (dec_true fact1380) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1388) (dec_false fact1390) (dec_false fact1392) (dec_false fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1396, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1399, fact1400, fact1401, fact1402, fact1404, fact1406, fact1408, fact1410, fact1412, fact1414, fact1416, fact1418, fact1420, fact1422, fact1424, fact1425, fact1426, fact1427, fact1428, fact1430, fact1432, fact1434, fact1436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1404) (dec_false fact1406) (dec_false fact1408) (dec_false fact1410) (dec_false fact1412) (dec_false fact1414) (dec_false fact1416) (dec_true fact1418) (dec_true fact1420) (dec_true fact1422) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1430) (dec_true fact1432) (dec_true fact1434) (dec_false fact1436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1438, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450) (dec_true fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1462, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1486, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_false fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1510, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1520, fact1522, fact1524, fact1526, fact1528, fact1530, fact1532, fact1534, fact1536, fact1538, fact1539, fact1540, fact1542, fact1544, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1520) (dec_false fact1522) (dec_false fact1524) (dec_true fact1526) (dec_true fact1528) (dec_true fact1530) (dec_true fact1532) (dec_false fact1534) (dec_true fact1536) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1542) (dec_true fact1544) (dec_true fact1546) (dec_false fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1549, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1574, realises1134⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1598, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1622, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1646, realises1146⟩
-- 00000000001101000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1148 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1148 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  Core.mk_realises 3681280 (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_true fact1657) (dec_true fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_false fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1670, realises1148⟩
-- 00000000001101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1149 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1149 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  Core.mk_realises 7875584 (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681) (dec_true fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1694, realises1149⟩
-- 00000000001101010001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1150 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1150 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  Core.mk_realises 3714048 (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_true fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_true fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716) (dec_false fact1717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1718, realises1150⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_true fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_true fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740) (dec_true fact1741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1742, realises1151⟩
-- 00000000001111000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1152 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1152 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  Core.mk_realises 3685376 (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_true fact1753) (dec_true fact1754) (dec_true fact1755) (dec_true fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_true fact1762) (dec_true fact1763) (dec_true fact1764) (dec_false fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1766, realises1152⟩
-- 00000000001111000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1153 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1153 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  Core.mk_realises 7879680 (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_true fact1777) (dec_true fact1778) (dec_true fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_true fact1786) (dec_true fact1787) (dec_true fact1788) (dec_true fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1790, realises1153⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
