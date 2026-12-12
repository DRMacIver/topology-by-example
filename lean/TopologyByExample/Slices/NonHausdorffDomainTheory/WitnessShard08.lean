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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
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
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp2 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp10 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp12 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp18 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp20 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp32 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp33 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp36 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp37 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp38 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp41 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp42 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp45 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp46 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp47 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp50 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp52 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp53 := (TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp54 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)
private noncomputable abbrev sp57 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp58 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp61 := (TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := (CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)
private noncomputable abbrev sp65 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private theorem fact0 : TopologyByExample.TDSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact188 Shared03.fact594 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h4 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h6 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h6
private theorem fact3 : ¬(T1Space (sp50)) :=
  have _h5 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h7 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic41 _ _ _ Shared03.fact597 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h10 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h11 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic55 _ _ _ Shared02.fact180 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact5 : ¬(T2Space (sp50)) :=
  have _h14 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h15 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic41 _ _ _ Shared02.fact187 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact209 Shared03.fact570 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact7 : TopologyByExample.SoberSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact204 Shared03.fact571 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact8 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h24 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h25 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact185 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h28 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h29 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic50 _ _ _ _ _ Shared03.fact214 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h32 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h33 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact190 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h36 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h37 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact189 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h40 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h41 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact205 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact14 : ¬(CompactSpace (sp50)) :=
  have _h44 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h45 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact198 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp50)) :=
  have _h48 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h49 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic51 _ _ _ Shared03.fact202 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp50)) :=
  have _h52 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h53 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact203 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h56 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h57 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic45 _ _ _ _ _ Shared03.fact575 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h60 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h61 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h64 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h65 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact220 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact20 : ¬(Finite (sp50)) :=
  have _h68 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h69 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact211 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact21 : ¬(Countable (sp50)) :=
  have _h72 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h73 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic49 _ _ _ Shared03.fact208 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp50)) :=
  have _h76 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic12 _ _ Shared03.fact212 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp50)) :=
  have _h79 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic12 _ _ Shared03.fact215 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact24 : ¬(BaireSpace (sp50)) :=
  have _h82 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h83 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition2
  propLogic44 _ _ _ _ _ _ _ Shared03.fact193 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact25 : T0Space (sp50) :=
  propLogic46 _ _ _ Shared03.fact216 Shared03.fact593 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact26 : TopologyByExample.TDSpace (sp52) :=
  propLogic61 _ _ _ Shared03.fact188 Shared03.fact515 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact27 : T1Space (sp52) :=
  propLogic61 _ _ _ Shared03.fact187 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h93 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h93
