/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Generated.SliceCheckDenseS2
import TopologyByExample.Generated.SliceCheckDenseS6
import TopologyByExample.Generated.SliceCheckDenseS3
import TopologyByExample.Generated.SliceCheckDenseS5
import TopologyByExample.Generated.SliceCheckDenseS1
import TopologyByExample.Generated.SliceCheckDenseS4
import TopologyByExample.Slices.S3
import TopologyByExample.Slices.S3.Complete
import TopologyByExample.Slices.S3.Conditional
import TopologyByExample.Slices.S5
import TopologyByExample.Slices.S5.Complete
import TopologyByExample.Slices.S5.Conditional
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.FinitePresentation22851dff
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EllentuckCountableMetacompactness
public import TopologyByExample.Theorems.EllentuckVanDouwen
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Machine check of the slices against the canonical content

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand: change the
content (or the hand-written slice module) and regenerate. The Python tests fail if this file
is out of date.

For every slice of `content/slices/` with a hand-written module `TopologyByExample.Slices.<Id>`,
this file checks that the module's data agrees with the content: the properties, in slice order,
with the content's Lean expressions; the Horn clauses (single implications and chains of
implications), in the priority order of the content's algorithm (fewest literals, then key); the
base rows, in the order of `base_spaces`, as derived by the content tooling; and the top space. It
then checks, by kernel evaluation, that the Lean algorithm `SliceData.solve` returns exactly the
result of the Python implementation (`topology_by_example.slices.decide`) on every row. For a
study with open rows (rows an open problem asks about, which the algorithm sets aside), it checks
the module's `openRows` against the content's and compares `SliceData.solveExcept` with the
Python result through a compact table of outcome codes. If the slice's `lean` field names
theorems for the algorithm, it checks that the correctness theorem has the statement of
correctness on every row (for some base library in `Type`), that the completeness theorem states,
in every universe, that a row (other than an open one) is realised iff it is consistent, and that
both use only the standard axioms. If the content, the Python and the Lean drift apart,
`lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped, and the per-row tables are long.
set_option linter.style.longLine false
set_option linter.longDeclaration false
-- Per-command style linters for hand-written source are a large share of this module's cost.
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

universe u

open TopologyByExample.Slices

namespace TopologyByExample.Generated.SliceCheck

/-! ## Open problems: the Lean results each problem's page relies on exist and use only the standard axioms -/

-- problem duncan-zero-dimensionality: TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
noncomputable example := @TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
/-- info: 'TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
-- problem duncan-zero-dimensionality: TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
noncomputable example := @TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
/-- info: 'TopologyByExample.DuncanSpace.not_zeroDimensionalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
-- problem ellentuck-countable-metacompactness: TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
noncomputable example := @TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
/-- info: 'TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
-- problem ellentuck-countable-metacompactness: TopologyByExample.Ellentuck.not_countablyMetacompactSpace
noncomputable example := @TopologyByExample.Ellentuck.not_countablyMetacompactSpace
/-- info: 'TopologyByExample.Ellentuck.not_countablyMetacompactSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Ellentuck.not_countablyMetacompactSpace
-- problem ellentuck-countable-metacompactness: TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
noncomputable example := @TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
/-- info: 'TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
-- problem finite-presentation-22851dff-asphericity: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_aspherical_of_simplyConnected
noncomputable example := @TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_aspherical_of_simplyConnected
/-- info: 'TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_aspherical_of_simplyConnected' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_aspherical_of_simplyConnected
-- problem finite-presentation-22851dff-fundamental-group-finiteness: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
noncomputable example := @TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
/-- info: 'TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
-- problem finite-presentation-22851dff-fundamental-group-torsion: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
noncomputable example := @TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
/-- info: 'TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
-- problem finite-presentation-22851dff-simple-connectedness: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
noncomputable example := @TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
/-- info: 'TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
-- problem finite-presentation-22851dff-simple-connectedness: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_abelian_iff_simplyConnected
noncomputable example := @TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_abelian_iff_simplyConnected
/-- info: 'TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_abelian_iff_simplyConnected' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_abelian_iff_simplyConnected
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.instNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalan.instNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalan.instNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.instNormalSpace
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
noncomputable example := @TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
/-- info: 'TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
/-- info: 'TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
/-- info: 'TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
/-- info: 'TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.instNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
noncomputable example := @TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
/-- info: 'TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
-- problem franklin-rajagopalan-power-normality: TopologyByExample.FranklinRajagopalanPower.instNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanPower.instNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanPower.instNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanPower.instNormalSpace
-- problem franklin-rajagopalan-power-normality: TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint
noncomputable example := @TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint
/-- info: 'TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint
-- problem franklin-rajagopalan-power-normality: TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
-- problem novak-normality: TopologyByExample.NovakSpace.not_normalSpace
noncomputable example := @TopologyByExample.NovakSpace.not_normalSpace
/-- info: 'TopologyByExample.NovakSpace.not_normalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.NovakSpace.not_normalSpace
-- problem nyikos-problem-1: TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
noncomputable example := @TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
/-- info: 'TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
-- problem nyikos-problem-1: TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
/-- info: 'TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
/-- info: 'TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
/-- info: 'TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
noncomputable example := @TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
/-- info: 'TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.exists_realises_open_of_ch
noncomputable example := @TopologyByExample.Slices.S3.exists_realises_open_of_ch
/-- info: 'TopologyByExample.Slices.S3.exists_realises_open_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_realises_open_of_ch
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
noncomputable example := @TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
/-- info: 'TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.nyikos_separationQuotient
noncomputable example := @TopologyByExample.Slices.S5.nyikos_separationQuotient
/-- info: 'TopologyByExample.Slices.S5.nyikos_separationQuotient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.nyikos_separationQuotient
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
noncomputable example := @TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
/-- info: 'TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
/-- info: 'TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
/-- info: 'TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
-- problem real-box-covering-properties: TopologyByExample.BoxRealPower.paracompact_of_ch
noncomputable example := @TopologyByExample.BoxRealPower.paracompact_of_ch
/-- info: 'TopologyByExample.BoxRealPower.paracompact_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.BoxRealPower.paracompact_of_ch
-- problem real-box-normality: TopologyByExample.BoxRealPower.paracompact_of_ch
noncomputable example := @TopologyByExample.BoxRealPower.paracompact_of_ch
/-- info: 'TopologyByExample.BoxRealPower.paracompact_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.BoxRealPower.paracompact_of_ch
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
noncomputable example := @TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
/-- info: 'TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
noncomputable example := @TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
/-- info: 'TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.nyikos_separationQuotient
noncomputable example := @TopologyByExample.Slices.S5.nyikos_separationQuotient
/-- info: 'TopologyByExample.Slices.S5.nyikos_separationQuotient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.nyikos_separationQuotient
-- problem separable-countably-compact-non-normal: SeparationQuotient.normalSpace_iff
noncomputable example := @SeparationQuotient.normalSpace_iff
/-- info: 'SeparationQuotient.normalSpace_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms SeparationQuotient.normalSpace_iff
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.vaughan_separationQuotient
noncomputable example := @TopologyByExample.Slices.S5.vaughan_separationQuotient
/-- info: 'TopologyByExample.Slices.S5.vaughan_separationQuotient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.vaughan_separationQuotient
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
noncomputable example := @TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
/-- info: 'TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
noncomputable example := @TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
/-- info: 'TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.not_normalSpace
noncomputable example := @TopologyByExample.VaughanSpace.not_normalSpace
/-- info: 'TopologyByExample.VaughanSpace.not_normalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.not_normalSpace
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.instFirstCountableTopology
noncomputable example := @TopologyByExample.VaughanSpace.instFirstCountableTopology
/-- info: 'TopologyByExample.VaughanSpace.instFirstCountableTopology' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.instFirstCountableTopology
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.instCountablyCompactSpace
noncomputable example := @TopologyByExample.VaughanSpace.instCountablyCompactSpace
/-- info: 'TopologyByExample.VaughanSpace.instCountablyCompactSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.instCountablyCompactSpace
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.not_separableSpace
noncomputable example := @TopologyByExample.VaughanSpace.not_separableSpace
/-- info: 'TopologyByExample.VaughanSpace.not_separableSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.not_separableSpace

end TopologyByExample.Generated.SliceCheck