private theorem fact29 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h92 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h94 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic63 _ _ _ Shared03.fact503 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact30 : ¬(T2Space (sp52)) :=
  have _h97 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h98 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact521 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact31 : TopologyByExample.DSpace (sp52) :=
  propLogic61 _ _ _ Shared03.fact209 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact32 : TopologyByExample.SoberSpace (sp52) :=
  propLogic61 _ _ _ Shared03.fact204 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact33 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact34 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h107 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact463 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact35 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h111 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h112 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic65 _ _ _ _ _ Shared03.fact508 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h115 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h116 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact468 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h119 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact467 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact38 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  have _h123 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h124 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic58 _ _ _ Shared03.fact205 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact39 : ¬(CompactSpace (sp52)) :=
  have _h127 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h128 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic58 _ _ _ Shared03.fact198 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact40 : ¬(LocallyCompactSpace (sp52)) :=
  have _h131 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h132 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic99 _ _ _ Shared03.fact202 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact41 : ¬(PrespectralSpace (sp52)) :=
  have _h135 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h136 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic58 _ _ _ Shared03.fact203 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact42 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h139 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h140 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic83 _ _ _ _ _ Shared03.fact477 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact43 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h143 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h144 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact506 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h147 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact461 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact45 : ¬(Finite (sp52)) :=
  have _h151 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h152 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact496 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact46 : ¬(Countable (sp52)) :=
  have _h155 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h156 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact491 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact47 : ¬(FirstCountableTopology (sp52)) :=
  have _h159 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic12 _ _ Shared03.fact212 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact48 : ¬(SecondCountableTopology (sp52)) :=
  have _h162 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic12 _ _ Shared03.fact215 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact49 : ¬(BaireSpace (sp52)) :=
  have _h165 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  have _h166 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic85 _ _ _ _ _ _ _ Shared03.fact193 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact50 : T0Space (sp52) :=
  propLogic61 _ _ _ Shared03.fact216 Shared03.fact518 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact51 : TopologyByExample.TDSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact198 Shared01.fact664 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : ¬(T1Space (sp34)) :=
  propLogic62 _ _ _ Shared01.fact666 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic62 _ _ _ Shared01.fact658 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(T2Space (sp34)) :=
  propLogic62 _ _ _ Shared01.fact669 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : TopologyByExample.DSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact216 Shared01.fact654 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic62 _ _ _ Shared01.fact670 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic62 _ _ _ Shared01.fact662 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic58 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact212 Shared01.fact652 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : ¬(CompactSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : LocallyCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact210 Shared01.fact659 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : PrespectralSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact211 Shared01.fact651 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic62 _ _ _ Shared01.fact650 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic62 _ _ _ Shared01.fact673 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(Finite (sp34)) :=
  propLogic58 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(Countable (sp34)) :=
  propLogic58 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : ¬(FirstCountableTopology (sp34)) :=
  propLogic62 _ _ _ Shared01.fact655 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : ¬(SecondCountableTopology (sp34)) :=
  propLogic58 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact73 : ¬(BaireSpace (sp34)) :=
  propLogic62 _ _ _ Shared01.fact649 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact74 : T0Space (sp34) :=
  propLogic70 _ _ _ Shared02.fact223 Shared01.fact665 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact75 : TopologyByExample.TDSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact198 Shared00.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : T1Space (sp27) :=
  propLogic72 _ _ _ Shared02.fact193 Shared00.fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic73 _ _ _ Shared00.fact410 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(T2Space (sp27)) :=
  propLogic73 _ _ _ Shared00.fact416 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : TopologyByExample.DSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact216 Shared00.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic73 _ _ _ Shared00.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic73 _ _ _ Shared00.fact412 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic71 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact212 Shared00.fact407 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : ¬(CompactSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : LocallyCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact210 Shared00.fact411 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : PrespectralSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact211 Shared00.fact404 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic73 _ _ _ Shared00.fact402 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic73 _ _ _ Shared00.fact418 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : ¬(Finite (sp27)) :=
  propLogic71 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact94 : ¬(Countable (sp27)) :=
  propLogic71 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact95 : ¬(FirstCountableTopology (sp27)) :=
  propLogic73 _ _ _ Shared00.fact409 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact96 : ¬(SecondCountableTopology (sp27)) :=
  propLogic71 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact97 : ¬(BaireSpace (sp27)) :=
  propLogic73 _ _ _ Shared00.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact98 : T0Space (sp27) :=
  propLogic72 _ _ _ Shared02.fact223 Shared00.fact414 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact99 : TopologyByExample.TDSpace (sp56) :=
  propLogic47 _ _ Shared03.fact188 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact100 : ¬(T1Space (sp56)) :=
  have _h269 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h272 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact102 : ¬(T2Space (sp56)) :=
  have _h275 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact103 : TopologyByExample.DSpace (sp56) :=
  propLogic47 _ _ Shared03.fact209 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact104 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic47 _ _ Shared03.fact219 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact105 : TopologyByExample.SoberSpace (sp56) :=
  propLogic47 _ _ Shared03.fact204 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact106 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic42 _ _ Shared03.fact185 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact107 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic42 _ _ Shared03.fact214 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact190 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact189 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact110 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact205 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact111 : CompactSpace (sp56) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact112 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact202 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact113 : ¬(PrespectralSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact203 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic47 _ _ Shared03.fact195 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact213 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h304 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition1
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact117 : ¬(Finite (sp56)) :=
  propLogic42 _ _ Shared03.fact211 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact118 : ¬(Countable (sp56)) :=
  propLogic42 _ _ Shared03.fact208 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact119 : ¬(FirstCountableTopology (sp56)) :=
  propLogic42 _ _ Shared03.fact212 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact120 : ¬(SecondCountableTopology (sp56)) :=
  propLogic42 _ _ Shared03.fact215 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact121 : ¬(BaireSpace (sp56)) :=
  propLogic42 _ _ Shared03.fact193 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact122 : T0Space (sp56) :=
  propLogic47 _ _ Shared03.fact216 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact123 : TopologyByExample.TDSpace (sp36) :=
  propLogic69 _ _ _ Shared02.fact198 Shared03.fact334 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : ¬(T1Space (sp36)) :=
  propLogic41 _ _ _ Shared03.fact337 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(T2Space (sp36)) :=
  propLogic41 _ _ _ Shared03.fact338 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : TopologyByExample.DSpace (sp36) :=
  propLogic69 _ _ _ Shared02.fact216 Shared03.fact319 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact339 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact332 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact130 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic49 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact134 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic69 _ _ _ Shared02.fact212 Shared03.fact316 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact135 : ¬(CompactSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : LocallyCompactSpace (sp36) :=
  propLogic69 _ _ _ Shared02.fact210 Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : PrespectralSpace (sp36) :=
  propLogic69 _ _ _ Shared02.fact211 Shared03.fact313 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic69 _ _ _ Shared02.fact204 Shared03.fact311 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact340 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(Finite (sp36)) :=
  propLogic49 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : ¬(Countable (sp36)) :=
  propLogic49 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(FirstCountableTopology (sp36)) :=
  propLogic41 _ _ _ Shared03.fact322 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : ¬(SecondCountableTopology (sp36)) :=
  propLogic49 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(BaireSpace (sp36)) :=
  propLogic41 _ _ _ Shared03.fact307 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact146 : T0Space (sp36) :=
  propLogic69 _ _ _ Shared02.fact223 Shared03.fact336 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : TopologyByExample.TDSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact198 Shared03.fact333 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T1Space (sp58) :=
  propLogic70 _ _ _ Shared02.fact193 Shared03.fact317 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic62 _ _ _ Shared01.fact657 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(T2Space (sp58)) :=
  propLogic62 _ _ _ Shared01.fact668 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : TopologyByExample.DSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact216 Shared03.fact318 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic62 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic62 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic62 _ _ _ Shared03.fact301 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic62 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic62 _ _ _ Shared03.fact304 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic62 _ _ _ Shared03.fact303 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact212 Shared03.fact315 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(CompactSpace (sp58)) :=
  propLogic58 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : LocallyCompactSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact210 Shared03.fact314 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : PrespectralSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact211 Shared03.fact312 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact204 Shared03.fact310 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic58 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic62 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(Finite (sp58)) :=
  propLogic62 _ _ _ Shared03.fact320 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : ¬(Countable (sp58)) :=
  propLogic58 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : ¬(FirstCountableTopology (sp58)) :=
  propLogic62 _ _ _ Shared03.fact300 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : ¬(SecondCountableTopology (sp58)) :=
  propLogic62 _ _ _ Shared03.fact328 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(BaireSpace (sp58)) :=
  propLogic62 _ _ _ Shared03.fact306 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact170 : T0Space (sp58) :=
  propLogic70 _ _ _ Shared02.fact223 Shared03.fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact172 : ¬(T1Space (sp41)) :=
  propLogic58 _ _ _ Shared02.fact102 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact96 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact174 : ¬(T2Space (sp41)) :=
  propLogic58 _ _ _ Shared02.fact103 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact175 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic13 _ _ Shared02.fact154 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact176 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic62 _ _ _ fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact177 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact95 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact178 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact99 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact179 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic58 _ _ _ Shared02.fact82 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact180 : ¬(TopologyByExample.ScottTopologySpace (sp63)) := TopologyByExample.natUpperClosedExt_not_scottTopologySpace
private theorem fact181 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact86 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact85 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact184 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact90 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact185 : ¬(CompactSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact89 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact186 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact91 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact187 : ¬(PrespectralSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact188 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic15 _ _ Shared02.fact148 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic70 _ _ _ Shared02.fact88 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact97 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact192 : ¬(Finite (sp41)) :=
  propLogic58 _ _ _ Shared02.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact193 : Countable (sp63) :=
  propLogic15 _ _ Shared02.fact153 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact194 : Countable (sp41) :=
  propLogic70 _ _ _ Shared02.fact83 fact193 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact195 : ¬(FirstCountableTopology (sp41)) :=
  propLogic58 _ _ _ Shared02.fact81 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact196 : ¬(SecondCountableTopology (sp41)) :=
  propLogic58 _ _ _ Shared02.fact84 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact197 : ¬(BaireSpace (sp41)) :=
  propLogic58 _ _ _ Shared02.fact87 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact198 : T0Space (sp63) :=
  propLogic15 _ _ Shared02.fact160 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact199 : T0Space (sp41) :=
  propLogic70 _ _ _ Shared02.fact101 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact200 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic42 _ _ fact171 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h474 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty (sp41) := by
  have h475 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition201
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h475
  have h473 : Nonempty (sp41) := inferInstance
  exact h473
private theorem fact203 : ¬(T1Space (sp17)) :=
  have _h476 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact204 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h479 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact205 : ¬(T2Space (sp17)) :=
  have _h482 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact206 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic42 _ _ fact176 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact207 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic42 _ _ fact177 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact208 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic42 _ _ fact178 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact209 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic42 _ _ fact179 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact210 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic42 _ _ fact181 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact211 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic42 _ _ fact182 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact212 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic42 _ _ fact183 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact213 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic42 _ _ fact184 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact214 : CompactSpace (sp17) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact215 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic42 _ _ fact186 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact216 : ¬(PrespectralSpace (sp17)) :=
  propLogic42 _ _ fact187 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact217 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic47 _ _ fact189 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact218 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic42 _ _ fact190 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h511 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact220 : ¬(Finite (sp17)) :=
  propLogic42 _ _ fact192 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact221 : Countable (sp17) :=
  propLogic47 _ _ fact194 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact222 : ¬(FirstCountableTopology (sp17)) :=
  propLogic42 _ _ fact195 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact223 : ¬(SecondCountableTopology (sp17)) :=
  propLogic42 _ _ fact196 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact224 : ¬(BaireSpace (sp17)) :=
  propLogic42 _ _ fact197 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact225 : T0Space (sp17) :=
  propLogic47 _ _ fact199 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact226 : TopologyByExample.TDSpace (sp39) :=
  propLogic72 _ _ _ Shared02.fact198 Shared02.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(T1Space (sp39)) :=
  propLogic73 _ _ _ Shared02.fact312 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact228 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : ¬(T2Space (sp39)) :=
  propLogic73 _ _ _ Shared02.fact314 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact293 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact231 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact315 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact232 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic71 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact234 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic71 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic71 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact236 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic71 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic72 _ _ _ Shared02.fact212 Shared02.fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : ¬(CompactSpace (sp39)) :=
  propLogic71 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : LocallyCompactSpace (sp39) :=
  propLogic72 _ _ _ Shared02.fact210 Shared02.fact301 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : PrespectralSpace (sp39) :=
  propLogic72 _ _ _ Shared02.fact211 Shared02.fact287 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact283 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic71 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact316 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(Finite (sp39)) :=
  propLogic71 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(Countable (sp39)) :=
  propLogic71 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : FirstCountableTopology (sp39) :=
  propLogic72 _ _ _ Shared02.fact218 Shared02.fact298 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(SecondCountableTopology (sp39)) :=
  propLogic71 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(BaireSpace (sp39)) :=
  propLogic73 _ _ _ Shared02.fact280 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : T0Space (sp39) :=
  propLogic72 _ _ _ Shared02.fact223 Shared02.fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact497 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(T1Space (sp20)) :=
  propLogic62 _ _ _ Shared01.fact499 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact492 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(T2Space (sp20)) :=
  propLogic62 _ _ _ Shared01.fact500 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : TopologyByExample.DSpace (sp20) :=
  propLogic70 _ _ _ Shared01.fact597 Shared01.fact489 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact501 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact496 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic62 _ _ _ Shared01.fact479 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact494 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact480 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact482 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic70 _ _ _ Shared01.fact595 Shared01.fact487 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(CompactSpace (sp20)) :=
  propLogic58 _ _ _ Shared01.fact583 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : LocallyCompactSpace (sp20) :=
  propLogic70 _ _ _ Shared01.fact598 Shared01.fact493 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : PrespectralSpace (sp20) :=
  propLogic70 _ _ _ Shared01.fact593 Shared01.fact486 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic58 _ _ _ Shared01.fact581 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic58 _ _ _ Shared01.fact599 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact502 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(Finite (sp20)) :=
  propLogic62 _ _ _ Shared01.fact490 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty TopologyByExample.OmegaOne := by
  have h613 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h613
private theorem fact270 : ¬(Countable (sp61)) :=
  have _h614 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact491 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact271 : ¬(Countable (sp20)) :=
  propLogic58 _ _ _ fact270 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : FirstCountableTopology (sp61) :=
  propLogic61 _ _ _ Shared02.fact218 Shared03.fact501 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact273 : FirstCountableTopology (sp20) :=
  propLogic70 _ _ _ fact272 Shared01.fact491 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(SecondCountableTopology (sp61)) :=
  have _h624 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic12 _ _ Shared02.fact221 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact275 : ¬(SecondCountableTopology (sp20)) :=
  propLogic58 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(BaireSpace (sp20)) :=
  propLogic62 _ _ _ Shared01.fact481 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : T0Space (sp20) :=
  propLogic70 _ _ _ Shared01.fact601 Shared01.fact498 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : TopologyByExample.TDSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact198 Shared03.fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact279 : T1Space (sp49) :=
  propLogic72 _ _ _ Shared02.fact193 Shared03.fact520 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic73 _ _ _ Shared03.fact504 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(T2Space (sp49)) :=
  propLogic73 _ _ _ Shared03.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact282 : TopologyByExample.DSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact216 Shared03.fact495 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic73 _ _ _ Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic73 _ _ _ Shared03.fact513 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact285 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic71 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact286 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic71 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic71 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic71 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact289 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact212 Shared03.fact490 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact290 : ¬(CompactSpace (sp49)) :=
  propLogic71 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact291 : LocallyCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact210 Shared03.fact505 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact292 : PrespectralSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact211 Shared03.fact485 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact293 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic73 _ _ _ Shared03.fact478 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic71 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic73 _ _ _ Shared03.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : ¬(Finite (sp49)) :=
  propLogic71 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : ¬(Countable (sp49)) :=
  propLogic71 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact298 : FirstCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared02.fact218 Shared03.fact502 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(SecondCountableTopology (sp49)) :=
  propLogic71 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : ¬(BaireSpace (sp49)) :=
  propLogic73 _ _ _ Shared03.fact475 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : T0Space (sp49) :=
  propLogic72 _ _ _ Shared02.fact223 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact918 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty TopologyByExample.NatUpperSpace := by
  have h683 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h683
private theorem fact304 : ¬(T1Space (sp63)) :=
  have _h684 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact305 : ¬(T1Space (sp45)) :=
  propLogic62 _ _ _ fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact306 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h689 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic62 _ _ _ fact306 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact308 : ¬(T2Space (sp63)) :=
  have _h694 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact309 : ¬(T2Space (sp45)) :=
  propLogic62 _ _ _ fact308 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact310 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic62 _ _ _ fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact311 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic13 _ _ Shared02.fact161 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic62 _ _ _ fact311 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact313 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic13 _ _ Shared02.fact162 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic62 _ _ _ fact313 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact315 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic58 _ _ _ Shared03.fact890 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact317 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact893 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact318 : TopologyByExample.CSpace (sp63) :=
  propLogic15 _ _ Shared02.fact146 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : TopologyByExample.CSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact904 fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact320 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic15 _ _ Shared02.fact152 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact906 fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact322 : ¬(CompactSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact901 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact323 : LocallyCompactSpace (sp63) :=
  propLogic15 _ _ Shared02.fact151 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : LocallyCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact905 fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact325 : ¬(PrespectralSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact892 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact326 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact898 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact327 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic58 _ _ _ Shared02.fact794 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h735 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic62 _ _ _ fact328 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact330 : ¬(Finite (sp63)) :=
  propLogic13 _ _ Shared02.fact155 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact331 : ¬(Finite (sp45)) :=
  propLogic62 _ _ _ fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact332 : ¬(Countable (sp45)) :=
  propLogic58 _ _ _ Shared03.fact889 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact333 : FirstCountableTopology (sp63) :=
  propLogic15 _ _ Shared02.fact156 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : FirstCountableTopology (sp45) :=
  propLogic70 _ _ _ Shared03.fact910 fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact335 : SecondCountableTopology (sp63) :=
  propLogic15 _ _ Shared02.fact159 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : SecondCountableTopology (sp45) :=
  propLogic70 _ _ _ Shared03.fact888 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact337 : ¬(BaireSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact895 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact338 : T0Space (sp45) :=
  propLogic70 _ _ _ Shared03.fact887 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact339 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic42 _ _ fact302 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition340 : Nonempty TopologyByExample.RealScottSpace := by
  have h760 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition341 : Nonempty (sp45) := by
  have h761 : Nonempty TopologyByExample.RealScottSpace := condition340
  let : Nonempty TopologyByExample.RealScottSpace := h761
  have h759 : Nonempty (sp45) := inferInstance
  exact h759
private theorem fact342 : ¬(T1Space (sp21)) :=
  have _h762 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h765 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact344 : ¬(T2Space (sp21)) :=
  have _h768 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact345 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic42 _ _ fact310 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact346 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic42 _ _ fact312 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact347 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic42 _ _ fact314 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact348 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic42 _ _ fact315 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact349 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic42 _ _ fact316 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact350 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic42 _ _ fact317 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact351 : TopologyByExample.CSpace (sp21) :=
  propLogic47 _ _ fact319 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact352 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic47 _ _ fact321 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact353 : CompactSpace (sp21) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact354 : LocallyCompactSpace (sp21) :=
  propLogic47 _ _ fact324 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact355 : ¬(PrespectralSpace (sp21)) :=
  propLogic42 _ _ fact325 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact356 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic47 _ _ fact326 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic42 _ _ fact327 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h797 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact359 : ¬(Finite (sp21)) :=
  propLogic42 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact360 : ¬(Countable (sp21)) :=
  propLogic42 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact361 : FirstCountableTopology (sp21) :=
  propLogic47 _ _ fact334 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact362 : SecondCountableTopology (sp21) :=
  propLogic47 _ _ fact336 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact363 : ¬(BaireSpace (sp21)) :=
  propLogic42 _ _ fact337 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact364 : T0Space (sp21) :=
  propLogic47 _ _ fact338 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact365 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic49 _ _ _ Shared00.fact916 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact366 : ¬(T1Space (sp0)) :=
  propLogic49 _ _ _ Shared00.fact918 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic49 _ _ _ Shared00.fact908 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact368 : ¬(T2Space (sp0)) :=
  propLogic49 _ _ _ Shared00.fact919 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact369 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic58 _ _ _ Shared02.fact154 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact370 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ _ fact369 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact371 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic58 _ _ _ Shared02.fact161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ _ fact371 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic58 _ _ _ Shared02.fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact374 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ _ fact373 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact375 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic49 _ _ _ Shared00.fact885 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact376 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact377 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic41 _ _ _ fact376 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact378 : TopologyByExample.BSpace (sp63) :=
  propLogic15 _ _ Shared02.fact144 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : TopologyByExample.BSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact144 fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact380 : TopologyByExample.BSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact887 fact379 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact381 : TopologyByExample.CSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact146 fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact382 : TopologyByExample.CSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact895 fact381 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact152 fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact384 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact903 fact383 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact385 : ¬(CompactSpace (sp0)) :=
  propLogic49 _ _ _ Shared00.fact899 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact386 : LocallyCompactSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact151 fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact387 : LocallyCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact909 fact386 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact388 : PrespectralSpace (sp63) :=
  propLogic15 _ _ Shared02.fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : PrespectralSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact150 fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact390 : PrespectralSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact901 fact389 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact391 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact148 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact392 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic69 _ _ _ Shared00.fact898 fact391 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic49 _ _ _ Shared00.fact910 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic49 _ _ _ Shared00.fact920 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact395 : ¬(Finite (sp0)) :=
  propLogic49 _ _ _ Shared00.fact905 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact396 : ¬(Countable (sp0)) :=
  propLogic49 _ _ _ Shared00.fact904 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact397 : FirstCountableTopology (sp47) :=
  propLogic70 _ _ _ Shared02.fact156 fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact398 : FirstCountableTopology (sp0) :=
  propLogic69 _ _ _ Shared00.fact907 fact397 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact399 : SecondCountableTopology (sp47) :=
  propLogic70 _ _ _ Shared02.fact159 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact400 : SecondCountableTopology (sp0) :=
  propLogic69 _ _ _ Shared00.fact914 fact399 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact401 : ¬(BaireSpace (sp47)) :=
  propLogic58 _ _ _ Shared02.fact145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact402 : ¬(BaireSpace (sp0)) :=
  propLogic41 _ _ _ fact401 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact403 : T0Space (sp47) :=
  propLogic70 _ _ _ Shared02.fact160 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact404 : T0Space (sp0) :=
  propLogic69 _ _ _ Shared00.fact917 fact403 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact405 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact358 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact406 : ¬(T1Space (sp12)) :=
  propLogic71 _ _ _ Shared03.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact361 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact408 : ¬(T2Space (sp12)) :=
  propLogic71 _ _ _ Shared03.fact364 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact409 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic73 _ _ _ fact369 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic73 _ _ _ fact371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic73 _ _ _ fact373 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic71 _ _ _ Shared03.fact344 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic73 _ _ _ fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact414 : TopologyByExample.BSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact345 fact379 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact415 : TopologyByExample.CSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact346 fact381 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact355 fact383 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact417 : CompactSpace (sp63) :=
  propLogic15 _ _ Shared02.fact149 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact418 : CompactSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact149 fact417 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact419 : CompactSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact353 fact418 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact420 : LocallyCompactSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact347 fact386 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact421 : PrespectralSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact354 fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact422 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic72 _ _ _ Shared03.fact352 fact391 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact423 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact362 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact424 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact366 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact425 : ¬(Finite (sp12)) :=
  propLogic71 _ _ _ Shared03.fact356 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact426 : ¬(Countable (sp12)) :=
  propLogic71 _ _ _ Shared03.fact343 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact427 : FirstCountableTopology (sp12) :=
  propLogic72 _ _ _ Shared03.fact357 fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact428 : SecondCountableTopology (sp12) :=
  propLogic72 _ _ _ Shared03.fact342 fact399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact429 : ¬(BaireSpace (sp12)) :=
  propLogic73 _ _ _ fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact430 : T0Space (sp12) :=
  propLogic72 _ _ _ Shared03.fact341 fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact431 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact497 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact432 : ¬(T1Space (sp10)) :=
  propLogic49 _ _ _ Shared01.fact499 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact433 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact492 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact434 : ¬(T2Space (sp10)) :=
  propLogic49 _ _ _ Shared01.fact500 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact435 : TopologyByExample.DSpace (sp10) :=
  propLogic69 _ _ _ Shared01.fact489 Shared02.fact915 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact436 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact501 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact437 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact496 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact438 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic49 _ _ _ Shared01.fact479 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact439 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact494 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact440 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact480 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact441 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact482 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact442 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic69 _ _ _ Shared01.fact487 Shared02.fact895 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact443 : ¬(CompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared02.fact886 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact444 : LocallyCompactSpace (sp10) :=
  propLogic69 _ _ _ Shared01.fact493 Shared02.fact909 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact445 : PrespectralSpace (sp10) :=
  propLogic69 _ _ _ Shared01.fact486 Shared02.fact890 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact446 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic41 _ _ _ Shared02.fact884 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic41 _ _ _ Shared02.fact911 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact502 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact449 : ¬(Finite (sp10)) :=
  propLogic49 _ _ _ Shared01.fact490 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact450 : Countable (sp10) :=
  propLogic69 _ _ _ Shared01.fact488 Shared02.fact898 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact451 : FirstCountableTopology (sp10) :=
  propLogic69 _ _ _ Shared01.fact491 Shared02.fact905 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact452 : SecondCountableTopology (sp10) :=
  propLogic69 _ _ _ Shared01.fact495 Shared02.fact919 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact453 : ¬(BaireSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact481 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact454 : T0Space (sp10) :=
  propLogic69 _ _ _ Shared01.fact498 Shared02.fact925 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp54)))
private theorem fact455 : TopologyByExample.TDSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact151 Shared02.fact487 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact456 : ¬(T1Space (sp43)) :=
  propLogic71 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact458 : ¬(T2Space (sp43)) :=
  propLogic71 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact459 : TopologyByExample.DSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact135 Shared02.fact470 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact493 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact461 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact486 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact462 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic73 _ _ _ Shared02.fact446 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact484 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact464 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact465 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact459 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact133 Shared02.fact468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact467 : ¬(CompactSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact468 : LocallyCompactSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact132 Shared02.fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact469 : PrespectralSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact130 Shared02.fact465 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact470 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact460 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact472 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact473 : ¬(Finite (sp43)) :=
  propLogic71 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact474 : Countable (sp43) :=
  propLogic72 _ _ _ Shared03.fact134 Shared02.fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact475 : FirstCountableTopology (sp43) :=
  propLogic72 _ _ _ Shared03.fact137 Shared02.fact477 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact476 : SecondCountableTopology (sp43) :=
  propLogic72 _ _ _ Shared03.fact147 Shared02.fact485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact477 : ¬(BaireSpace (sp43)) :=
  propLogic73 _ _ _ Shared02.fact458 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact478 : T0Space (sp43) :=
  propLogic72 _ _ _ Shared03.fact150 Shared02.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact479 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact480 : ¬(T1Space (sp8)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact482 : ¬(T2Space (sp8)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact483 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic71 _ _ _ Shared02.fact154 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact484 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic62 _ _ _ fact483 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact485 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic71 _ _ _ Shared02.fact161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact486 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic62 _ _ _ fact485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact487 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic71 _ _ _ Shared02.fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact488 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic62 _ _ _ fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact489 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact490 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact158 Shared02.fact916 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact491 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic70 _ _ _ Shared02.fact868 fact490 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact492 : TopologyByExample.BSpace (sp54) :=
  propLogic46 _ _ _ Shared03.fact121 Shared03.fact568 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact493 : TopologyByExample.BSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact144 fact492 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact494 : TopologyByExample.BSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact375 fact493 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact495 : TopologyByExample.CSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact146 Shared02.fact914 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact496 : TopologyByExample.CSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact378 fact495 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact497 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact152 Shared02.fact895 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact498 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact398 fact497 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact499 : ¬(CompactSpace (sp31)) :=
  propLogic73 _ _ _ Shared02.fact886 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact500 : ¬(CompactSpace (sp8)) :=
  propLogic62 _ _ _ fact499 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact501 : LocallyCompactSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact151 Shared02.fact909 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact502 : LocallyCompactSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact379 fact501 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact503 : PrespectralSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact150 Shared02.fact890 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact504 : PrespectralSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact394 fact503 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact505 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic73 _ _ _ Shared02.fact884 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact506 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic62 _ _ _ fact505 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic73 _ _ _ Shared02.fact911 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic62 _ _ _ fact507 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact510 : ¬(Finite (sp8)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact511 : Countable (sp31) :=
  propLogic72 _ _ _ Shared02.fact153 Shared02.fact898 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact512 : Countable (sp8) :=
  propLogic70 _ _ _ Shared03.fact409 fact511 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact513 : FirstCountableTopology (sp31) :=
  propLogic72 _ _ _ Shared02.fact156 Shared02.fact905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact514 : FirstCountableTopology (sp8) :=
  propLogic70 _ _ _ Shared03.fact411 fact513 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact515 : SecondCountableTopology (sp31) :=
  propLogic72 _ _ _ Shared02.fact159 Shared02.fact919 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact516 : SecondCountableTopology (sp8) :=
  propLogic70 _ _ _ Shared03.fact410 fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact517 : ¬(BaireSpace (sp31)) :=
  propLogic71 _ _ _ Shared02.fact145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact518 : ¬(BaireSpace (sp8)) :=
  propLogic62 _ _ _ fact517 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact519 : T0Space (sp31) :=
  propLogic72 _ _ _ Shared02.fact160 Shared02.fact925 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact520 : T0Space (sp8) :=
  propLogic70 _ _ _ Shared03.fact367 fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact521 : TopologyByExample.TDSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact163 Shared00.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact522 : ¬(T1Space (sp31)) :=
  propLogic71 _ _ _ Shared02.fact164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact523 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic71 _ _ _ Shared02.fact157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact524 : ¬(T2Space (sp31)) :=
  propLogic71 _ _ _ Shared02.fact165 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact525 : AlexandrovDiscrete (sp54) :=
  propLogic46 _ _ _ Shared03.fact120 Shared03.fact566 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact526 : AlexandrovDiscrete (sp31) :=
  propLogic72 _ _ _ Shared02.fact143 fact525 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact527 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic71 _ _ _ Shared02.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact528 : ¬(Finite (sp31)) :=
  propLogic71 _ _ _ Shared02.fact155 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact529 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact530 : ¬(T1Space (sp38)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact532 : ¬(T2Space (sp38)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact533 : TopologyByExample.DSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact380 Shared02.fact470 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact534 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact493 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact535 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact486 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact536 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact537 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact484 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact459 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact540 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact398 Shared02.fact468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact541 : CompactSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact391 Shared02.fact462 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact542 : LocallyCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact379 Shared02.fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact543 : PrespectralSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact394 Shared02.fact465 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact460 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact481 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact547 : ¬(Finite (sp38)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact548 : Countable (sp38) :=
  propLogic72 _ _ _ Shared03.fact409 Shared02.fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact549 : FirstCountableTopology (sp38) :=
  propLogic72 _ _ _ Shared03.fact411 Shared02.fact477 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact550 : SecondCountableTopology (sp38) :=
  propLogic72 _ _ _ Shared03.fact410 Shared02.fact485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact551 : ¬(BaireSpace (sp38)) :=
  propLogic73 _ _ _ Shared02.fact458 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact552 : T0Space (sp38) :=
  propLogic72 _ _ _ Shared03.fact367 Shared02.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact553 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact937 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact554 : ¬(T1Space (sp2)) :=
  propLogic49 _ _ _ Shared00.fact939 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact555 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact933 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact556 : ¬(T2Space (sp2)) :=
  propLogic49 _ _ _ Shared00.fact940 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact557 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic41 _ _ _ fact369 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact558 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ _ fact371 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact559 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ _ fact373 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact560 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic49 _ _ _ Shared00.fact922 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact561 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic41 _ _ _ fact376 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact562 : TopologyByExample.BSpace (sp2) :=
  propLogic69 _ _ _ Shared00.fact923 fact379 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact563 : TopologyByExample.CSpace (sp2) :=
  propLogic69 _ _ _ Shared00.fact924 fact381 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact564 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic69 _ _ _ Shared00.fact929 fact383 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact565 : ¬(CompactSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact927 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact566 : LocallyCompactSpace (sp2) :=
  propLogic69 _ _ _ Shared00.fact934 fact386 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact567 : PrespectralSpace (sp2) :=
  propLogic69 _ _ _ Shared00.fact928 fact389 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact568 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic69 _ _ _ Shared00.fact926 fact391 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact935 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact941 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact571 : ¬(Finite (sp2)) :=
  propLogic49 _ _ _ Shared00.fact931 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact572 : Countable (sp47) :=
  propLogic70 _ _ _ Shared02.fact153 fact193 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact573 : Countable (sp2) :=
  propLogic69 _ _ _ Shared00.fact930 fact572 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact574 : FirstCountableTopology (sp2) :=
  propLogic69 _ _ _ Shared00.fact932 fact397 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact575 : SecondCountableTopology (sp2) :=
  propLogic69 _ _ _ Shared00.fact936 fact399 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact576 : ¬(BaireSpace (sp2)) :=
  propLogic41 _ _ _ fact401 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact577 : T0Space (sp2) :=
  propLogic69 _ _ _ Shared00.fact938 fact403 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact578 : TopologyByExample.TDSpace (sp63) :=
  propLogic15 _ _ Shared02.fact163 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact579 : TopologyByExample.TDSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact163 fact578 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact580 : TopologyByExample.TDSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact151 fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact581 : ¬(T1Space (sp18)) :=
  propLogic58 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic58 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact583 : ¬(T2Space (sp18)) :=
  propLogic58 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact584 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic62 _ _ _ fact369 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact585 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic62 _ _ _ fact371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact586 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic62 _ _ _ fact373 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact587 : AlexandrovDiscrete (sp63) :=
  propLogic1 _ _ Shared02.fact143 (fun _ ↦ «conditional_rule.closed-extension-alexandrov» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : AlexandrovDiscrete (sp47) :=
  propLogic70 _ _ _ Shared02.fact143 fact587 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact589 : AlexandrovDiscrete (sp18) :=
  propLogic70 _ _ _ Shared03.fact120 fact588 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic62 _ _ _ fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact591 : TopologyByExample.BSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact121 fact379 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact592 : TopologyByExample.CSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact125 fact381 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact593 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact133 fact383 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact594 : ¬(CompactSpace (sp18)) :=
  propLogic58 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact595 : LocallyCompactSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact132 fact386 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact596 : PrespectralSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact130 fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact597 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic70 _ _ _ Shared03.fact126 fact391 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic58 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic58 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact600 : ¬(Finite (sp18)) :=
  propLogic58 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact601 : Countable (sp18) :=
  propLogic70 _ _ _ Shared03.fact134 fact572 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact602 : FirstCountableTopology (sp18) :=
  propLogic70 _ _ _ Shared03.fact137 fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact603 : SecondCountableTopology (sp18) :=
  propLogic70 _ _ _ Shared03.fact147 fact399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact604 : ¬(BaireSpace (sp18)) :=
  propLogic62 _ _ _ fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact605 : T0Space (sp18) :=
  propLogic70 _ _ _ Shared03.fact150 fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact606 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact607 : ¬(T1Space (sp48)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact608 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact609 : ¬(T2Space (sp48)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact610 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact515 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact611 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact524 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact612 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact613 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact614 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact518 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact615 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact616 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact506 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact617 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic72 _ _ _ Shared03.fact398 Shared01.fact511 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact618 : CompactSpace (sp48) :=
  propLogic72 _ _ _ Shared03.fact391 Shared01.fact509 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact619 : LocallyCompactSpace (sp48) :=
  propLogic72 _ _ _ Shared03.fact379 Shared01.fact517 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact620 : PrespectralSpace (sp48) :=
  propLogic72 _ _ _ Shared03.fact394 Shared01.fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact621 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic72 _ _ _ Shared03.fact795 Shared01.fact508 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact622 : TopologicalSpace.NoetherianSpace (sp48) :=
  propLogic72 _ _ _ Shared03.fact387 Shared01.fact507 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact623 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact624 : ¬(Finite (sp48)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact625 : Countable (sp48) :=
  propLogic72 _ _ _ Shared03.fact409 Shared01.fact513 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact626 : FirstCountableTopology (sp48) :=
  propLogic72 _ _ _ Shared03.fact411 Shared01.fact516 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact627 : SecondCountableTopology (sp48) :=
  propLogic72 _ _ _ Shared03.fact410 Shared01.fact520 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact628 : ¬(BaireSpace (sp48)) :=
  propLogic73 _ _ _ Shared01.fact505 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact629 : T0Space (sp48) :=
  propLogic72 _ _ _ Shared03.fact367 Shared01.fact523 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition630 : Nonempty (CofiniteTopology ℕ) := by
  have h1343 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1343
  have h1342 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1343
    exact (inferInstance))
  exact h1342
private theorem fact631 : ¬(T1Space (sp65)) :=
  have _h1344 : Nonempty (CofiniteTopology ℕ) := condition630
  have _h1345 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic41 _ _ _ Shared02.fact164 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1348 : Nonempty (CofiniteTopology ℕ) := condition630
  have _h1349 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic51 _ _ _ Shared02.fact478 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(T2Space (sp65)) :=
  have _h1352 : Nonempty (CofiniteTopology ℕ) := condition630
  have _h1353 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic49 _ _ _ Shared02.fact491 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1356 : Nonempty (CofiniteTopology ℕ) := condition630
  have _h1357 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic49 _ _ _ Shared02.fact495 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : ¬(Finite (sp65)) :=
  have _h1360 : Nonempty (CofiniteTopology ℕ) := condition630
  have _h1361 : Nonempty TopologyByExample.NatUpperSpace := condition303
  propLogic49 _ _ _ Shared02.fact473 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact636 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact637 : ¬(T1Space (sp15)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact638 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact639 : ¬(T2Space (sp15)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact640 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic62 _ _ _ fact369 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic62 _ _ _ fact371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic62 _ _ _ fact373 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact643 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic62 _ _ _ fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact645 : TopologyByExample.BSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact375 fact379 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact646 : TopologyByExample.CSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact378 fact381 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact647 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact398 fact383 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact648 : CompactSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact391 fact418 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact649 : LocallyCompactSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact379 fact386 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact650 : PrespectralSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact394 fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact651 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact795 fact391 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact652 : TopologicalSpace.NoetherianSpace (sp63) :=
  propLogic15 _ _ Shared02.fact147 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : TopologicalSpace.NoetherianSpace (sp47) :=
  propLogic70 _ _ _ Shared02.fact147 fact652 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact654 : TopologicalSpace.NoetherianSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact387 fact653 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact655 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact656 : ¬(Finite (sp15)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact657 : Countable (sp15) :=
  propLogic70 _ _ _ Shared03.fact409 fact572 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact658 : FirstCountableTopology (sp15) :=
  propLogic70 _ _ _ Shared03.fact411 fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact659 : SecondCountableTopology (sp15) :=
  propLogic70 _ _ _ Shared03.fact410 fact399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact660 : ¬(BaireSpace (sp15)) :=
  propLogic62 _ _ _ fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact661 : T0Space (sp15) :=
  propLogic70 _ _ _ Shared03.fact367 fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact662 : ¬(T1Space (sp47)) :=
  propLogic58 _ _ _ Shared02.fact164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact663 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic58 _ _ _ Shared02.fact157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact664 : ¬(T2Space (sp47)) :=
  propLogic58 _ _ _ Shared02.fact165 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic58 _ _ _ Shared02.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact666 : ¬(Finite (sp47)) :=
  propLogic58 _ _ _ Shared02.fact155 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact667 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ Shared03.fact387 Shared02.fact147 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic49 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic42 _ _ fact171 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact670 : ¬(T1Space (sp16)) :=
  have _h1432 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1435 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact672 : ¬(T2Space (sp16)) :=
  have _h1438 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact673 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic42 _ _ fact176 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic42 _ _ fact177 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic42 _ _ fact178 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic95 _ _ fact179 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic96 _ _ _ fact181 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic42 _ _ fact182 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic42 _ _ fact183 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact680 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic42 _ _ fact184 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact681 : ¬(CompactSpace (sp16)) :=
  propLogic42 _ _ fact185 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact682 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic42 _ _ fact186 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact683 : ¬(PrespectralSpace (sp16)) :=
  propLogic42 _ _ fact187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact684 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic47 _ _ fact189 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic42 _ _ fact190 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1467 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact687 : ¬(Finite (sp16)) :=
  propLogic42 _ _ fact192 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact688 : Countable (sp16) :=
  propLogic47 _ _ fact194 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact689 : ¬(FirstCountableTopology (sp16)) :=
  propLogic42 _ _ fact195 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact690 : ¬(SecondCountableTopology (sp16)) :=
  propLogic42 _ _ fact196 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact691 : BaireSpace (sp16) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact692 : T0Space (sp16) :=
  propLogic47 _ _ fact199 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic13 _ _ fact200 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact694 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic13 _ _ fact206 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact695 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic13 _ _ fact207 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact696 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact698 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact699 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h1496 : Nonempty (sp41) := condition202
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact700 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic12 _ _ fact699 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact701 : ¬(T2Space (sp3)) :=
  propLogic26 _ _ _ fact698 fact700 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic13 _ _ fact208 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ fact209 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact210 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic13 _ _ fact211 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic13 _ _ fact212 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact707 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic13 _ _ fact213 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact708 : CompactSpace (sp3) :=
  propLogic15 _ _ fact214 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact709 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic13 _ _ fact215 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact710 : ¬(PrespectralSpace (sp3)) :=
  propLogic13 _ _ fact216 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact711 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic15 _ _ fact217 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic13 _ _ fact218 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact713 : LocallyPathConnectedSpace (sp3) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact714 : LocallyConnectedSpace (sp3) :=
  propLogic1 _ _ fact713 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact715 : CountablyCompactSpace (sp17) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp41)))
private theorem fact716 : CountablyCompactSpace (sp3) :=
  propLogic15 _ _ fact715 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact717 : ¬(FirstCountableTopology (sp3)) :=
  propLogic13 _ _ fact222 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact718 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic18 _ _ _ fact716 fact717 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact719 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic18 _ _ _ fact714 fact718 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact720 : ¬(Finite (sp3)) :=
  propLogic13 _ _ fact220 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact721 : Countable (sp3) :=
  propLogic15 _ _ fact221 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact722 : ¬(SecondCountableTopology (sp3)) :=
  propLogic13 _ _ fact223 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact723 : BaireSpace (sp3) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact724 : T0Space (sp3) :=
  propLogic15 _ _ fact225 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact725 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact423 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : ¬(T1Space (sp5)) :=
  propLogic62 _ _ _ Shared03.fact426 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(T2Space (sp5)) :=
  propLogic62 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact404 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic62 _ _ _ Shared03.fact372 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact418 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1566 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1567 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact468 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact735 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic58 _ _ _ fact734 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1572 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1573 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact467 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic58 _ _ _ fact736 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact595 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(CompactSpace (sp5)) :=
  propLogic58 _ _ _ Shared01.fact583 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : LocallyCompactSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact598 Shared03.fact417 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : PrespectralSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact593 Shared03.fact395 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic58 _ _ _ Shared01.fact581 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic58 _ _ _ Shared01.fact599 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact436 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(Finite (sp5)) :=
  propLogic62 _ _ _ Shared03.fact407 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : ¬(Countable (sp5)) :=
  propLogic62 _ _ _ Shared03.fact402 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : FirstCountableTopology (sp5) :=
  propLogic70 _ _ _ fact272 Shared03.fact412 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(SecondCountableTopology (sp5)) :=
  propLogic62 _ _ _ Shared03.fact420 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : BaireSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact580 Shared03.fact383 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : T0Space (sp5) :=
  propLogic70 _ _ _ Shared01.fact601 Shared03.fact424 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : TopologyByExample.TDSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact198 Shared00.fact490 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(T1Space (sp24)) :=
  propLogic73 _ _ _ Shared00.fact493 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic73 _ _ _ Shared00.fact478 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(T2Space (sp24)) :=
  propLogic73 _ _ _ Shared00.fact495 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic73 _ _ _ Shared00.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic73 _ _ _ Shared00.fact496 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic73 _ _ _ Shared00.fact488 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic71 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact212 Shared00.fact470 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(CompactSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : LocallyCompactSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact210 Shared00.fact479 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : PrespectralSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact211 Shared00.fact466 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic73 _ _ _ Shared00.fact461 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic73 _ _ _ Shared00.fact497 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(Finite (sp24)) :=
  propLogic71 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(Countable (sp24)) :=
  propLogic71 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : FirstCountableTopology (sp24) :=
  propLogic72 _ _ _ Shared02.fact218 Shared00.fact476 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(SecondCountableTopology (sp24)) :=
  propLogic71 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : BaireSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact202 Shared00.fact459 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : T0Space (sp24) :=
  propLogic72 _ _ _ Shared02.fact223 Shared00.fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic42 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp61) := by
  have h1655 : Nonempty TopologyByExample.OmegaOne := condition269
  let : Nonempty TopologyByExample.OmegaOne := h1655
  have h1656 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1656
  have h1654 : Nonempty (sp61) := inferInstance
  exact h1654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition777 : Nonempty (sp20) := by
  have h1657 : Nonempty (sp61) := condition776
  let : Nonempty (sp61) := h1657
  have h1653 : Nonempty (sp20) := inferInstance
  exact h1653
private theorem fact778 : ¬(T1Space (sp4)) :=
  have _h1658 : Nonempty (sp20) := condition777
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1661 : Nonempty (sp20) := condition777
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact780 : ¬(T2Space (sp4)) :=
  have _h1664 : Nonempty (sp20) := condition777
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact781 : TopologyByExample.DSpace (sp4) :=
  propLogic47 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact782 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic42 _ _ fact255 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact783 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic42 _ _ fact256 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic95 _ _ fact257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic96 _ _ _ fact258 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic42 _ _ fact259 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic42 _ _ fact260 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic47 _ _ fact261 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact789 : ¬(CompactSpace (sp4)) :=
  propLogic42 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact790 : LocallyCompactSpace (sp4) :=
  propLogic47 _ _ fact263 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact791 : PrespectralSpace (sp4) :=
  propLogic47 _ _ fact264 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic42 _ _ fact265 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic42 _ _ fact266 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1693 : Nonempty (sp20) := condition777
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact795 : ¬(Finite (sp4)) :=
  propLogic42 _ _ fact268 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact796 : ¬(Countable (sp4)) :=
  propLogic42 _ _ fact271 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact797 : FirstCountableTopology (sp4) :=
  propLogic47 _ _ fact273 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact798 : ¬(SecondCountableTopology (sp4)) :=
  propLogic42 _ _ fact275 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact799 : BaireSpace (sp4) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact800 : T0Space (sp4) :=
  propLogic47 _ _ fact277 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact801 : TopologyByExample.TDSpace (sp23) :=
  propLogic47 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition802 : Nonempty (sp49) := by
  have h1711 : Nonempty TopologyByExample.OmegaOne := condition269
  let : Nonempty TopologyByExample.OmegaOne := h1711
  have h1710 : Nonempty (sp49) := inferInstance
  exact h1710
private theorem fact803 : ¬(T1Space (sp23)) :=
  have _h1712 : Nonempty (sp49) := condition802
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact804 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1715 : Nonempty (sp49) := condition802
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact805 : ¬(T2Space (sp23)) :=
  have _h1718 : Nonempty (sp49) := condition802
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact806 : TopologyByExample.DSpace (sp23) :=
  propLogic47 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact807 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic42 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact808 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic42 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact809 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic95 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact810 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic96 _ _ _ fact286 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact811 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic42 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact812 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic42 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact813 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic47 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact814 : ¬(CompactSpace (sp23)) :=
  propLogic42 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact815 : LocallyCompactSpace (sp23) :=
  propLogic47 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact816 : PrespectralSpace (sp23) :=
  propLogic47 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact817 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic42 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact818 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic42 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact819 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1747 : Nonempty (sp49) := condition802
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact820 : ¬(Finite (sp23)) :=
  propLogic42 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact821 : ¬(Countable (sp23)) :=
  propLogic42 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact822 : FirstCountableTopology (sp23) :=
  propLogic47 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact823 : ¬(SecondCountableTopology (sp23)) :=
  propLogic42 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact824 : BaireSpace (sp23) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact825 : T0Space (sp23) :=
  propLogic47 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact826 : TopologyByExample.TDSpace (sp61) :=
  propLogic61 _ _ _ Shared02.fact198 Shared03.fact515 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact827 : T1Space (sp61) :=
  propLogic61 _ _ _ Shared02.fact193 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact828 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1766 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1767 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic63 _ _ _ Shared03.fact503 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact829 : ¬(T2Space (sp61)) :=
  have _h1770 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1771 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact521 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact830 : TopologyByExample.SoberSpace (sp61) :=
  propLogic61 _ _ _ Shared02.fact222 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact831 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact832 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1778 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1779 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact463 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact833 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1782 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1783 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic65 _ _ _ _ _ Shared03.fact508 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1786 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1787 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact461 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact835 : ¬(Finite (sp61)) :=
  have _h1790 : Nonempty TopologyByExample.OmegaOne := condition269
  have _h1791 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact496 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact836 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact837 : ¬(T1Space (sp29)) :=
  propLogic73 _ _ _ Shared03.fact426 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact839 : ¬(T2Space (sp29)) :=
  propLogic73 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact840 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact404 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact843 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic71 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic71 _ _ _ Shared02.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic71 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic71 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact212 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact848 : ¬(CompactSpace (sp29)) :=
  propLogic71 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact849 : LocallyCompactSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact210 Shared03.fact417 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact850 : PrespectralSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact211 Shared03.fact395 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact851 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact204 Shared03.fact389 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic71 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact436 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact854 : ¬(Finite (sp29)) :=
  propLogic71 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact855 : ¬(Countable (sp29)) :=
  propLogic71 _ _ _ Shared02.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : FirstCountableTopology (sp29) :=
  propLogic72 _ _ _ Shared02.fact218 Shared03.fact412 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : ¬(SecondCountableTopology (sp29)) :=
  propLogic71 _ _ _ Shared02.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : BaireSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact202 Shared03.fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : T0Space (sp29) :=
  propLogic72 _ _ _ Shared02.fact223 Shared03.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : TopologyByExample.TDSpace (sp55) :=
  propLogic70 _ _ _ Shared02.fact198 Shared02.fact394 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact861 : ¬(T1Space (sp55)) :=
  propLogic62 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic62 _ _ _ Shared03.fact415 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact863 : ¬(T2Space (sp55)) :=
  propLogic62 _ _ _ Shared03.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact864 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic62 _ _ _ Shared03.fact403 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic62 _ _ _ Shared03.fact414 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic62 _ _ _ Shared03.fact421 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic58 _ _ _ Shared02.fact197 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic62 _ _ _ Shared03.fact405 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic58 _ _ _ Shared02.fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic58 _ _ _ Shared02.fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic70 _ _ _ Shared02.fact212 Shared03.fact397 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact872 : ¬(CompactSpace (sp55)) :=
  propLogic58 _ _ _ Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact873 : LocallyCompactSpace (sp55) :=
  propLogic70 _ _ _ Shared02.fact210 Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact874 : PrespectralSpace (sp55) :=
  propLogic70 _ _ _ Shared02.fact211 Shared03.fact393 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact875 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic70 _ _ _ Shared02.fact204 Shared01.fact75 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic58 _ _ _ Shared02.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic62 _ _ _ Shared03.fact435 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact878 : ¬(Finite (sp55)) :=
  propLogic62 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact879 : ¬(Countable (sp55)) :=
  propLogic62 _ _ _ Shared03.fact401 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact880 : FirstCountableTopology (sp55) :=
  propLogic70 _ _ _ Shared02.fact218 Shared03.fact408 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact881 : ¬(SecondCountableTopology (sp55)) :=
  propLogic62 _ _ _ Shared03.fact419 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact882 : BaireSpace (sp55) :=
  propLogic70 _ _ _ Shared02.fact202 Shared03.fact377 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact883 : T0Space (sp55) :=
  propLogic70 _ _ _ Shared02.fact223 Shared03.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact884 : TopologyByExample.TDSpace (sp35) :=
  propLogic47 _ _ fact860 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition885 : Nonempty (sp55) := by
  have h1893 : Nonempty TopologyByExample.OmegaOne := condition269
  let : Nonempty TopologyByExample.OmegaOne := h1893
  have h1892 : Nonempty (sp55) := inferInstance
  exact h1892
private theorem fact886 : ¬(T1Space (sp35)) :=
  have _h1894 : Nonempty (sp55) := condition885
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact887 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1897 : Nonempty (sp55) := condition885
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact888 : ¬(T2Space (sp35)) :=
  have _h1900 : Nonempty (sp55) := condition885
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact889 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic42 _ _ fact864 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact890 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic42 _ _ fact865 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact891 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic42 _ _ fact866 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact892 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic42 _ _ fact867 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact893 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic42 _ _ fact868 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact894 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic42 _ _ fact869 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact895 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic42 _ _ fact870 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact896 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic47 _ _ fact871 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact897 : CompactSpace (sp35) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact898 : LocallyCompactSpace (sp35) :=
  propLogic47 _ _ fact873 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact899 : PrespectralSpace (sp35) :=
  propLogic47 _ _ fact874 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact900 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic47 _ _ fact875 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact901 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic42 _ _ fact876 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact902 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1929 : Nonempty (sp55) := condition885
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact903 : ¬(Finite (sp35)) :=
  propLogic42 _ _ fact878 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact904 : ¬(Countable (sp35)) :=
  propLogic42 _ _ fact879 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact905 : FirstCountableTopology (sp35) :=
  propLogic47 _ _ fact880 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact906 : ¬(SecondCountableTopology (sp35)) :=
  propLogic42 _ _ fact881 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact907 : BaireSpace (sp35) :=
  propLogic47 _ _ fact882 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact908 : T0Space (sp35) :=
  propLogic47 _ _ fact883 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact909 : TopologyByExample.TDSpace (sp64) :=
  propLogic47 _ _ Shared02.fact198 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact910 : ¬(T1Space (sp64)) :=
  have _h1946 : Nonempty TopologyByExample.OmegaOne := condition269
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1949 : Nonempty TopologyByExample.OmegaOne := condition269
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact912 : ¬(T2Space (sp64)) :=
  have _h1952 : Nonempty TopologyByExample.OmegaOne := condition269
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact913 : TopologyByExample.DSpace (sp64) :=
  propLogic47 _ _ Shared02.fact216 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact914 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic47 _ _ Shared02.fact224 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact915 : TopologyByExample.SoberSpace (sp64) :=
  propLogic47 _ _ Shared02.fact222 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic42 _ _ Shared02.fact197 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OmegaOne)))
private theorem fact917 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic42 _ _ Shared02.fact220 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic42 _ _ Shared02.fact200 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact919 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic42 _ _ Shared02.fact199 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact920 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic47 _ _ Shared02.fact212 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact921 : CompactSpace (sp64) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact922 : LocallyCompactSpace (sp64) :=
  propLogic47 _ _ Shared02.fact210 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact923 : PrespectralSpace (sp64) :=
  propLogic47 _ _ Shared02.fact211 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact924 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic47 _ _ Shared02.fact204 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic42 _ _ Shared02.fact219 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1981 : Nonempty TopologyByExample.OmegaOne := condition269
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact927 : ¬(Finite (sp64)) :=
  propLogic42 _ _ Shared02.fact217 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact928 : ¬(Countable (sp64)) :=
  propLogic42 _ _ Shared02.fact215 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact929 : FirstCountableTopology (sp64) :=
  propLogic47 _ _ Shared02.fact218 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact930 : ¬(SecondCountableTopology (sp64)) :=
  propLogic42 _ _ Shared02.fact221 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact931 : BaireSpace (sp64) :=
  propLogic47 _ _ Shared02.fact202 («conditional_rule.open-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact932 : T0Space (sp64) :=
  propLogic47 _ _ Shared02.fact223 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact933 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact934 : ¬(T1Space (sp7)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact936 : ¬(T2Space (sp7)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact937 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic62 _ _ _ Shared03.fact608 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact938 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic73 _ _ _ fact937 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact939 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic62 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact940 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic73 _ _ _ fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact941 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic62 _ _ _ Shared03.fact612 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact942 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic73 _ _ _ fact941 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact943 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition944 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2020 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2020
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h2021 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2022 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic65 _ _ _ _ _ Shared03.fact508 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic62 _ _ _ fact945 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic73 _ _ _ fact946 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h2029 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2030 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact468 («conditional_rule.product-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact949 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic62 _ _ _ fact948 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic73 _ _ _ fact949 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h2037 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact467 («conditional_rule.product-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact952 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic62 _ _ _ fact951 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic73 _ _ _ fact952 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact954 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic61 _ _ _ Shared03.fact230 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact955 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic70 _ _ _ Shared03.fact133 fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact956 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact398 fact955 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact957 : ¬(CompactSpace (sp30)) :=
  propLogic58 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact958 : ¬(CompactSpace (sp7)) :=
  propLogic73 _ _ _ fact957 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact959 : LocallyCompactSpace (sp53) :=
  propLogic61 _ _ _ Shared03.fact229 Shared03.fact488 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact960 : LocallyCompactSpace (sp30) :=
  propLogic70 _ _ _ Shared03.fact132 fact959 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact961 : LocallyCompactSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact379 fact960 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact962 : PrespectralSpace (sp53) :=
  propLogic61 _ _ _ Shared03.fact228 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact963 : PrespectralSpace (sp30) :=
  propLogic70 _ _ _ Shared03.fact130 fact962 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact964 : PrespectralSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact394 fact963 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact965 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic62 _ _ _ Shared03.fact607 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact966 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic73 _ _ _ fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic58 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic73 _ _ _ fact967 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact970 : ¬(Finite (sp7)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact971 : ¬(Countable (sp53)) :=
  have _h2079 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact491 («conditional_rule.product-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact972 : ¬(Countable (sp30)) :=
  propLogic62 _ _ _ fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact973 : ¬(Countable (sp7)) :=
  propLogic73 _ _ _ fact972 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact974 : FirstCountableTopology (sp30) :=
  propLogic70 _ _ _ Shared03.fact137 Shared03.fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact975 : FirstCountableTopology (sp7) :=
  propLogic72 _ _ _ Shared03.fact411 fact974 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact976 : SecondCountableTopology (sp30) :=
  propLogic70 _ _ _ Shared03.fact147 Shared03.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact977 : SecondCountableTopology (sp7) :=
  propLogic72 _ _ _ Shared03.fact410 fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact978 : BaireSpace (sp30) :=
  propLogic70 _ _ _ Shared03.fact123 Shared03.fact606 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact979 : BaireSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact793 fact978 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact980 : T0Space (sp30) :=
  propLogic70 _ _ _ Shared03.fact150 Shared03.fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact981 : T0Space (sp7) :=
  propLogic72 _ _ _ Shared03.fact367 fact980 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact982 : TopologyByExample.TDSpace (sp30) :=
  propLogic70 _ _ _ Shared03.fact151 Shared03.fact613 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact983 : ¬(T1Space (sp30)) :=
  propLogic58 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic58 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact985 : ¬(T2Space (sp30)) :=
  propLogic58 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact986 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h2110 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2111 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact463 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact987 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic62 _ _ _ fact986 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic58 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact989 : ¬(Finite (sp30)) :=
  propLogic58 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact990 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact991 : ¬(T1Space (sp26)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact993 : ¬(T2Space (sp26)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact994 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact608 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact995 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact996 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact612 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact997 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact998 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic62 _ _ _ fact945 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact999 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic62 _ _ _ fact948 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1000 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic62 _ _ _ fact951 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1001 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact398 fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1002 : CompactSpace (sp53) :=
  propLogic61 _ _ _ Shared03.fact227 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1003 : CompactSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact391 fact1002 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1004 : LocallyCompactSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact379 fact959 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1005 : PrespectralSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact394 fact962 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1006 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact607 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h2154 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2155 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact506 («conditional_rule.product-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic62 _ _ _ fact1007 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1010 : ¬(Finite (sp26)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1011 : ¬(Countable (sp26)) :=
  propLogic62 _ _ _ fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1012 : FirstCountableTopology (sp26) :=
  propLogic70 _ _ _ Shared03.fact411 Shared03.fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1013 : SecondCountableTopology (sp26) :=
  propLogic70 _ _ _ Shared03.fact410 Shared03.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1014 : BaireSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact793 Shared03.fact606 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1015 : T0Space (sp26) :=
  propLogic70 _ _ _ Shared03.fact367 Shared03.fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1016 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2173 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact461 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1017 : ¬(Finite (sp53)) :=
  have _h2177 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition944
  have _h2178 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition28
  propLogic62 _ _ _ Shared03.fact496 («conditional_rule.product-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1018 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic42 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1019 : ¬(T1Space (sp19)) :=
  have _h2183 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2186 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1021 : ¬(T2Space (sp19)) :=
  have _h2189 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1022 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic42 _ _ fact310 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1023 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic42 _ _ fact312 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1024 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic42 _ _ fact314 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1025 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic95 _ _ fact315 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1026 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic96 _ _ _ fact316 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic42 _ _ fact317 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1028 : TopologyByExample.CSpace (sp19) :=
  propLogic47 _ _ fact319 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1029 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic47 _ _ fact321 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1030 : ¬(CompactSpace (sp19)) :=
  propLogic42 _ _ fact322 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1031 : LocallyCompactSpace (sp19) :=
  propLogic47 _ _ fact324 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1032 : ¬(PrespectralSpace (sp19)) :=
  propLogic42 _ _ fact325 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1033 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic47 _ _ fact326 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1034 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic42 _ _ fact327 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2218 : Nonempty (sp45) := condition341
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1036 : ¬(Finite (sp19)) :=
  propLogic42 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1037 : ¬(Countable (sp19)) :=
  propLogic42 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1038 : FirstCountableTopology (sp19) :=
  propLogic47 _ _ fact334 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1039 : SecondCountableTopology (sp19) :=
  propLogic47 _ _ fact336 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1040 : BaireSpace (sp19) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1041 : T0Space (sp19) :=
  propLogic47 _ _ fact338 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1042 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact951 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1043 : ¬(T1Space (sp37)) :=
  propLogic62 _ _ _ fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1044 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic62 _ _ _ fact306 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1045 : ¬(T2Space (sp37)) :=
  propLogic62 _ _ _ fact308 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1046 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic62 _ _ _ fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1047 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic62 _ _ _ fact311 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1048 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic62 _ _ _ fact313 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1049 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic58 _ _ _ Shared03.fact938 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1051 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1052 : TopologyByExample.CSpace (sp37) :=
  propLogic70 _ _ _ Shared03.fact941 fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1053 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic70 _ _ _ Shared03.fact949 fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1054 : CompactSpace (sp37) :=
  propLogic70 _ _ _ Shared03.fact948 fact417 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1055 : LocallyCompactSpace (sp37) :=
  propLogic70 _ _ _ Shared03.fact942 fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1056 : ¬(PrespectralSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1057 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic70 _ _ _ Shared03.fact947 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic62 _ _ _ fact328 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1060 : ¬(Finite (sp37)) :=
  propLogic62 _ _ _ fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1061 : ¬(Countable (sp37)) :=
  propLogic58 _ _ _ Shared03.fact937 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1062 : FirstCountableTopology (sp37) :=
  propLogic70 _ _ _ Shared03.fact950 fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1063 : SecondCountableTopology (sp37) :=
  propLogic70 _ _ _ Shared03.fact936 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1064 : BaireSpace (sp63) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact1065 : BaireSpace (sp37) :=
  propLogic70 _ _ _ Shared03.fact946 fact1064 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1066 : T0Space (sp37) :=
  propLogic70 _ _ _ Shared03.fact935 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1067 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic58 _ _ _ Shared03.fact358 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1068 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic62 _ _ _ fact1067 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1069 : ¬(T1Space (sp11)) :=
  propLogic58 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1070 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1071 : ¬(T2Space (sp11)) :=
  propLogic58 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1072 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic62 _ _ _ fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1073 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic62 _ _ _ fact1072 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic62 _ _ _ fact311 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1075 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic62 _ _ _ fact1074 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1076 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic62 _ _ _ fact313 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1077 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic62 _ _ _ fact1076 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1078 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic58 _ _ _ Shared03.fact344 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic62 _ _ _ fact1078 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1081 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic62 _ _ _ fact1080 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1082 : TopologyByExample.BSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact345 fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1083 : TopologyByExample.BSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact121 fact1082 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1084 : TopologyByExample.CSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact346 fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1085 : TopologyByExample.CSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact125 fact1084 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1086 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact355 fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1087 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact133 fact1086 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1088 : ¬(CompactSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1089 : LocallyCompactSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact347 fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1090 : LocallyCompactSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact132 fact1089 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1091 : PrespectralSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact354 fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1092 : PrespectralSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact130 fact1091 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1093 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact352 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1094 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact126 fact1093 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1095 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1096 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1097 : ¬(Finite (sp11)) :=
  propLogic58 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1098 : ¬(Countable (sp42)) :=
  propLogic58 _ _ _ Shared03.fact343 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1099 : ¬(Countable (sp11)) :=
  propLogic62 _ _ _ fact1098 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1100 : FirstCountableTopology (sp42) :=
  propLogic70 _ _ _ Shared03.fact357 fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1101 : FirstCountableTopology (sp11) :=
  propLogic70 _ _ _ Shared03.fact137 fact1100 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1102 : SecondCountableTopology (sp42) :=
  propLogic70 _ _ _ Shared03.fact342 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1103 : SecondCountableTopology (sp11) :=
  propLogic70 _ _ _ Shared03.fact147 fact1102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1104 : BaireSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact351 fact1064 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1105 : BaireSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact123 fact1104 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1106 : T0Space (sp42) :=
  propLogic70 _ _ _ Shared03.fact341 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1107 : T0Space (sp11) :=
  propLogic70 _ _ _ Shared03.fact150 fact1106 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact1108 : ¬(T1Space (sp42)) :=
  propLogic62 _ _ _ fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic62 _ _ _ fact306 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1110 : ¬(T2Space (sp42)) :=
  propLogic62 _ _ _ fact308 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1111 : CompactSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact353 fact417 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic58 _ _ _ Shared03.fact362 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic62 _ _ _ fact328 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1114 : ¬(Finite (sp42)) :=
  propLogic62 _ _ _ fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1115 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic42 _ _ fact431 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1116 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2384 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1117 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2383 : Nonempty (CofiniteTopology ℕ) := condition630
  let : Nonempty (CofiniteTopology ℕ) := h2383
  have h2385 : Nonempty TopologyByExample.NatTopScottSpace := condition1116
  let : Nonempty TopologyByExample.NatTopScottSpace := h2385
  have h2382 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1118 : Nonempty (sp10) := by
  have h2386 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1117
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2386
  have h2381 : Nonempty (sp10) := inferInstance
  exact h2381
private theorem fact1119 : ¬(T1Space (sp1)) :=
  have _h2387 : Nonempty (sp10) := condition1118
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1120 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2390 : Nonempty (sp10) := condition1118
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1121 : ¬(T2Space (sp1)) :=
  have _h2393 : Nonempty (sp10) := condition1118
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1122 : TopologyByExample.DSpace (sp1) :=
  propLogic47 _ _ fact435 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1123 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic42 _ _ fact436 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1124 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic42 _ _ fact437 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1125 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic95 _ _ fact438 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1126 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic96 _ _ _ fact439 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1127 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic42 _ _ fact440 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic42 _ _ fact441 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1129 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic47 _ _ fact442 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1130 : ¬(CompactSpace (sp1)) :=
  propLogic42 _ _ fact443 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1131 : LocallyCompactSpace (sp1) :=
  propLogic47 _ _ fact444 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1132 : PrespectralSpace (sp1) :=
  propLogic47 _ _ fact445 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1133 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic42 _ _ fact446 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1134 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic42 _ _ fact447 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1135 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2422 : Nonempty (sp10) := condition1118
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1136 : ¬(Finite (sp1)) :=
  propLogic42 _ _ fact449 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1137 : Countable (sp1) :=
  propLogic47 _ _ fact450 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1138 : FirstCountableTopology (sp1) :=
  propLogic47 _ _ fact451 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1139 : SecondCountableTopology (sp1) :=
  propLogic47 _ _ fact452 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1140 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1141 : T0Space (sp1) :=
  propLogic47 _ _ fact454 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1142 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1143 : ¬(T1Space (sp6)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1145 : ¬(T2Space (sp6)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1146 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact901 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1147 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact931 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1148 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1150 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic70 _ _ _ Shared02.fact868 Shared02.fact917 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1151 : TopologyByExample.BSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact222 fact492 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp54)))
private theorem fact1152 : TopologyByExample.BSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact375 fact1151 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1153 : TopologyByExample.CSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact224 Shared02.fact914 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp54)))
private theorem fact1154 : TopologyByExample.CSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact378 fact1153 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1155 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact398 Shared02.fact896 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1156 : ¬(CompactSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact887 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1157 : LocallyCompactSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact379 Shared02.fact910 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1158 : PrespectralSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact394 Shared02.fact891 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1159 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact885 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact912 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1162 : ¬(Finite (sp6)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1163 : Countable (sp6) :=
  propLogic70 _ _ _ Shared03.fact409 Shared02.fact899 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1164 : FirstCountableTopology (sp6) :=
  propLogic70 _ _ _ Shared03.fact411 Shared02.fact906 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1165 : SecondCountableTopology (sp6) :=
  propLogic70 _ _ _ Shared03.fact410 Shared02.fact920 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1166 : BaireSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact793 Shared02.fact883 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1167 : T0Space (sp6) :=
  propLogic70 _ _ _ Shared03.fact367 Shared02.fact926 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1168 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1169 : ¬(T1Space (sp28)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1171 : ¬(T2Space (sp28)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1172 : TopologyByExample.DSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact380 Shared02.fact915 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1173 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact382 Shared00.fact664 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1174 : TopologyByExample.SoberSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact381 Shared00.fact647 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1176 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic72 _ _ _ Shared02.fact868 Shared02.fact916 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1177 : TopologyByExample.BSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact375 fact492 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1178 : TopologyByExample.CSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact378 Shared02.fact914 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1179 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact398 Shared02.fact895 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1180 : ¬(CompactSpace (sp28)) :=
  propLogic73 _ _ _ Shared02.fact886 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1181 : LocallyCompactSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact379 Shared02.fact909 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1182 : PrespectralSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact394 Shared02.fact890 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1183 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic73 _ _ _ Shared02.fact884 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic73 _ _ _ Shared02.fact911 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1186 : ¬(Finite (sp28)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1187 : Countable (sp28) :=
  propLogic72 _ _ _ Shared03.fact409 Shared02.fact898 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1188 : FirstCountableTopology (sp28) :=
  propLogic72 _ _ _ Shared03.fact411 Shared02.fact905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1189 : SecondCountableTopology (sp28) :=
  propLogic72 _ _ _ Shared03.fact410 Shared02.fact919 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1190 : BaireSpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact793 Shared02.fact882 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1191 : T0Space (sp28) :=
  propLogic72 _ _ _ Shared03.fact367 Shared02.fact925 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact1192 : TopologyByExample.TDSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact241 Shared00.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp54)))
private theorem fact1193 : AlexandrovDiscrete (sp25) :=
  propLogic72 _ _ _ Shared03.fact221 fact525 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp54)))
private theorem fact1194 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic42 _ _ fact529 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1195 : Nonempty (sp38) := by
  have h2544 : Nonempty TopologyByExample.NatTopScottSpace := condition1116
  let : Nonempty TopologyByExample.NatTopScottSpace := h2544
  have h2543 : Nonempty (sp38) := inferInstance
  exact h2543
private theorem fact1196 : ¬(T1Space (sp13)) :=
  have _h2545 : Nonempty (sp38) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2548 : Nonempty (sp38) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1198 : ¬(T2Space (sp13)) :=
  have _h2551 : Nonempty (sp38) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1199 : TopologyByExample.DSpace (sp13) :=
  propLogic47 _ _ fact533 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1200 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic42 _ _ fact534 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1201 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic42 _ _ fact535 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic95 _ _ fact536 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1203 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic96 _ _ _ fact537 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic42 _ _ fact538 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic42 _ _ fact539 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1206 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic47 _ _ fact540 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1207 : CompactSpace (sp13) :=
  propLogic47 _ _ fact541 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1208 : LocallyCompactSpace (sp13) :=
  propLogic47 _ _ fact542 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1209 : PrespectralSpace (sp13) :=
  propLogic47 _ _ fact543 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1210 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic42 _ _ fact544 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic42 _ _ fact545 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2580 : Nonempty (sp38) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1213 : ¬(Finite (sp13)) :=
  propLogic42 _ _ fact547 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1214 : Countable (sp13) :=
  propLogic47 _ _ fact548 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1215 : FirstCountableTopology (sp13) :=
  propLogic47 _ _ fact549 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1216 : SecondCountableTopology (sp13) :=
  propLogic47 _ _ fact550 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1217 : BaireSpace (sp13) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1218 : T0Space (sp13) :=
  propLogic47 _ _ fact552 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic62 _ _ _ Shared03.fact619 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact236 Shared03.fact650 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : TopologyByExample.BSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact222 Shared03.fact622 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : TopologyByExample.CSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact224 Shared03.fact627 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact230 Shared03.fact636 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : CompactSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact227 Shared03.fact631 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : LocallyCompactSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact229 Shared03.fact647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : PrespectralSpace (sp33) :=
  propLogic70 _ _ _ Shared03.fact228 Shared03.fact633 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact649 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : ¬(Finite (sp33)) :=
  propLogic58 _ _ _ Shared03.fact233 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : TopologyByExample.TDSpace (sp60) :=
  propLogic70 _ _ _ Shared01.fact405 Shared03.fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1230 : ¬(T1Space (sp60)) :=
  propLogic62 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact235 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1232 : ¬(T2Space (sp60)) :=
  propLogic62 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1233 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact232 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1234 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1235 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1236 : AlexandrovDiscrete (sp60) :=
  propLogic70 _ _ _ Shared03.fact620 Shared03.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic70 _ _ _ Shared02.fact959 Shared03.fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : TopologyByExample.BSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact621 Shared03.fact222 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : TopologyByExample.CSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact626 Shared03.fact224 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact635 Shared03.fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : CompactSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact630 Shared03.fact227 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : LocallyCompactSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact634 Shared03.fact229 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : PrespectralSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact632 Shared03.fact228 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic58 _ _ _ Shared03.fact628 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic58 _ _ _ Shared03.fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(Finite (sp60)) :=
  propLogic62 _ _ _ Shared03.fact233 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : Countable (sp60) :=
  propLogic70 _ _ _ Shared03.fact637 Shared03.fact231 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : FirstCountableTopology (sp60) :=
  propLogic70 _ _ _ Shared03.fact643 Shared03.fact234 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : SecondCountableTopology (sp60) :=
  propLogic70 _ _ _ Shared03.fact651 Shared03.fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : BaireSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact624 Shared03.fact223 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : T0Space (sp60) :=
  propLogic70 _ _ _ Shared03.fact656 Shared03.fact238 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1254 : ¬(T1Space (sp14)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1256 : ¬(T2Space (sp14)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1257 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic62 _ _ _ fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1258 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic73 _ _ _ fact1257 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1259 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic62 _ _ _ fact311 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1260 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic73 _ _ _ fact1259 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1261 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic62 _ _ _ fact313 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1262 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic73 _ _ _ fact1261 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1263 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1264 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic73 _ _ _ fact1264 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1266 : TopologyByExample.BSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact121 fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1267 : TopologyByExample.BSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact375 fact1266 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1268 : TopologyByExample.CSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact125 fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1269 : TopologyByExample.CSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact378 fact1268 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1270 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact133 fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1271 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact398 fact1270 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1272 : ¬(CompactSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1273 : ¬(CompactSpace (sp14)) :=
  propLogic73 _ _ _ fact1272 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1274 : LocallyCompactSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact132 fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1275 : LocallyCompactSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact379 fact1274 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1276 : PrespectralSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact130 fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1277 : PrespectralSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact394 fact1276 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1278 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact126 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1279 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact795 fact1278 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1280 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic73 _ _ _ fact1280 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1283 : ¬(Finite (sp14)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1284 : Countable (sp46) :=
  propLogic70 _ _ _ Shared03.fact134 fact193 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1285 : Countable (sp14) :=
  propLogic72 _ _ _ Shared03.fact409 fact1284 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1286 : FirstCountableTopology (sp46) :=
  propLogic70 _ _ _ Shared03.fact137 fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1287 : FirstCountableTopology (sp14) :=
  propLogic72 _ _ _ Shared03.fact411 fact1286 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1288 : SecondCountableTopology (sp46) :=
  propLogic70 _ _ _ Shared03.fact147 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1289 : SecondCountableTopology (sp14) :=
  propLogic72 _ _ _ Shared03.fact410 fact1288 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1290 : BaireSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact123 fact1064 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1291 : BaireSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact793 fact1290 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1292 : T0Space (sp46) :=
  propLogic70 _ _ _ Shared03.fact150 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1293 : T0Space (sp14) :=
  propLogic72 _ _ _ Shared03.fact367 fact1292 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1294 : TopologyByExample.TDSpace (sp46) :=
  propLogic70 _ _ _ Shared03.fact151 fact578 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1295 : ¬(T1Space (sp46)) :=
  propLogic58 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1297 : ¬(T2Space (sp46)) :=
  propLogic58 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1298 : AlexandrovDiscrete (sp46) :=
  propLogic70 _ _ _ Shared03.fact120 fact587 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1300 : ¬(Finite (sp46)) :=
  propLogic58 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1301 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1302 : ¬(T1Space (sp32)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1303 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1304 : ¬(T2Space (sp32)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1305 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact232 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1306 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic73 _ _ _ fact1305 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1307 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1308 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic73 _ _ _ fact1307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1309 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1310 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic73 _ _ _ fact1309 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1311 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1312 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact146 Shared03.fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1313 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic72 _ _ _ Shared02.fact868 fact1312 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1314 : TopologyByExample.BSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact121 Shared03.fact222 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1315 : TopologyByExample.BSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact375 fact1314 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1316 : TopologyByExample.CSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact125 Shared03.fact224 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1317 : TopologyByExample.CSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact378 fact1316 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1318 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact133 Shared03.fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1319 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact398 fact1318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1320 : ¬(CompactSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1321 : ¬(CompactSpace (sp32)) :=
  propLogic73 _ _ _ fact1320 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1322 : LocallyCompactSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact132 Shared03.fact229 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1323 : LocallyCompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact379 fact1322 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1324 : PrespectralSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact130 Shared03.fact228 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1325 : PrespectralSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact394 fact1324 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1326 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact126 Shared03.fact226 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1327 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact795 fact1326 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1329 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic73 _ _ _ fact1328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1331 : ¬(Finite (sp32)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1332 : Countable (sp59) :=
  propLogic69 _ _ _ Shared03.fact134 Shared03.fact231 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1333 : Countable (sp32) :=
  propLogic72 _ _ _ Shared03.fact409 fact1332 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1334 : FirstCountableTopology (sp59) :=
  propLogic69 _ _ _ Shared03.fact137 Shared03.fact234 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1335 : FirstCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact411 fact1334 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1336 : SecondCountableTopology (sp59) :=
  propLogic69 _ _ _ Shared03.fact147 Shared03.fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1337 : SecondCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact410 fact1336 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1338 : BaireSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact123 Shared03.fact223 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1339 : BaireSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact793 fact1338 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1340 : T0Space (sp59) :=
  propLogic69 _ _ _ Shared03.fact150 Shared03.fact238 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1341 : T0Space (sp32) :=
  propLogic72 _ _ _ Shared03.fact367 fact1340 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1342 : TopologyByExample.TDSpace (sp59) :=
  propLogic69 _ _ _ Shared03.fact151 Shared03.fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1343 : ¬(T1Space (sp59)) :=
  propLogic49 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1345 : ¬(T2Space (sp59)) :=
  propLogic49 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1346 : AlexandrovDiscrete (sp59) :=
  propLogic69 _ _ _ Shared03.fact120 Shared03.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1348 : ¬(Finite (sp59)) :=
  propLogic49 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1349 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic42 _ _ fact1301 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1350 : Nonempty (sp32) := by
  have h2858 : Nonempty TopologyByExample.NatTopScottSpace := condition1116
  let : Nonempty TopologyByExample.NatTopScottSpace := h2858
  have h2857 : Nonempty (sp32) := inferInstance
  exact h2857
private theorem fact1351 : ¬(T1Space (sp9)) :=
  have _h2859 : Nonempty (sp32) := condition1350
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1352 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2862 : Nonempty (sp32) := condition1350
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1353 : ¬(T2Space (sp9)) :=
  have _h2865 : Nonempty (sp32) := condition1350
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1354 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic42 _ _ fact1306 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1355 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic42 _ _ fact1308 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1356 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic42 _ _ fact1310 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1357 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic42 _ _ fact1311 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1358 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic47 _ _ fact1313 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1359 : TopologyByExample.BSpace (sp9) :=
  propLogic47 _ _ fact1315 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1360 : TopologyByExample.CSpace (sp9) :=
  propLogic47 _ _ fact1317 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1361 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic47 _ _ fact1319 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1362 : CompactSpace (sp9) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1363 : LocallyCompactSpace (sp9) :=
  propLogic47 _ _ fact1323 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1364 : PrespectralSpace (sp9) :=
  propLogic47 _ _ fact1325 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1365 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic47 _ _ fact1327 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1366 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic42 _ _ fact1329 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2894 : Nonempty (sp32) := condition1350
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1368 : ¬(Finite (sp9)) :=
  propLogic42 _ _ fact1331 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1369 : Countable (sp9) :=
  propLogic47 _ _ fact1333 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1370 : FirstCountableTopology (sp9) :=
  propLogic47 _ _ fact1335 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1371 : SecondCountableTopology (sp9) :=
  propLogic47 _ _ fact1337 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1372 : BaireSpace (sp9) :=
  propLogic47 _ _ fact1339 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1373 : T0Space (sp9) :=
  propLogic47 _ _ fact1341 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1374 : TopologyByExample.TDSpace (sp40) :=
  propLogic47 _ _ fact1342 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1375 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2912 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2912
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1376 : Nonempty (sp59) := by
  have h2913 : Nonempty TopologyByExample.KhalimskyLine := condition1375
  let : Nonempty TopologyByExample.KhalimskyLine := h2913
  have h2911 : Nonempty (sp59) := inferInstance
  exact h2911
private theorem fact1377 : ¬(T1Space (sp40)) :=
  have _h2914 : Nonempty (sp59) := condition1376
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1378 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2917 : Nonempty (sp59) := condition1376
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1379 : ¬(T2Space (sp40)) :=
  have _h2920 : Nonempty (sp59) := condition1376
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1380 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic42 _ _ fact1305 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1381 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic42 _ _ fact1307 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1382 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic42 _ _ fact1309 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1383 : AlexandrovDiscrete (sp40) :=
  propLogic47 _ _ fact1346 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1384 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic47 _ _ fact1312 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1385 : TopologyByExample.BSpace (sp40) :=
  propLogic47 _ _ fact1314 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1386 : TopologyByExample.CSpace (sp40) :=
  propLogic47 _ _ fact1316 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1387 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic47 _ _ fact1318 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1388 : CompactSpace (sp40) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1389 : LocallyCompactSpace (sp40) :=
  propLogic47 _ _ fact1322 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1390 : PrespectralSpace (sp40) :=
  propLogic47 _ _ fact1324 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1391 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic47 _ _ fact1326 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1392 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic42 _ _ fact1328 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1393 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2949 : Nonempty (sp59) := condition1376
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1394 : ¬(Finite (sp40)) :=
  propLogic42 _ _ fact1348 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1395 : Countable (sp40) :=
  propLogic47 _ _ fact1332 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1396 : FirstCountableTopology (sp40) :=
  propLogic47 _ _ fact1334 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1397 : SecondCountableTopology (sp40) :=
  propLogic47 _ _ fact1336 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1398 : BaireSpace (sp40) :=
  propLogic47 _ _ fact1338 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1399 : T0Space (sp40) :=
  propLogic47 _ _ fact1340 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1400 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic42 _ _ fact606 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1401 : Nonempty (sp48) := by
  have h2967 : Nonempty TopologyByExample.NatTopScottSpace := condition1116
  let : Nonempty TopologyByExample.NatTopScottSpace := h2967
  have h2966 : Nonempty (sp48) := inferInstance
  exact h2966
private theorem fact1402 : ¬(T1Space (sp22)) :=
  have _h2968 : Nonempty (sp48) := condition1401
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1403 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2971 : Nonempty (sp48) := condition1401
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1404 : ¬(T2Space (sp22)) :=
  have _h2974 : Nonempty (sp48) := condition1401
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1405 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic42 _ _ fact610 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic42 _ _ fact611 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic42 _ _ fact612 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1408 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic95 _ _ fact613 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1409 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic96 _ _ _ fact614 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1410 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic42 _ _ fact615 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1411 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic42 _ _ fact616 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1412 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic47 _ _ fact617 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1413 : CompactSpace (sp22) :=
  propLogic47 _ _ fact618 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1414 : LocallyCompactSpace (sp22) :=
  propLogic47 _ _ fact619 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1415 : PrespectralSpace (sp22) :=
  propLogic47 _ _ fact620 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1416 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic47 _ _ fact621 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1417 : TopologicalSpace.NoetherianSpace (sp22) :=
  propLogic47 _ _ fact622 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1418 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3003 : Nonempty (sp48) := condition1401
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1419 : ¬(Finite (sp22)) :=
  propLogic42 _ _ fact624 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1420 : Countable (sp22) :=
  propLogic47 _ _ fact625 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1421 : FirstCountableTopology (sp22) :=
  propLogic47 _ _ fact626 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1422 : SecondCountableTopology (sp22) :=
  propLogic47 _ _ fact627 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1423 : BaireSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1424 : T0Space (sp22) :=
  propLogic47 _ _ fact629 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1425 : TopologyByExample.TDSpace (sp51) :=
  propLogic47 _ _ Shared01.fact522 («conditional_rule.closed-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1426 : Nonempty (sp65) := by
  have h3021 : Nonempty (CofiniteTopology ℕ) := condition630
  let : Nonempty (CofiniteTopology ℕ) := h3021
  have h3022 : Nonempty TopologyByExample.NatUpperSpace := condition303
  let : Nonempty TopologyByExample.NatUpperSpace := h3022
  have h3020 : Nonempty (sp65) := inferInstance
  exact h3020
private theorem fact1427 : ¬(T1Space (sp51)) :=
  have _h3023 : Nonempty (sp65) := condition1426
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1428 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3026 : Nonempty (sp65) := condition1426
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1429 : ¬(T2Space (sp51)) :=
  have _h3029 : Nonempty (sp65) := condition1426
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1430 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic42 _ _ Shared01.fact515 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1431 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic42 _ _ Shared01.fact524 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1432 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic42 _ _ Shared01.fact521 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1433 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic95 _ _ Shared01.fact503 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1434 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic96 _ _ _ Shared01.fact518 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1435 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic42 _ _ Shared01.fact504 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1436 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic42 _ _ Shared01.fact506 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1437 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic47 _ _ Shared01.fact511 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1438 : CompactSpace (sp51) :=
  propLogic47 _ _ Shared01.fact509 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1439 : LocallyCompactSpace (sp51) :=
  propLogic47 _ _ Shared01.fact517 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1440 : PrespectralSpace (sp51) :=
  propLogic47 _ _ Shared01.fact510 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1441 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic47 _ _ Shared01.fact508 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1442 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic47 _ _ Shared01.fact507 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1443 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3058 : Nonempty (sp65) := condition1426
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1444 : ¬(Finite (sp51)) :=
  propLogic42 _ _ fact635 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1445 : Countable (sp51) :=
  propLogic47 _ _ Shared01.fact513 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1446 : FirstCountableTopology (sp51) :=
  propLogic47 _ _ Shared01.fact516 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1447 : SecondCountableTopology (sp51) :=
  propLogic47 _ _ Shared01.fact520 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1448 : BaireSpace (sp51) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1449 : T0Space (sp51) :=
  propLogic47 _ _ Shared01.fact523 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1450 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1451 : ¬(T1Space (sp44)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1453 : ¬(T2Space (sp44)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1454 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic62 _ _ _ fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic62 _ _ _ fact311 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic62 _ _ _ fact313 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1458 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic62 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1459 : TopologyByExample.BSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact375 fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1460 : TopologyByExample.CSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact378 fact318 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1461 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact398 fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1462 : CompactSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact391 fact417 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1463 : LocallyCompactSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact379 fact323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1464 : PrespectralSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact394 fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1465 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact795 fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1466 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact387 fact652 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1467 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1468 : ¬(Finite (sp44)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1469 : Countable (sp44) :=
  propLogic70 _ _ _ Shared03.fact409 fact193 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1470 : FirstCountableTopology (sp44) :=
  propLogic70 _ _ _ Shared03.fact411 fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1471 : SecondCountableTopology (sp44) :=
  propLogic70 _ _ _ Shared03.fact410 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1472 : BaireSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact793 fact1064 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1473 : T0Space (sp44) :=
  propLogic70 _ _ _ Shared03.fact367 fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1474 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic49 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1475 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic69 _ _ _ Shared02.fact868 Shared03.fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1476 : TopologyByExample.BSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact375 Shared03.fact222 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1477 : TopologyByExample.CSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact378 Shared03.fact224 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1478 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact398 Shared03.fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1479 : CompactSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact391 Shared03.fact227 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1480 : LocallyCompactSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact379 Shared03.fact229 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1481 : PrespectralSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact394 Shared03.fact228 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1482 : TopologicalSpace.NoetherianSpace (sp57) :=
  propLogic69 _ _ _ Shared03.fact387 Shared03.fact225 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1483 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
-- 10001110000000000000000: product(misra-sparse-limit, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact0, fact3, fact4, fact5, fact6, fact8, fact7, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (113 : Nat).testBit i.val) :=
  Core.mk_realises 113 (dec_true fact0) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_true fact8) (dec_true fact7) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact25, realises9⟩
-- 11001110000000000000000: product(misra-sparse-limit, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact26, fact27, fact29, fact30, fact31, fact33, fact32, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (115 : Nat).testBit i.val) :=
  Core.mk_realises 115 (dec_true fact26) (dec_true fact27) (dec_false fact29) (dec_false fact30) (dec_true fact31) (dec_true fact33) (dec_true fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (115 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact50, realises10⟩
-- 10001000000101100000000: sum(omega-one, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (26641 : Nat).testBit i.val) :=
  Core.mk_realises 26641 (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact74, realises46⟩
-- 11001000000101100000000: sum(omega-one, product(almost-disjoint-noetherian-nat, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26643 : Nat).testBit i.val) :=
  Core.mk_realises 26643 (dec_true fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26643 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact98, realises47⟩
-- 10001110000010010000000: open-extension(misra-sparse-limit)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) := ⟨fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)) = (fun i ↦ (36977 : Nat).testBit i.val) :=
  Core.mk_realises 36977 (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)), inferInstance, fact122, realises84⟩
-- 10001000000101110000000: sum(omega-one, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (59409 : Nat).testBit i.val) :=
  Core.mk_realises 59409 (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact146, realises109⟩
-- 11001000000101110000000: sum(omega-one, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (59411 : Nat).testBit i.val) :=
  Core.mk_realises 59411 (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_true fact160) (dec_true fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59411 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact170, realises110⟩
-- 00000000000000010001000: sum(johnstone-dcpo, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact171, fact172, fact173, fact174, fact176, fact177, fact178, fact179, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact189, fact190, fact191, fact192, fact194, fact195, fact196, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (557056 : Nat).testBit i.val) :=
  Core.mk_realises 557056 (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact199, realises166⟩
-- 00000000000010010001000: open-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact200, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (561152 : Nat).testBit i.val) :=
  Core.mk_realises 561152 (dec_false fact200) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact225, realises182⟩
-- 10000000000101100000100: sum(omega-one, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness244 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises244 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  Core.mk_realises 1075201 (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact249, realises244⟩
-- 00001000000101100000100: sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness245 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact271, fact273, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises245 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1075216 : Nat).testBit i.val) :=
  Core.mk_realises 1075216 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact271) (dec_true fact273) (dec_false fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075216 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact277, realises245⟩
-- 11001000000101100000100: sum(omega-one, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness247 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises247 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  Core.mk_realises 1075219 (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact301, realises247⟩
-- 00000000001101010000110: sum(real-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness393 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact302, fact305, fact307, fact309, fact310, fact312, fact314, fact315, fact316, fact317, fact319, fact321, fact322, fact324, fact325, fact326, fact327, fact329, fact331, fact332, fact334, fact336, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises393 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  Core.mk_realises 3189760 (dec_false fact302) (dec_false fact305) (dec_false fact307) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact319) (dec_true fact321) (dec_false fact322) (dec_true fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_true fact334) (dec_true fact336) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact338, realises393⟩
-- 00000000001111010000110: open-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness401 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact339, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises401 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  Core.mk_realises 3193856 (dec_false fact339) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact364, realises401⟩
-- 00000000011101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness409 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact365, fact366, fact367, fact368, fact370, fact372, fact374, fact375, fact377, fact380, fact382, fact384, fact385, fact387, fact390, fact392, fact393, fact394, fact395, fact396, fact398, fact400, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises409 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  Core.mk_realises 3206656 (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact370) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact377) (dec_true fact380) (dec_true fact382) (dec_true fact384) (dec_false fact385) (dec_true fact387) (dec_true fact390) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact398) (dec_true fact400) (dec_false fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact404, realises409⟩
-- 00000000011111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness417 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises417 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  Core.mk_realises 3210752 (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_true fact415) (dec_true fact416) (dec_true fact419) (dec_true fact420) (dec_true fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact430, realises417⟩
-- 00001000000101100001110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness436 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises436 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  Core.mk_realises 3696656 (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow436 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact454, realises436⟩
-- 10001000000101100001110: sum(khalimsky-line, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness437 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises437 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  Core.mk_realises 3696657 (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_true fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_false fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow437 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact478, realises437⟩
-- 00000000111101100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness442 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact479, fact480, fact481, fact482, fact484, fact486, fact488, fact489, fact491, fact494, fact496, fact498, fact500, fact502, fact504, fact506, fact508, fact509, fact510, fact512, fact514, fact516, fact518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises442 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  Core.mk_realises 3698432 (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact489) (dec_true fact491) (dec_true fact494) (dec_true fact496) (dec_true fact498) (dec_false fact500) (dec_true fact502) (dec_true fact504) (dec_false fact506) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact512) (dec_true fact514) (dec_true fact516) (dec_false fact518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow442 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact520, realises442⟩
-- 10000001111101100001110: sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness443 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact521, fact522, fact523, fact524, fact483, fact485, fact487, fact526, fact490, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact507, fact527, fact528, fact511, fact513, fact515, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises443 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  Core.mk_realises 3698561 (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_true fact526) (dec_true fact490) (dec_true fact493) (dec_true fact495) (dec_true fact497) (dec_false fact499) (dec_true fact501) (dec_true fact503) (dec_false fact505) (dec_false fact507) (dec_false fact527) (dec_false fact528) (dec_true fact511) (dec_true fact513) (dec_true fact515) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow443 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact519, realises443⟩
-- 00001000000111100001110: sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness446 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises446 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  Core.mk_realises 3700752 (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_true fact541) (dec_true fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_false fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow446 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact552, realises446⟩
-- 10001000000111100001110: product(cofinite-naturals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness447 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared02.fact487, Shared02.fact490, Shared02.fact479, Shared02.fact492, Shared02.fact470, Shared02.fact493, Shared02.fact486, Shared02.fact446, Shared02.fact484, Shared02.fact453, Shared02.fact459, Shared02.fact468, Shared02.fact462, Shared02.fact480, Shared02.fact465, Shared02.fact460, Shared02.fact481, Shared02.fact496, Shared02.fact474, Shared02.fact469, Shared02.fact477, Shared02.fact485, Shared02.fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises447 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  Core.mk_realises 3700753 (dec_true Shared02.fact487) (dec_false Shared02.fact490) (dec_false Shared02.fact479) (dec_false Shared02.fact492) (dec_true Shared02.fact470) (dec_false Shared02.fact493) (dec_false Shared02.fact486) (dec_false Shared02.fact446) (dec_false Shared02.fact484) (dec_false Shared02.fact453) (dec_false Shared02.fact459) (dec_true Shared02.fact468) (dec_true Shared02.fact462) (dec_true Shared02.fact480) (dec_true Shared02.fact465) (dec_false Shared02.fact460) (dec_false Shared02.fact481) (dec_false Shared02.fact496) (dec_false Shared02.fact474) (dec_true Shared02.fact469) (dec_true Shared02.fact477) (dec_true Shared02.fact485) (dec_false Shared02.fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow447 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact489, realises447⟩
-- 00000000011101110001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness474 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact573, fact574, fact575, fact576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises474 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  Core.mk_realises 3730944 (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_true fact563) (dec_true fact564) (dec_false fact565) (dec_true fact566) (dec_true fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact573) (dec_true fact574) (dec_true fact575) (dec_false fact576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow474 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact577, realises474⟩
-- 10000001011101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness475 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises475 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  Core.mk_realises 3731073 (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact589) (dec_false fact590) (dec_true fact591) (dec_true fact592) (dec_true fact593) (dec_false fact594) (dec_true fact595) (dec_true fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_true fact602) (dec_true fact603) (dec_false fact604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow475 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact605, realises475⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617) (dec_true fact618) (dec_true fact619) (dec_true fact620) (dec_true fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_true fact626) (dec_true fact627) (dec_false fact628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact629, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact522, fact631, fact632, fact633, Shared01.fact515, Shared01.fact524, Shared01.fact521, Shared01.fact503, Shared01.fact518, Shared01.fact504, Shared01.fact506, Shared01.fact511, Shared01.fact509, Shared01.fact517, Shared01.fact510, Shared01.fact508, Shared01.fact507, fact634, fact635, Shared01.fact513, Shared01.fact516, Shared01.fact520, Shared01.fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared01.fact522) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false Shared01.fact515) (dec_false Shared01.fact524) (dec_false Shared01.fact521) (dec_false Shared01.fact503) (dec_false Shared01.fact518) (dec_false Shared01.fact504) (dec_false Shared01.fact506) (dec_true Shared01.fact511) (dec_true Shared01.fact509) (dec_true Shared01.fact517) (dec_true Shared01.fact510) (dec_true Shared01.fact508) (dec_true Shared01.fact507) (dec_false fact634) (dec_false fact635) (dec_true Shared01.fact513) (dec_true Shared01.fact516) (dec_true Shared01.fact520) (dec_false Shared01.fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact523, realises489⟩
-- 00000000011111111001110: sum(nat-top-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness494 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact654, fact655, fact656, fact657, fact658, fact659, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises494 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  Core.mk_realises 3800576 (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_true fact646) (dec_true fact647) (dec_true fact648) (dec_true fact649) (dec_true fact650) (dec_true fact651) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow494 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact661, realises494⟩
-- 10000001011111111001110: sum(nat-upper-alexandrov, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness495 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact579, fact662, fact663, fact664, fact369, fact371, fact373, fact588, fact376, fact379, fact381, fact383, fact418, fact386, fact389, fact391, fact653, fact665, fact666, fact572, fact397, fact399, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises495 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  Core.mk_realises 3800705 (dec_true fact579) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact369) (dec_false fact371) (dec_false fact373) (dec_true fact588) (dec_false fact376) (dec_true fact379) (dec_true fact381) (dec_true fact383) (dec_true fact418) (dec_true fact386) (dec_true fact389) (dec_true fact391) (dec_true fact653) (dec_false fact665) (dec_false fact666) (dec_true fact572) (dec_true fact397) (dec_true fact399) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow495 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact403, realises495⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact872, Shared02.fact874, Shared02.fact866, Shared02.fact875, Shared02.fact864, Shared02.fact876, Shared02.fact871, Shared02.fact854, Shared02.fact869, Shared02.fact855, Shared02.fact857, Shared02.fact862, Shared02.fact860, Shared02.fact867, Shared02.fact861, Shared02.fact859, fact667, Shared02.fact879, fact668, Shared02.fact863, Shared02.fact865, Shared02.fact870, Shared02.fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared02.fact872) (dec_false Shared02.fact874) (dec_false Shared02.fact866) (dec_false Shared02.fact875) (dec_false Shared02.fact864) (dec_false Shared02.fact876) (dec_false Shared02.fact871) (dec_false Shared02.fact854) (dec_true Shared02.fact869) (dec_true Shared02.fact855) (dec_true Shared02.fact857) (dec_true Shared02.fact862) (dec_true Shared02.fact860) (dec_true Shared02.fact867) (dec_true Shared02.fact861) (dec_true Shared02.fact859) (dec_true fact667) (dec_false Shared02.fact879) (dec_false fact668) (dec_true Shared02.fact863) (dec_true Shared02.fact865) (dec_true Shared02.fact870) (dec_false Shared02.fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact873, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared02.fact163, Shared02.fact164, Shared02.fact157, Shared02.fact165, Shared02.fact154, Shared02.fact161, Shared02.fact162, Shared02.fact143, Shared02.fact158, Shared02.fact144, Shared02.fact146, Shared02.fact152, Shared02.fact149, Shared02.fact151, Shared02.fact150, Shared02.fact148, Shared02.fact147, Shared02.fact167, Shared02.fact155, Shared02.fact153, Shared02.fact156, Shared02.fact159, Shared02.fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared02.fact163) (dec_false Shared02.fact164) (dec_false Shared02.fact157) (dec_false Shared02.fact165) (dec_false Shared02.fact154) (dec_false Shared02.fact161) (dec_false Shared02.fact162) (dec_true Shared02.fact143) (dec_true Shared02.fact158) (dec_true Shared02.fact144) (dec_true Shared02.fact146) (dec_true Shared02.fact152) (dec_true Shared02.fact149) (dec_true Shared02.fact151) (dec_true Shared02.fact150) (dec_true Shared02.fact148) (dec_true Shared02.fact147) (dec_false Shared02.fact167) (dec_false Shared02.fact155) (dec_true Shared02.fact153) (dec_true Shared02.fact156) (dec_true Shared02.fact159) (dec_false Shared02.fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared02.fact160, realises497⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact692, realises703⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact693, fact695, fact697, fact701, fact694, fact696, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact719, fact720, fact721, fact717, fact722, fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact693) (dec_false fact695) (dec_false fact697) (dec_false fact701) (dec_false fact694) (dec_false fact696) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_false fact717) (dec_false fact722) (dec_true fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact724, realises716⟩
-- 00000000000101100000101: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness780 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact735, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises780 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  Core.mk_realises 5269504 (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact735) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_true fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow780 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact750, realises780⟩
-- 10000000000101100000101: sum(omega-one, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness781 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises781 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  Core.mk_realises 5269505 (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_true fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow781 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact774, realises781⟩
-- 00001000000101100000101: closed-extension(sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness782 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact775, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises782 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  Core.mk_realises 5269520 (dec_false fact775) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_true fact799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow782 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact800, realises782⟩
-- 10001000000101100000101: closed-extension(sum(omega-one, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness783 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact801, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises783 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  Core.mk_realises 5269521 (dec_true fact801) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow783 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact825, realises783⟩
-- 11001110000101100000101: product(omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness786 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact826, fact827, fact828, fact829, Shared01.fact597, fact831, fact830, fact832, fact833, fact734, fact736, Shared01.fact595, Shared01.fact583, Shared01.fact598, Shared01.fact593, Shared01.fact581, Shared01.fact599, fact834, fact835, fact270, fact272, fact274, Shared01.fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises786 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  Core.mk_realises 5269619 (dec_true fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_true Shared01.fact597) (dec_true fact831) (dec_true fact830) (dec_false fact832) (dec_false fact833) (dec_false fact734) (dec_false fact736) (dec_true Shared01.fact595) (dec_false Shared01.fact583) (dec_true Shared01.fact598) (dec_true Shared01.fact593) (dec_false Shared01.fact581) (dec_false Shared01.fact599) (dec_false fact834) (dec_false fact835) (dec_false fact270) (dec_true fact272) (dec_false fact274) (dec_true Shared01.fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow786 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact601, realises786⟩
-- 00000000000101110000101: sum(omega-one, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness849 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises849 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  Core.mk_realises 5302272 (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_true fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow849 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact859, realises849⟩
-- 10000000000101110000101: sum(omega-one, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness850 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises850 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  Core.mk_realises 5302273 (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow850 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact883, realises850⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact884, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true fact884) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_true fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact908, realises864⟩
-- 10001110000111110000101: open-extension(omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness868 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) := ⟨fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises868 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)) = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  Core.mk_realises 5306481 (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_true fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow868 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)), inferInstance, fact932, realises868⟩
-- 11111110000101110100101: omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness885 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) ∧ (T1Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.OmegaOne) ∧ (T2Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOne) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) ∧ (¬(CompactSpace TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOne) ∧ (PrespectralSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOne) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace TopologyByExample.OmegaOne) ∧ (¬(Finite TopologyByExample.OmegaOne)) ∧ (¬(Countable TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology TopologyByExample.OmegaOne) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOne)) ∧ (BaireSpace TopologyByExample.OmegaOne) := ⟨Shared02.fact198, Shared02.fact193, Shared02.fact203, Shared02.fact192, Shared02.fact216, Shared02.fact224, Shared02.fact222, Shared02.fact197, Shared02.fact220, Shared02.fact200, Shared02.fact199, Shared02.fact212, Shared02.fact205, Shared02.fact210, Shared02.fact211, Shared02.fact204, Shared02.fact219, Shared02.fact208, Shared02.fact217, Shared02.fact215, Shared02.fact218, Shared02.fact221, Shared02.fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises885 : Core.studyRow (TopologyByExample.OmegaOne) = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  Core.mk_realises 5433471 (dec_true Shared02.fact198) (dec_true Shared02.fact193) (dec_true Shared02.fact203) (dec_true Shared02.fact192) (dec_true Shared02.fact216) (dec_true Shared02.fact224) (dec_true Shared02.fact222) (dec_false Shared02.fact197) (dec_false Shared02.fact220) (dec_false Shared02.fact200) (dec_false Shared02.fact199) (dec_true Shared02.fact212) (dec_false Shared02.fact205) (dec_true Shared02.fact210) (dec_true Shared02.fact211) (dec_true Shared02.fact204) (dec_false Shared02.fact219) (dec_true Shared02.fact208) (dec_false Shared02.fact217) (dec_false Shared02.fact215) (dec_true Shared02.fact218) (dec_false Shared02.fact221) (dec_true Shared02.fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow885 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOne), inferInstance, Shared02.fact223, realises885⟩
-- 00000000000101100000111: sum(nat-top-scott, sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness927 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact933, fact934, fact935, fact936, fact938, fact940, fact942, fact943, fact947, fact950, fact953, fact956, fact958, fact961, fact964, fact966, fact968, fact969, fact970, fact973, fact975, fact977, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises927 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  Core.mk_realises 7366656 (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact938) (dec_false fact940) (dec_false fact942) (dec_false fact943) (dec_false fact947) (dec_false fact950) (dec_false fact953) (dec_true fact956) (dec_false fact958) (dec_true fact961) (dec_true fact964) (dec_false fact966) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact973) (dec_true fact975) (dec_true fact977) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow927 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact981, realises927⟩
-- 10000000000101100000111: sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness928 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact982, fact983, fact984, fact985, fact937, fact939, fact941, fact987, fact946, fact949, fact952, fact955, fact957, fact960, fact963, fact965, fact967, fact988, fact989, fact972, fact974, fact976, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises928 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  Core.mk_realises 7366657 (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact937) (dec_false fact939) (dec_false fact941) (dec_false fact987) (dec_false fact946) (dec_false fact949) (dec_false fact952) (dec_true fact955) (dec_false fact957) (dec_true fact960) (dec_true fact963) (dec_false fact965) (dec_false fact967) (dec_false fact988) (dec_false fact989) (dec_false fact972) (dec_true fact974) (dec_true fact976) (dec_true fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow928 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact980, realises928⟩
-- 00000000000111100000111: sum(nat-top-scott, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness939 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1003, fact1004, fact1005, fact1006, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises939 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  Core.mk_realises 7370752 (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_true fact1003) (dec_true fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_true fact1013) (dec_true fact1014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow939 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1015, realises939⟩
-- 10000000000111100000111: product(nat-two-tops-alexandrov, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness940 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared03.fact613, Shared03.fact615, Shared03.fact610, Shared03.fact616, Shared03.fact608, Shared03.fact617, Shared03.fact612, fact986, fact945, fact948, fact951, fact954, fact1002, fact959, fact962, Shared03.fact607, fact1007, fact1016, fact1017, fact971, Shared03.fact609, Shared03.fact611, Shared03.fact606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises940 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  Core.mk_realises 7370753 (dec_true Shared03.fact613) (dec_false Shared03.fact615) (dec_false Shared03.fact610) (dec_false Shared03.fact616) (dec_false Shared03.fact608) (dec_false Shared03.fact617) (dec_false Shared03.fact612) (dec_false fact986) (dec_false fact945) (dec_false fact948) (dec_false fact951) (dec_true fact954) (dec_true fact1002) (dec_true fact959) (dec_true fact962) (dec_false Shared03.fact607) (dec_false fact1007) (dec_false fact1016) (dec_false fact1017) (dec_false fact971) (dec_true Shared03.fact609) (dec_true Shared03.fact611) (dec_true Shared03.fact606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow940 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact614, realises940⟩
-- 00000000001101010000111: closed-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness975 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises975 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  Core.mk_realises 7384064 (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_true fact1039) (dec_true fact1040)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow975 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1041, realises975⟩
-- 00000000001111010000111: sum(unit-interval-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness987 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1065⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises987 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  Core.mk_realises 7388160 (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_true fact1063) (dec_true fact1065)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow987 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1066, realises987⟩
-- 00000000011101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness998 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1068, fact1069, fact1070, fact1071, fact1073, fact1075, fact1077, fact1079, fact1081, fact1083, fact1085, fact1087, fact1088, fact1090, fact1092, fact1094, fact1095, fact1096, fact1097, fact1099, fact1101, fact1103, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises998 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  Core.mk_realises 7400960 (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1073) (dec_false fact1075) (dec_false fact1077) (dec_false fact1079) (dec_false fact1081) (dec_true fact1083) (dec_true fact1085) (dec_true fact1087) (dec_false fact1088) (dec_true fact1090) (dec_true fact1092) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1099) (dec_true fact1101) (dec_true fact1103) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow998 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1107, realises998⟩
-- 00000000011111110000111: sum(power-nat-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1009 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1067, fact1108, fact1109, fact1110, fact1072, fact1074, fact1076, fact1078, fact1080, fact1082, fact1084, fact1086, fact1111, fact1089, fact1091, fact1093, fact1112, fact1113, fact1114, fact1098, fact1100, fact1102, fact1104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1009 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  Core.mk_realises 7405056 (dec_false fact1067) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1072) (dec_false fact1074) (dec_false fact1076) (dec_false fact1078) (dec_false fact1080) (dec_true fact1082) (dec_true fact1084) (dec_true fact1086) (dec_true fact1111) (dec_true fact1089) (dec_true fact1091) (dec_true fact1093) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1098) (dec_true fact1100) (dec_true fact1102) (dec_true fact1104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1009 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1106, realises1009⟩
-- 00001000000101100001111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1030 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1115, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1030 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  Core.mk_realises 7890960 (dec_false fact1115) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1030 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1141, realises1030⟩
-- 00000000111101100001111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1039 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1152, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1039 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  Core.mk_realises 7892736 (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1152) (dec_true fact1154) (dec_true fact1155) (dec_false fact1156) (dec_true fact1157) (dec_true fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1165) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1039 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1167, realises1039⟩
-- 00001110111101100001111: sum(nat-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1040 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1040 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  Core.mk_realises 7892848 (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_true fact1173) (dec_true fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1040 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1191, realises1040⟩
-- 10000001111101100001111: sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1041 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1192, Shared02.fact928, Shared02.fact908, Shared02.fact930, Shared02.fact901, Shared02.fact931, Shared02.fact924, fact1193, Shared02.fact917, fact1151, fact1153, Shared02.fact896, Shared02.fact887, Shared02.fact910, Shared02.fact891, Shared02.fact885, Shared02.fact912, Shared02.fact934, Shared02.fact903, Shared02.fact899, Shared02.fact906, Shared02.fact920, Shared02.fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1041 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  Core.mk_realises 7892865 (dec_true fact1192) (dec_false Shared02.fact928) (dec_false Shared02.fact908) (dec_false Shared02.fact930) (dec_false Shared02.fact901) (dec_false Shared02.fact931) (dec_false Shared02.fact924) (dec_true fact1193) (dec_true Shared02.fact917) (dec_true fact1151) (dec_true fact1153) (dec_true Shared02.fact896) (dec_false Shared02.fact887) (dec_true Shared02.fact910) (dec_true Shared02.fact891) (dec_false Shared02.fact885) (dec_false Shared02.fact912) (dec_false Shared02.fact934) (dec_false Shared02.fact903) (dec_true Shared02.fact899) (dec_true Shared02.fact906) (dec_true Shared02.fact920) (dec_true Shared02.fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1041 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared02.fact926, realises1041⟩
-- 10001111111101100001111: product(khalimsky-line, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1042 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact652, Shared00.fact658, Shared00.fact638, Shared00.fact663, Shared02.fact915, Shared00.fact664, Shared00.fact647, fact525, Shared02.fact916, fact492, Shared02.fact914, Shared02.fact895, Shared02.fact886, Shared02.fact909, Shared02.fact890, Shared02.fact884, Shared02.fact911, Shared00.fact665, Shared00.fact629, Shared02.fact898, Shared02.fact905, Shared02.fact919, Shared02.fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1042 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  Core.mk_realises 7892977 (dec_true Shared00.fact652) (dec_false Shared00.fact658) (dec_false Shared00.fact638) (dec_false Shared00.fact663) (dec_true Shared02.fact915) (dec_true Shared00.fact664) (dec_true Shared00.fact647) (dec_true fact525) (dec_true Shared02.fact916) (dec_true fact492) (dec_true Shared02.fact914) (dec_true Shared02.fact895) (dec_false Shared02.fact886) (dec_true Shared02.fact909) (dec_true Shared02.fact890) (dec_false Shared02.fact884) (dec_false Shared02.fact911) (dec_false Shared00.fact665) (dec_false Shared00.fact629) (dec_true Shared02.fact898) (dec_true Shared02.fact905) (dec_true Shared02.fact919) (dec_true Shared02.fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1042 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact925, realises1042⟩
-- 00001000000111100001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1045 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1194, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1045 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  Core.mk_realises 7895056 (dec_false fact1194) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1045 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1218, realises1045⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared02.fact949, Shared02.fact952, Shared02.fact944, Shared02.fact953, Shared02.fact941, Shared02.fact954, Shared02.fact947, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, Shared02.fact938, fact1227, Shared02.fact955, fact1228, Shared02.fact940, Shared02.fact943, Shared02.fact946, Shared02.fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false Shared02.fact949) (dec_false Shared02.fact952) (dec_false Shared02.fact944) (dec_false Shared02.fact953) (dec_false Shared02.fact941) (dec_false Shared02.fact954) (dec_false Shared02.fact947) (dec_false fact1219) (dec_true fact1220) (dec_true fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_false Shared02.fact938) (dec_false fact1227) (dec_false Shared02.fact955) (dec_false fact1228) (dec_true Shared02.fact940) (dec_true Shared02.fact943) (dec_true Shared02.fact946) (dec_true Shared02.fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact951, realises1054⟩
-- 10000001111111100001111: sum(poset-two-zeros, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1056 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1056 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  Core.mk_realises 7896961 (dec_true fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_true fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1056 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1252, realises1056⟩
-- 00000000011101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1079 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1258, fact1260, fact1262, fact1263, fact1265, fact1267, fact1269, fact1271, fact1273, fact1275, fact1277, fact1279, fact1281, fact1282, fact1283, fact1285, fact1287, fact1289, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1079 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  Core.mk_realises 7925248 (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1258) (dec_false fact1260) (dec_false fact1262) (dec_false fact1263) (dec_false fact1265) (dec_true fact1267) (dec_true fact1269) (dec_true fact1271) (dec_false fact1273) (dec_true fact1275) (dec_true fact1277) (dec_true fact1279) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1285) (dec_true fact1287) (dec_true fact1289) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1079 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1293, realises1079⟩
-- 10000001011101110001111: sum(khalimsky-line, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1080 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1257, fact1259, fact1261, fact1298, fact1264, fact1266, fact1268, fact1270, fact1272, fact1274, fact1276, fact1278, fact1280, fact1299, fact1300, fact1284, fact1286, fact1288, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1080 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  Core.mk_realises 7925377 (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1257) (dec_false fact1259) (dec_false fact1261) (dec_true fact1298) (dec_false fact1264) (dec_true fact1266) (dec_true fact1268) (dec_true fact1270) (dec_false fact1272) (dec_true fact1274) (dec_true fact1276) (dec_true fact1278) (dec_false fact1280) (dec_false fact1299) (dec_false fact1300) (dec_true fact1284) (dec_true fact1286) (dec_true fact1288) (dec_true fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1080 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1292, realises1080⟩
-- 00000000111101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1081 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1301, fact1302, fact1303, fact1304, fact1306, fact1308, fact1310, fact1311, fact1313, fact1315, fact1317, fact1319, fact1321, fact1323, fact1325, fact1327, fact1329, fact1330, fact1331, fact1333, fact1335, fact1337, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1081 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  Core.mk_realises 7925504 (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1306) (dec_false fact1308) (dec_false fact1310) (dec_false fact1311) (dec_true fact1313) (dec_true fact1315) (dec_true fact1317) (dec_true fact1319) (dec_false fact1321) (dec_true fact1323) (dec_true fact1325) (dec_true fact1327) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1333) (dec_true fact1335) (dec_true fact1337) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1081 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1341, realises1081⟩
-- 10000001111101110001111: sum(khalimsky-line, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1083 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1342, fact1343, fact1344, fact1345, fact1305, fact1307, fact1309, fact1346, fact1312, fact1314, fact1316, fact1318, fact1320, fact1322, fact1324, fact1326, fact1328, fact1347, fact1348, fact1332, fact1334, fact1336, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1083 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  Core.mk_realises 7925633 (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1305) (dec_false fact1307) (dec_false fact1309) (dec_true fact1346) (dec_true fact1312) (dec_true fact1314) (dec_true fact1316) (dec_true fact1318) (dec_false fact1320) (dec_true fact1322) (dec_true fact1324) (dec_true fact1326) (dec_false fact1328) (dec_false fact1347) (dec_false fact1348) (dec_true fact1332) (dec_true fact1334) (dec_true fact1336) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1083 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1340, realises1083⟩
-- 00000000111111110001111: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1095 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1349, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1095 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  Core.mk_realises 7929600 (dec_false fact1349) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1095 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1373, realises1095⟩
-- 10000001111111110001111: open-extension(sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1097 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1374, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1097 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  Core.mk_realises 7929729 (dec_true fact1374) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1097 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1399, realises1097⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1400, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1400) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1424, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1425, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1425) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1449, realises1100⟩
-- 00000000011111111001111: sum(nat-top-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1106 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  Core.mk_realises 7994880 (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1473, realises1106⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨fact578, fact304, fact306, fact308, fact175, fact311, fact313, fact587, fact180, fact378, fact318, fact320, fact417, fact323, fact388, fact188, fact652, fact328, fact330, fact193, fact333, fact335, fact1064⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true fact578) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_false fact175) (dec_false fact311) (dec_false fact313) (dec_true fact587) (dec_false fact180) (dec_true fact378) (dec_true fact318) (dec_true fact320) (dec_true fact417) (dec_true fact323) (dec_true fact388) (dec_true fact188) (dec_true fact652) (dec_false fact328) (dec_false fact330) (dec_true fact193) (dec_true fact333) (dec_true fact335) (dec_true fact1064)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, fact198, realises1107⟩
-- 00000000111111111001111: sum(nat-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared03.fact803, Shared03.fact805, Shared03.fact800, Shared03.fact806, Shared03.fact798, Shared03.fact807, Shared03.fact802, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, Shared03.fact796, fact1482, Shared03.fact808, fact1483, Shared03.fact797, Shared03.fact799, Shared03.fact801, Shared03.fact794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1108 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  Core.mk_realises 7995136 (dec_false Shared03.fact803) (dec_false Shared03.fact805) (dec_false Shared03.fact800) (dec_false Shared03.fact806) (dec_false Shared03.fact798) (dec_false Shared03.fact807) (dec_false Shared03.fact802) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_true fact1481) (dec_true Shared03.fact796) (dec_true fact1482) (dec_false Shared03.fact808) (dec_false fact1483) (dec_true Shared03.fact797) (dec_true Shared03.fact799) (dec_true Shared03.fact801) (dec_true Shared03.fact794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared03.fact804, realises1108⟩
-- 00001110111111111001111: nat-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1109 : (¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T1Space TopologyByExample.NatTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T2Space TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace) ∧ (CompactSpace TopologyByExample.NatTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTopScottSpace) ∧ (PrespectralSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(Finite TopologyByExample.NatTopScottSpace)) ∧ (Countable TopologyByExample.NatTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.NatTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.NatTopScottSpace) ∧ (BaireSpace TopologyByExample.NatTopScottSpace) := ⟨Shared03.fact368, Shared03.fact658, Shared03.fact645, Shared03.fact660, Shared03.fact380, Shared03.fact382, Shared03.fact381, Shared03.fact369, Shared02.fact868, Shared03.fact375, Shared03.fact378, Shared03.fact398, Shared03.fact391, Shared03.fact379, Shared03.fact394, Shared03.fact795, Shared03.fact387, Shared03.fact664, Shared03.fact641, Shared03.fact409, Shared03.fact411, Shared03.fact410, Shared03.fact793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1109 : Core.studyRow (TopologyByExample.NatTopScottSpace) = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  Core.mk_realises 7995248 (dec_false Shared03.fact368) (dec_false Shared03.fact658) (dec_false Shared03.fact645) (dec_false Shared03.fact660) (dec_true Shared03.fact380) (dec_true Shared03.fact382) (dec_true Shared03.fact381) (dec_false Shared03.fact369) (dec_true Shared02.fact868) (dec_true Shared03.fact375) (dec_true Shared03.fact378) (dec_true Shared03.fact398) (dec_true Shared03.fact391) (dec_true Shared03.fact379) (dec_true Shared03.fact394) (dec_true Shared03.fact795) (dec_true Shared03.fact387) (dec_false Shared03.fact664) (dec_false Shared03.fact641) (dec_true Shared03.fact409) (dec_true Shared03.fact411) (dec_true Shared03.fact410) (dec_true Shared03.fact793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTopScottSpace), inferInstance, Shared03.fact367, realises1109⟩
-- 10000001111111111001111: nat-two-tops-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1110 : (TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(T1Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(T2Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (CompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(Finite TopologyByExample.NatTwoTopsAlexSpace)) ∧ (Countable TopologyByExample.NatTwoTopsAlexSpace) ∧ (FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (BaireSpace TopologyByExample.NatTwoTopsAlexSpace) := ⟨Shared03.fact241, Shared03.fact242, Shared03.fact235, Shared03.fact243, Shared03.fact232, Shared03.fact239, Shared03.fact240, Shared03.fact221, Shared03.fact236, Shared03.fact222, Shared03.fact224, Shared03.fact230, Shared03.fact227, Shared03.fact229, Shared03.fact228, Shared03.fact226, Shared03.fact225, Shared03.fact245, Shared03.fact233, Shared03.fact231, Shared03.fact234, Shared03.fact237, Shared03.fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1110 : Core.studyRow (TopologyByExample.NatTwoTopsAlexSpace) = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  Core.mk_realises 7995265 (dec_true Shared03.fact241) (dec_false Shared03.fact242) (dec_false Shared03.fact235) (dec_false Shared03.fact243) (dec_false Shared03.fact232) (dec_false Shared03.fact239) (dec_false Shared03.fact240) (dec_true Shared03.fact221) (dec_true Shared03.fact236) (dec_true Shared03.fact222) (dec_true Shared03.fact224) (dec_true Shared03.fact230) (dec_true Shared03.fact227) (dec_true Shared03.fact229) (dec_true Shared03.fact228) (dec_true Shared03.fact226) (dec_true Shared03.fact225) (dec_false Shared03.fact245) (dec_false Shared03.fact233) (dec_true Shared03.fact231) (dec_true Shared03.fact234) (dec_true Shared03.fact237) (dec_true Shared03.fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTwoTopsAlexSpace), inferInstance, Shared03.fact238, realises1110⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
