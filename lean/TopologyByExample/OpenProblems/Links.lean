/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.Consolidated.AsphericalCW
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCWComplexes
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer005
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer009
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer010
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer013
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer014
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer015
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer027
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer033
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer052
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer063
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin057
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.SparseTwin070
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.LeafBundle029
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishHomogeneousDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin075
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# Implications and alternatives between catalogue statements

Generated by `tools/gen_problem_links.py`. The site reads the types of the link theorems.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated statements retain the exact fully qualified catalogue names.
set_option linter.style.longLine false
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Links
universe u

/-- Catalogue relationship between TBE-OP-0004 and TBE-OP-0246. -/
public theorem implies0004_0246 :
    TopologyByExample.OpenProblems.ContinuaAndDimension.NonseparatingPlaneContinuumFPP → TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyNonseparatingPlaneWithInteriorFpp :=
  fun source x0 h0 _ ↦ @source x0 h0
assert_standard_axioms implies0004_0246

/-- Catalogue relationship between TBE-OP-0004 and TBE-OP-0698. -/
public theorem implies0004_0698 :
    TopologyByExample.OpenProblems.ContinuaAndDimension.NonseparatingPlaneContinuumFPP → TopologyByExample.OpenProblems.ContinuaAndDimension.HereditarilyIndecomposableNonseparatingPlaneFPP :=
  fun source x0 h0 _ ↦ @source x0 h0
assert_standard_axioms implies0004_0698

/-- Catalogue relationship between TBE-OP-0004 and TBE-OP-1653. -/
public theorem implies0004_1653 :
    TopologyByExample.OpenProblems.ContinuaAndDimension.NonseparatingPlaneContinuumFPP → TopologyByExample.OpenProblems.PearlTopologyProceedings2.HagopianNonseparatingPlaneArcContinuumFpp :=
  fun source x0 h0 _ ↦ @source x0 h0
assert_standard_axioms implies0004_1653

/-- Catalogue relationship between TBE-OP-0013 and TBE-OP-0211. -/
public theorem implies0013_0211 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.WalterRudinHomogeneousConvergentSequence → TopologyByExample.OpenProblems.Opit2Ch18To37.VanMillSeparableHomogeneousCompactConvergentSequence :=
  fun source x0 x1 h0 h1 h2 _ h4 ↦ @source x0 x1 h0 h1 h2 h4
assert_standard_axioms implies0013_0211

/-- Catalogue relationship between TBE-OP-0013 and TBE-OP-0295. -/
public theorem implies0013_0295 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.WalterRudinHomogeneousConvergentSequence → TopologyByExample.OpenProblems.RecentProgress3Part1.HomogeneousCompactWeightLeCConvergentSequence :=
  fun source x0 x1 h0 h1 h2 h3 _ ↦ @source x0 x1 h0 h1 h2 h3
assert_standard_axioms implies0013_0295

/-- Catalogue relationship between TBE-OP-0013 and TBE-OP-0401. -/
public theorem implies0013_0401 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.WalterRudinHomogeneousConvergentSequence → TopologyByExample.OpenProblems.Opit2Ch18To37.VanMillCountablePiWeightHomogeneousCompactConvergentSequence :=
  fun source x0 x1 h0 h1 h2 _ h4 ↦ @source x0 x1 h0 h1 h2 h4
assert_standard_axioms implies0013_0401

/-- Catalogue relationship between TBE-OP-0013 and TBE-OP-0414. -/
public theorem implies0013_0414 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.WalterRudinHomogeneousConvergentSequence → TopologyByExample.OpenProblems.RecentProgress3Part1.HomogeneousCompactCountablyTightConvergentSequence :=
  fun source x0 x1 h0 h1 h2 h3 _ ↦ @source x0 x1 h0 h1 h2 h3
assert_standard_axioms implies0013_0414

/-- Catalogue relationship between TBE-OP-0040 and TBE-OP-4823. -/
public theorem incompatible0040_4823 :
    ¬ (TopologyByExample.OpenProblems.SetTheoreticFlagship.HowesMiscenkoLinearlyLindelofNormal ∧ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.NormalLinearlyLindelofNonLindelofWeightAlephOmega) :=
  by
    classical
    rintro ⟨hu, ⟨x0, x1, facts⟩⟩
    have h := @hu x0 x1
    clear hu
    tauto
assert_standard_axioms incompatible0040_4823

/-- Catalogue relationship between TBE-OP-0076 and TBE-OP-0157. -/
public theorem implies0076_0157 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofSquareLindelof → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofSquareLindelofCompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies0076_0157

/-- Catalogue relationship between TBE-OP-0101 and TBE-OP-0906. -/
public theorem implies0101_0906 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.VanMillWattelWeakSelection → TopologyByExample.OpenProblems.ContinuaAndDimension.LocallyCompactWeakSelectionWeaklyOrderable :=
  fun source x0 x1 _ h1 h2 ↦ @source x0 x1 h1 h2
assert_standard_axioms implies0101_0906

/-- Catalogue relationship between TBE-OP-0101 and TBE-OP-1327. -/
public theorem implies0101_1327 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.VanMillWattelWeakSelection → TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNoguraNormalWeakSelectionWeaklyOrderable :=
  fun source x0 x1 _ h1 h2 ↦ @source x0 x1 h1 h2
assert_standard_axioms implies0101_1327

/-- Catalogue relationship between TBE-OP-0101 and TBE-OP-2616. -/
public theorem implies0101_2616 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.VanMillWattelWeakSelection → TopologyByExample.OpenProblems.RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies0101_2616

/-- Catalogue relationship between TBE-OP-0101 and TBE-OP-3436. -/
public theorem implies0101_3436 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.VanMillWattelWeakSelection → TopologyByExample.OpenProblems.RecentProgress3Part2.GutevWeakSelectionLindelofSquareWeaklyOrderable :=
  fun source x0 x1 h0 h1 _ ↦ @source x0 x1 h0 h1
assert_standard_axioms implies0101_3436

/-- Catalogue relationship between TBE-OP-0101 and TBE-OP-3748. -/
public theorem implies0101_3748 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.VanMillWattelWeakSelection → TopologyByExample.OpenProblems.RecentProgress3Part2.GutevSeparableCwhWeakSelectionWeaklyOrderable :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies0101_3748

/-- Catalogue relationship between TBE-OP-0111 and TBE-OP-0304. -/
public theorem implies0111_0304 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactImpliesLindelof → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactCompactImpliesLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies0111_0304

/-- Catalogue relationship between TBE-OP-0112 and TBE-OP-0222. -/
public theorem implies0112_0222 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpNormalSquareNormal → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpNormalSquareNormalCompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies0112_0222

/-- Catalogue relationship between TBE-OP-0167 and TBE-OP-2067. -/
public theorem implies0167_2067 :
    TopologyByExample.OpenProblems.ContinuaAndDimension.AlgebraicallyHomogeneousCompactDimCoincidence → TopologyByExample.OpenProblems.Opit2Ch57To70.PasynkovFirstCountableAlgebraicallyHomogeneousDimCoincidence :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0167_2067

/-- Catalogue relationship between TBE-OP-0225 and TBE-OP-0434. -/
public theorem implies0225_0434 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TEquivCompactTightnessEqual → TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.TEquivTwoCompactsTightnessEqual :=
  fun source x0 x1 x2 x3 h0 h1 h2 h3 _ _ h6 ↦ @source x0 x1 x2 x3 h0 h3 h1 h2 h6
assert_standard_axioms implies0225_0434

/-- Catalogue relationship between TBE-OP-0254 and TBE-OP-0033. -/
public theorem implies0254_0033 :
    TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaHausdorff → TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2 :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies0254_0033

/-- Catalogue relationship between TBE-OP-0281 and TBE-OP-1310. -/
public theorem implies0281_1310 :
    TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LocallyCompactNonCompactRemainderHasWeakPPoint → TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LocallyCompactSigmaCompactRemainderHasWeakPPoint :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0281_1310

/-- Catalogue relationship between TBE-OP-0281 and TBE-OP-2601. -/
public theorem implies0281_2601 :
    TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LocallyCompactNonCompactRemainderHasWeakPPoint → TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccLocallyCompactNonCompactRemainderHasWeakPPoint :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0281_2601

/-- Catalogue relationship between TBE-OP-0314 and TBE-OP-1132. -/
public theorem implies0314_1132 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At577RegularRectifiableSpaceTychonoff → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At578RegularRectifiableCountablePseudocharTychonoff :=
  fun source x0 x1 h0 h1 h2 _ ↦ @source x0 x1 h0 h1 h2
assert_standard_axioms implies0314_1132

/-- Catalogue relationship between TBE-OP-0315 and TBE-OP-1999. -/
public theorem implies0315_1999 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableGroupRFactorizable → TopologyByExample.OpenProblems.RecentProgress2.TkachenkoContinuousHomImageRFactorizableIsRFactorizable :=
  fun source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h3 h4 h5 h6 ↦ @source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h3 h4 h5 h6
assert_standard_axioms implies0315_1999

/-- Catalogue relationship between TBE-OP-0315 and TBE-OP-3566. -/
public theorem implies0315_3566 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableGroupRFactorizable → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableCountableClosedIsRFactorizable :=
  fun source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 _ h4 h5 h6 h7 ↦ @source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h4 h5 h6 h7
assert_standard_axioms implies0315_3566

/-- Catalogue relationship between TBE-OP-0350 and TBE-OP-0516. -/
public theorem implies0350_0516 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.HoehnOversteegenTymchatynHereditarilyIndecomposableSpanZeroChainable → TopologyByExample.OpenProblems.RecentProgress3Part2.HoehnOversteegenTymchatynPlanarHereditarilyIndecomposableSpanZeroChainable :=
  fun source x0 x1 _ h1 h2 ↦ @source x0 x1 h1 h2
assert_standard_axioms implies0350_0516

/-- Catalogue relationship between TBE-OP-0375 and TBE-OP-0362. -/
public theorem implies0375_0362 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.ArhangelskiiBuzyakovaLocallyCompactLinearlyLindelof → TopologyByExample.OpenProblems.Opit2Ch18To37.ArhangelskiiBuzyakovaLocallyCompactFirstCountableLinearlyLindelof :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0375_0362

/-- Catalogue relationship between TBE-OP-0375 and TBE-OP-0958. -/
public theorem implies0375_0958 :
    TopologyByExample.OpenProblems.SetTheoreticFlagship.ArhangelskiiBuzyakovaLocallyCompactLinearlyLindelof → TopologyByExample.OpenProblems.Opit2Ch18To37.ArhangelskiiBuzyakovaRealcompactLocallyCompactLinearlyLindelof :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0375_0958

/-- Catalogue relationship between TBE-OP-0411 and TBE-OP-0400. -/
public theorem implies0411_0400 :
    TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiZeroDimCompactProductHomogeneous → TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous :=
  fun source x0 x1 _ h1 h2 h3 ↦ @source x0 x1 h1 h2 h3
assert_standard_axioms implies0411_0400

/-- Catalogue relationship between TBE-OP-0449 and TBE-OP-0307. -/
public theorem implies0449_0307 :
    TopologyByExample.OpenProblems.TkachukCpVol4.MutualLEmbeddingImpliesLEquiv → TopologyByExample.OpenProblems.TkachukCpVol4.CompactMetrizableMutualLEmbeddingImpliesLEquiv :=
  fun source x0 x1 x2 x3 h0 h1 _ _ _ _ h6 h7 ↦ @source x0 x1 x2 x3 h0 h1 h6 h7
assert_standard_axioms implies0449_0307

/-- Catalogue relationship between TBE-OP-0451 and TBE-OP-1120. -/
public theorem implies0451_1120 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At361RaikovCompleteFrechetGroupMetrizable → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At361CountableRaikovCompleteFrechetGroupMetrizable :=
  fun source x0 x1 x2 _ h1 h2 ↦ @source x0 x1 x2 h1 h2
assert_standard_axioms implies0451_1120

/-- Catalogue relationship between TBE-OP-0451 and TBE-OP-3288. -/
public theorem implies0451_3288 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At361RaikovCompleteFrechetGroupMetrizable → TopologyByExample.OpenProblems.RecentProgress2.ArhangelskiiOmegaMonolithicRaikovCompleteFrechetGroupMetrizable :=
  fun source x0 x1 x2 h0 _ h2 ↦ @source x0 x1 x2 h0 h2
assert_standard_axioms implies0451_3288

/-- Catalogue relationship between TBE-OP-0504 and TBE-OP-2037. -/
public theorem implies0504_2037 :
    TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrderable → TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraSequentiallyCompactVietorisSelectionSorgenfreyWellOrderable :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0504_2037

/-- Catalogue relationship between TBE-OP-0515 and TBE-OP-0091. -/
public theorem implies0515_0091 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.WeaklyInfiniteDimMetrizableIsCSpace → TopologyByExample.OpenProblems.RecentProgress3Part1.WeaklyInfiniteDimCompactMetricIsCSpace :=
  fun source x0 x1 _ h1 h2 ↦ @source x0 x1 h1 h2
assert_standard_axioms implies0515_0091

/-- Catalogue relationship between TBE-OP-0538 and TBE-OP-0038. -/
public theorem implies0538_0038 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicBaloghMetaLindelofCwnC1Dowker → TopologyByExample.OpenProblems.SetTheoreticFlagship.FirstCountableDowkerSpaceZfc :=
  by
    rintro ⟨x0, x1, h0, -, -, h3⟩
    exact ⟨x0, x1, h0, h3⟩
assert_standard_axioms implies0538_0038

/-- Catalogue relationship between TBE-OP-0539 and TBE-OP-0379. -/
public theorem implies0539_0379 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicBaloghParalindelofCwnDowker → TopologyByExample.OpenProblems.SetTheoreticFlagship.ParalindelofDowkerSpace :=
  by
    rintro ⟨x0, x1, h0, -, h2⟩
    exact ⟨x0, x1, h0, h2⟩
assert_standard_axioms implies0539_0379

/-- Catalogue relationship between TBE-OP-0619 and TBE-OP-4330. -/
public theorem implies0619_4330 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlB11CwnSigmaLocallyCountableBaseMetrizable → TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlB23CwnCountablyParacompactSigmaLocCountable :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0619_4330

/-- Catalogue relationship between TBE-OP-0651 and TBE-OP-1913. -/
public theorem implies0651_1913 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At242GuranHausdorffParaContinuousIsoToGroup → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At231SigmaCompactParaGroupContinuousIsoToGroup :=
  fun source x0 x1 x2 h0 h1 _ ↦ @source x0 x1 x2 h0 h1
assert_standard_axioms implies0651_1913

/-- Catalogue relationship between TBE-OP-0678 and TBE-OP-0240. -/
public theorem exhaustive0678_0240 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL09CountablyCompactFrechetGroupSquare ∨ TopologyByExample.OpenProblems.TopologicalGroups.ArhangelskiiFrechetGroupNonFrechetSquareZFC :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.TopologicalGroups.ArhangelskiiFrechetGroupNonFrechetSquareZFC
    · exact Or.inr he
    · left
      intro x0 x1 x2 h0 h1 h2 h3
      by_contra hc
      apply he
      exact ⟨x0, x1, x2, by tauto⟩
assert_standard_axioms exhaustive0678_0240

/-- Catalogue relationship between TBE-OP-0693 and TBE-OP-0005. -/
public theorem exhaustive0693_0005 :
    TopologyByExample.OpenProblems.TopologicalGroups.ProtasovExtremallyDisconnectedContainsCountableEDSubgroup ∨ TopologyByExample.OpenProblems.SetTheoreticFlagship.ArhangelskiiExtremallyDisconnectedGroup :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.SetTheoreticFlagship.ArhangelskiiExtremallyDisconnectedGroup
    · exact Or.inr he
    · left
      intro x0 x1 x2 h0 h1 h2 h3
      by_contra hc
      apply he
      exact ⟨x0, x1, x2, by tauto⟩
assert_standard_axioms exhaustive0693_0005

/-- Catalogue relationship between TBE-OP-0708 and TBE-OP-1766. -/
public theorem implies0708_1766 :
    TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraWeakSelectionWithoutF3Selection → TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNoguraWeakSelectionNoSymProdSelection :=
  by
    rintro ⟨x0, x1, x2, -, h1, h2, h3, h4⟩
    exact ⟨x0, x1, x2, h1, h2, h3, h4⟩
assert_standard_axioms implies0708_1766

/-- Catalogue relationship between TBE-OP-0712 and TBE-OP-0905. -/
public theorem implies0712_0905 :
    TopologyByExample.OpenProblems.Opit2Ch57To70.PasynkovHomogeneousCompactIndEqLargeInd → TopologyByExample.OpenProblems.ContinuaAndDimension.HomogeneousFirstCountableCompactIndEqLargeInd :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0712_0905

/-- Catalogue relationship between TBE-OP-0712 and TBE-OP-1587. -/
public theorem implies0712_1587 :
    TopologyByExample.OpenProblems.Opit2Ch57To70.PasynkovHomogeneousCompactIndEqLargeInd → TopologyByExample.OpenProblems.ContinuaAndDimension.HomogeneousDyadicCompactIndEqLargeInd :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0712_1587

/-- Catalogue relationship between TBE-OP-0712 and TBE-OP-1588. -/
public theorem implies0712_1588 :
    TopologyByExample.OpenProblems.Opit2Ch57To70.PasynkovHomogeneousCompactIndEqLargeInd → TopologyByExample.OpenProblems.ContinuaAndDimension.HomogeneousHereditarilyNormalCompactIndEqLargeInd :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0712_1588

/-- Catalogue relationship between TBE-OP-0712 and TBE-OP-2511. -/
public theorem implies0712_2511 :
    TopologyByExample.OpenProblems.Opit2Ch57To70.PasynkovHomogeneousCompactIndEqLargeInd → TopologyByExample.OpenProblems.Opit2Ch57To70.PasynkovHomogeneousSeparableCompactIndEqLargeInd :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies0712_2511

/-- Catalogue relationship between TBE-OP-0739 and TBE-OP-0969. -/
public theorem implies0739_0969 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.ArhangelskiiLocallyCompactDiscretelyLindelofIsLindelof → TopologyByExample.OpenProblems.PearlTopologyProceedings2.OxfordArhangelskiiDiscretelyLindelofLocallyCompactIsLindelof :=
  fun source x0 x1 h0 h1 h2 ↦ @source x0 x1 h1 h0 h2
assert_standard_axioms implies0739_0969

/-- Catalogue relationship between TBE-OP-0810 and TBE-OP-2255. -/
public theorem implies0810_2255 :
    TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCompleteLatticeCSigmaDetermined → TopologyByExample.OpenProblems.QagtPartQ3.ZhaoSoberCountableCompleteLatticeCSigmaDetermined :=
  fun source x0 x1 _ _ ↦ @source x0 x1
assert_standard_axioms implies0810_2255

/-- Catalogue relationship between TBE-OP-0815 and TBE-OP-3101. -/
public theorem implies0815_3101 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.TallProductivelyLindelofRegularIsMenger → TopologyByExample.OpenProblems.RecentProgress3Part2.TallProductivelyLindelofCompactGDeltaAlephOneIsMenger :=
  fun source x0 x1 h0 h1 h2 _ _ _ ↦ @source x0 x1 h0 h1 h2
assert_standard_axioms implies0815_3101

/-- Catalogue relationship between TBE-OP-0817 and TBE-OP-0629. -/
public theorem implies0817_0629 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpProdRealHomeoGeneral → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpProdRealHomeoCompact :=
  fun source x0 x1 h0 h1 _ _ ↦ @source x0 x1 h0 h1
assert_standard_axioms implies0817_0629

/-- Catalogue relationship between TBE-OP-0821 and TBE-OP-0631. -/
public theorem implies0821_0631 :
    TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpProdRealUniformHomeoGeneral → TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpProdRealUniformHomeoCompact :=
  fun source x0 x1 h0 h1 _ _ ↦ @source x0 x1 h0 h1
assert_standard_axioms implies0821_0631

/-- Catalogue relationship between TBE-OP-0829 and TBE-OP-3156. -/
public theorem implies0829_3156 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpCompactUniformlyPsiSeparable → TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpScatteredCompactUniformlyPsiSeparable :=
  fun source x0 x1 h0 h1 _ ↦ @source x0 x1 h0 h1
assert_standard_axioms implies0829_3156

/-- Catalogue relationship between TBE-OP-0844 and TBE-OP-1108. -/
public theorem implies0844_1108 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.MooreSpaceCpLindelofImpliesMetrizable → TopologyByExample.OpenProblems.TkachukCpOpenProblems.SeparableMooreSpaceCpLindelofImpliesMetrizable :=
  fun source x0 x1 h0 _ h2 h3 ↦ @source x0 x1 h0 h2 h3
assert_standard_axioms implies0844_1108

/-- Catalogue relationship between TBE-OP-0858 and TBE-OP-1501. -/
public theorem implies0858_1501 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At476CountablyCompactSequentialGroupFrechet → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At476NormalCountablyCompactSequentialGroupFrechet :=
  fun source x0 x1 x2 h0 h1 _ h3 h4 ↦ @source x0 x1 x2 h0 h1 h3 h4
assert_standard_axioms implies0858_1501

/-- Catalogue relationship between TBE-OP-0969 and TBE-OP-0739. -/
public theorem implies0969_0739 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings2.OxfordArhangelskiiDiscretelyLindelofLocallyCompactIsLindelof → TopologyByExample.OpenProblems.Opit2Ch18To37.ArhangelskiiLocallyCompactDiscretelyLindelofIsLindelof :=
  fun source x0 x1 h0 h1 h2 ↦ @source x0 x1 h1 h0 h2
assert_standard_axioms implies0969_0739

/-- Catalogue relationship between TBE-OP-1047 and TBE-OP-2971. -/
public theorem implies1047_2971 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicGruenhageParacompactCofinConn → TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonConnectedSubsetsExactlyCofinite :=
  by
    rintro ⟨x0, x1, h0, -, -, h3⟩
    exact ⟨x0, x1, h0, h3⟩
assert_standard_axioms implies1047_2971

/-- Catalogue relationship between TBE-OP-1054 and TBE-OP-1833. -/
public theorem implies1054_1833 :
    TopologyByExample.OpenProblems.QagtPartQ1.JuhaszVanMillConnectedlyGeneratedFreeUltrafilterCountableT2 → TopologyByExample.OpenProblems.QagtPartQ1.JuhaszVanMillConnectedlyGeneratedFreeUltrafilterT2 :=
  by
    rintro ⟨x0, x1, x2, -, h1, h2⟩
    exact ⟨x0, x1, x2, h1, h2⟩
assert_standard_axioms implies1054_1833

/-- Catalogue relationship between TBE-OP-1085 and TBE-OP-3164. -/
public theorem implies1085_3164 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpISecondCountableDominatedImpliesLindelofSigma → TopologyByExample.OpenProblems.QagtPartQ3.TkachukLindelofCpISecondCountableDominatedImpliesLindelofSigma :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies1085_3164

/-- Catalogue relationship between TBE-OP-1088 and TBE-OP-3174. -/
public theorem implies1088_3174 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonScatteredCompactCpDenseNoConvSeq → TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonScatteredFirstCountableCompactCpDenseNoConvSeq :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies1088_3174

/-- Catalogue relationship between TBE-OP-1114 and TBE-OP-0448. -/
public theorem implies1114_0448 :
    TopologyByExample.OpenProblems.TkachukCpVol4.InfiniteMetrizableIsSStable → TopologyByExample.OpenProblems.TkachukCpVol4.InfiniteCompactMetrizableIsSStable :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies1114_0448

/-- Catalogue relationship between TBE-OP-1123 and TBE-OP-2358. -/
public theorem implies1123_2358 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetTychonoffParaDyadic → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CompactGDeltaInTychonoffParatopologicalGroupDyadic :=
  fun source x0 x1 x2 x3 h0 h1 h2 _ h4 ↦ @source x0 x1 x2 x3 h0 h1 h2 h4
assert_standard_axioms implies1123_2358

/-- Catalogue relationship between TBE-OP-1123 and TBE-OP-2440. -/
public theorem implies1123_2440 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetTychonoffParaDyadic → TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiCompactGDeltaInParatopGroupDyadic :=
  fun source x0 x1 x2 x3 h0 h1 h2 h3 ↦ @source x0 x1 x2 x3 h0 h1 h2 h3
assert_standard_axioms implies1123_2440

/-- Catalogue relationship between TBE-OP-1124 and TBE-OP-0312. -/
public theorem exhaustive1124_0312 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At422MonolithicHereditarilyNormalCountablyCompactGroupCompact ∨ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At421ZfcHereditarilyNormalCountablyCompactNonCompactGroup :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At421ZfcHereditarilyNormalCountablyCompactNonCompactGroup
    · exact Or.inr he
    · left
      intro x0 x1 x2 h0 h1 h2 h3
      by_contra hc
      apply he
      exact ⟨x0, x1, x2, by tauto⟩
assert_standard_axioms exhaustive1124_0312

/-- Catalogue relationship between TBE-OP-1157 and TBE-OP-2859. -/
public theorem implies1157_2859 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL30LindelofTimesPrecompactGroupRFact → TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductLindelofAndPrecompactGroupRFactorizable :=
  fun source x0 x1 x2 x3 x4 x5 h0 h1 h2 _ h4 h5 ↦ @source x0 x1 x2 x3 x4 x5 h0 h1 h2 h5 h4
assert_standard_axioms implies1157_2859

/-- Catalogue relationship between TBE-OP-1206 and TBE-OP-2927. -/
public theorem implies1206_2927 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.BellamyPlanarHiEmbedsProductTwoPseudoArcs → TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis136BellamyPlanarHiEmbedsTwoPseudoArcs :=
  fun source x0 x1 h0 h1 h2 ↦ @source x0 x1 h0 h2 h1
assert_standard_axioms implies1206_2927

/-- Catalogue relationship between TBE-OP-1270 and TBE-OP-0003. -/
public theorem implies1270_0003 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.SzeptyckiLcLocallyCountableSeparableAlephOneDowkerZfc → TopologyByExample.OpenProblems.SetTheoreticFlagship.MeRudinDowkerSizeAlephOne :=
  by
    rintro ⟨x0, x1, h0, -, -, h3, -⟩
    exact ⟨x0, x1, h0, h3⟩
assert_standard_axioms implies1270_0003

/-- Catalogue relationship between TBE-OP-1270 and TBE-OP-0067. -/
public theorem implies1270_0067 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.SzeptyckiLcLocallyCountableSeparableAlephOneDowkerZfc → TopologyByExample.OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc :=
  by
    rintro ⟨x0, x1, h0, -, h2, -, -⟩
    exact ⟨x0, x1, h0, h2⟩
assert_standard_axioms implies1270_0067

/-- Catalogue relationship between TBE-OP-1270 and TBE-OP-0099. -/
public theorem implies1270_0099 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.SzeptyckiLcLocallyCountableSeparableAlephOneDowkerZfc → TopologyByExample.OpenProblems.SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc :=
  by
    rintro ⟨x0, x1, h0, h1, -, -, -⟩
    exact ⟨x0, x1, h0, h1⟩
assert_standard_axioms implies1270_0099

/-- Catalogue relationship between TBE-OP-1270 and TBE-OP-0363. -/
public theorem implies1270_0363 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.SzeptyckiLcLocallyCountableSeparableAlephOneDowkerZfc → TopologyByExample.OpenProblems.Opit2Ch18To37.SzeptyckiLocallyCountableDowkerSpaceZfc :=
  by
    rintro ⟨x0, x1, h0, -, -, -, h4⟩
    exact ⟨x0, x1, h0, h4⟩
assert_standard_axioms implies1270_0363

/-- Catalogue relationship between TBE-OP-1359 and TBE-OP-1360. -/
public theorem implies1359_1360 :
    TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiEveryCompactumImageOfCosetSpace → TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiHomogeneousCompactImageOfCosetSpace :=
  fun source x0 x1 h0 h1 h2 _ ↦ @source x0 x1 h0 h1 h2
assert_standard_axioms implies1359_1360

/-- Catalogue relationship between TBE-OP-1429 and TBE-OP-0822. -/
public theorem implies1429_0822 :
    TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.WeaklyTopEquivMetrizableLEquiv → TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.WeaklyTopEquivCompactMetrizableLEquiv :=
  fun source x0 x1 x2 x3 _ h1 _ h3 h4 ↦ @source x0 x1 x2 x3 h1 h3 h4
assert_standard_axioms implies1429_0822

/-- Catalogue relationship between TBE-OP-1482 and TBE-OP-0646. -/
public theorem implies1482_0646 :
    TopologyByExample.OpenProblems.TkachukCpVol4.InfiniteMetrizableIsLStable → TopologyByExample.OpenProblems.TkachukCpVol4.InfiniteCompactMetrizableIsLStable :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies1482_0646

/-- Catalogue relationship between TBE-OP-1495 and TBE-OP-3236. -/
public theorem implies1495_3236 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetHausdorffParaDyadic → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CompactGDeltaInHausdorffParatopologicalGroupDyadic :=
  fun source x0 x1 x2 x3 h0 h1 h2 _ h4 ↦ @source x0 x1 x2 x3 h0 h1 h2 h4
assert_standard_axioms implies1495_3236

/-- Catalogue relationship between TBE-OP-1516 and TBE-OP-2375. -/
public theorem implies1516_2375 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CountableExtentGroupRFactorizable → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalCountableExtentGroupRFactorizable :=
  fun source x0 x1 x2 h0 h1 _ h3 ↦ @source x0 x1 x2 h0 h1 h3
assert_standard_axioms implies1516_2375

/-- Catalogue relationship between TBE-OP-1522 and TBE-OP-1141. -/
public theorem implies1522_1141 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalRFactorizableCountableExtentNonLindelofZFC → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.RFactorizableCountableExtentNonLindelofZFC :=
  by
    rintro ⟨x0, x1, x2, h0, h1, -, h3, h4, h5⟩
    exact ⟨x0, x1, x2, h0, h1, h3, h4, h5⟩
assert_standard_axioms implies1522_1141

/-- Catalogue relationship between TBE-OP-1542 and TBE-OP-2834. -/
public theorem implies1542_2834 :
    TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovPrecompactSeqCompleteInClassS → TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovPrecompactSeqCompleteCardLeCInClassS :=
  fun source x0 x1 x2 h0 h1 h2 _ ↦ @source x0 x1 x2 h0 h1 h2
assert_standard_axioms implies1542_2834

/-- Catalogue relationship between TBE-OP-1574 and TBE-OP-1952. -/
public theorem implies1574_1952 :
    TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductTwoCccRFactorizableGroupsRFactorizable :=
  fun source x0 x1 x2 x3 x4 x5 h0 h1 h2 _ h4 h5 h6 _ ↦ @source x0 x1 x2 x3 x4 x5 h0 h1 h2 h4 h5 h6
assert_standard_axioms implies1574_1952

/-- Catalogue relationship between TBE-OP-1578 and TBE-OP-2865. -/
public theorem implies1578_2865 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.LocallyCompactGroupRetractOfMinimalLocallyCompactGroup → TopologyByExample.OpenProblems.RecentProgress3Part1.LieGroupRetractOfMinimalLocallyCompactGroup :=
  fun source x0 x1 x2 h0 h1 h2 _ ↦ @source x0 x1 x2 h0 h1 h2
assert_standard_axioms implies1578_2865

/-- Catalogue relationship between TBE-OP-1669 and TBE-OP-2532. -/
public theorem implies1669_2532 :
    TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoRegularT1SpaceDindLtLargeInd → TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoT1SpaceDindLtLargeInd :=
  by
    rintro ⟨x0, x1, x2, -, h1, h2, h3⟩
    exact ⟨x0, x1, x2, h1, h2, h3⟩
assert_standard_axioms implies1669_2532

/-- Catalogue relationship between TBE-OP-1710 and TBE-OP-0265. -/
public theorem implies1710_0265 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings2.OxfordLudwigQ5HereditarilyNormalEdDowkerSpace → TopologyByExample.OpenProblems.PearlTopologyProceedings2.RudinB2ExtremallyDisconnectedDowkerSpace :=
  by
    rintro ⟨x0, x1, h0, -, h2⟩
    exact ⟨x0, x1, h0, h2⟩
assert_standard_axioms implies1710_0265

/-- Catalogue relationship between TBE-OP-1710 and TBE-OP-0377. -/
public theorem implies1710_0377 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings2.OxfordLudwigQ5HereditarilyNormalEdDowkerSpace → TopologyByExample.OpenProblems.SetTheoreticFlagship.HereditarilyNormalDowkerSpaceZfc :=
  by
    rintro ⟨x0, x1, h0, h1, -⟩
    exact ⟨x0, x1, h0, h1⟩
assert_standard_axioms implies1710_0377

/-- Catalogue relationship between TBE-OP-1839 and TBE-OP-1403. -/
public theorem exhaustive1839_1403 :
    TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaZeroDimCountablePseudocharOrdinalSubspaceC1 ∨ TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaCountablePseudocharOrdinalSubspaceNotC1 :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaCountablePseudocharOrdinalSubspaceNotC1
    · exact Or.inr he
    · left
      intro x0 x1 h0 h1 h2 h3
      by_contra hc
      apply he
      exact ⟨x0, x1, by tauto⟩
assert_standard_axioms exhaustive1839_1403

/-- Catalogue relationship between TBE-OP-1857 and TBE-OP-0628. -/
public theorem implies1857_0628 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactImpliesCountableTightness → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactCompactImpliesCountableTightness :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies1857_0628

/-- Catalogue relationship between TBE-OP-1858 and TBE-OP-1882. -/
public theorem implies1858_1882 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpSubparacompactImpliesLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubparacompactImpliesLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies1858_1882

/-- Catalogue relationship between TBE-OP-1889 and TBE-OP-1880. -/
public theorem implies1889_1880 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpImageInCountablyTightCompactIsMetrizable → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpImageInCountablyTightCompactIsMetrizable :=
  fun source x0 x1 x2 x3 x4 h0 _ _ h3 h4 h5 h6 ↦ @source x0 x1 x2 x3 x4 h0 h3 h4 h5 h6
assert_standard_axioms implies1889_1880

/-- Catalogue relationship between TBE-OP-1889 and TBE-OP-2316. -/
public theorem implies1889_2316 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpImageInCountablyTightCompactIsMetrizable → TopologyByExample.OpenProblems.TkachukCpOpenProblems.LindelofCpImageInCountablyTightCompactIsMetrizable :=
  fun source x0 x1 x2 x3 x4 h0 _ h2 h3 h4 h5 ↦ @source x0 x1 x2 x3 x4 h0 h2 h3 h4 h5
assert_standard_axioms implies1889_2316

/-- Catalogue relationship between TBE-OP-1905 and TBE-OP-2329. -/
public theorem implies1905_2329 :
    TopologyByExample.OpenProblems.TkachukCpVol4.LinearEmbedCpPreservesLindelof → TopologyByExample.OpenProblems.TkachukCpVol4.MutualLinearEmbedCpPreservesLindelof :=
  fun source x0 x1 x2 x3 h0 h1 h2 _ h4 ↦ @source x0 x1 x2 x3 h0 h1 h2 h4
assert_standard_axioms implies1905_2329

/-- Catalogue relationship between TBE-OP-1999 and TBE-OP-0315. -/
public theorem implies1999_0315 :
    TopologyByExample.OpenProblems.RecentProgress2.TkachenkoContinuousHomImageRFactorizableIsRFactorizable → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableGroupRFactorizable :=
  fun source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h3 h4 h5 h6 ↦ @source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h3 h4 h5 h6
assert_standard_axioms implies1999_0315

/-- Catalogue relationship between TBE-OP-1999 and TBE-OP-3566. -/
public theorem implies1999_3566 :
    TopologyByExample.OpenProblems.RecentProgress2.TkachenkoContinuousHomImageRFactorizableIsRFactorizable → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableCountableClosedIsRFactorizable :=
  fun source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 _ h4 h5 h6 h7 ↦ @source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h4 h5 h6 h7
assert_standard_axioms implies1999_3566

/-- Catalogue relationship between TBE-OP-2005 and TBE-OP-2434. -/
public theorem implies2005_2434 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.TotallyMinimalGroupHasSuitableSet → TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactTotallyMinimalGroupHasSuitableSet :=
  fun source x0 x1 x2 _ h1 ↦ @source x0 x1 x2 h1
assert_standard_axioms implies2005_2434

/-- Catalogue relationship between TBE-OP-2005 and TBE-OP-2868. -/
public theorem implies2005_2868 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.TotallyMinimalGroupHasSuitableSet → TopologyByExample.OpenProblems.RecentProgress3Part1.PrecompactTotallyMinimalGroupHasSuitableSet :=
  fun source x0 x1 x2 _ h1 ↦ @source x0 x1 x2 h1
assert_standard_axioms implies2005_2868

/-- Catalogue relationship between TBE-OP-2126 and TBE-OP-0183. -/
public theorem implies2126_0183 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.JuhaszWeissJakovlevSpaceContinuumSuccZfc → TopologyByExample.OpenProblems.Opit2Ch18To37.JuhaszWeissExistsJakovlevSpaceZfc :=
  by
    rintro ⟨x0, x1, h0, -⟩
    exact ⟨x0, x1, h0⟩
assert_standard_axioms implies2126_0183

/-- Catalogue relationship between TBE-OP-2170 and TBE-OP-3746. -/
public theorem implies2170_3746 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrdered → TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNoguraSeqCompactVietorisSelectionSorgenfreyWellOrdered :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies2170_3746

/-- Catalogue relationship between TBE-OP-2171 and TBE-OP-2619. -/
public theorem implies2171_2619 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakMartinezRuizWeakSelectionImpliesCompactSelection → TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakMartinezRuizSeparableWeakSelectionImpliesCompactSelection :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies2171_2619

/-- Catalogue relationship between TBE-OP-2203 and TBE-OP-0283. -/
public theorem exhaustive2203_0283 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.BetaNatRemainderTimesCccCompactNonHomogeneousZfc ∨ TopologyByExample.OpenProblems.QagtPartQ1.ArhangelskiiBetaNatRemainderHomogeneousProduct :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.QagtPartQ1.ArhangelskiiBetaNatRemainderHomogeneousProduct
    · exact Or.inr he
    · left
      intro x0 x1 h0 h1 h2 h3
      by_contra hc
      apply he
      exact ⟨x0, x1, by tauto⟩
assert_standard_axioms exhaustive2203_0283

/-- Catalogue relationship between TBE-OP-2252 and TBE-OP-3728. -/
public theorem implies2252_3728 :
    TopologyByExample.OpenProblems.QagtPartQ2.TartirNearlyMetacompactCountablyCompactIsCompact → TopologyByExample.OpenProblems.QagtPartQ2.TartirNearlyMetacompactCountablyCompactAlephOneCompact :=
  fun source x0 x1 h0 h1 h2 _ ↦ @source x0 x1 h0 h1 h2
assert_standard_axioms implies2252_3728

/-- Catalogue relationship between TBE-OP-2261 and TBE-OP-3856. -/
public theorem implies2261_3856 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.BuzyakovaCountablyParacompactCountableExtentGDeltaDiagonalSubmetrizable → TopologyByExample.OpenProblems.RecentProgress3Part2.BuzyakovaFirstCountableCountablyParacompactGDeltaDiagonalSubmetrizable :=
  fun source x0 x1 h0 _ h2 h3 h4 ↦ @source x0 x1 h0 h2 h3 h4
assert_standard_axioms implies2261_3856

/-- Catalogue relationship between TBE-OP-2261 and TBE-OP-3857. -/
public theorem implies2261_3857 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.BuzyakovaCountablyParacompactCountableExtentGDeltaDiagonalSubmetrizable → TopologyByExample.OpenProblems.RecentProgress3Part2.BuzyakovaLocallyCompactCountablyParacompactGDeltaDiagonalSubmetrizable :=
  fun source x0 x1 h0 _ h2 h3 h4 ↦ @source x0 x1 h0 h2 h3 h4
assert_standard_axioms implies2261_3857

/-- Catalogue relationship between TBE-OP-2274 and TBE-OP-3108. -/
public theorem implies2274_3108 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofSquareMetacompact → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofCompactSquareMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2274_3108

/-- Catalogue relationship between TBE-OP-2278 and TBE-OP-0630. -/
public theorem implies2278_0630 :
    TopologyByExample.OpenProblems.EncyclopediaAndHandbook.TEquivalentScatteredCompactaNotUEquivalent → TopologyByExample.OpenProblems.EncyclopediaAndHandbook.TEquivalentCompactaNotUEquivalent :=
  by
    rintro ⟨x0, x1, x2, x3, h0, h1, -, h3, h4, -, h6, h7⟩
    exact ⟨x0, x1, x2, x3, h0, h1, h3, h4, h6, h7⟩
assert_standard_axioms implies2278_0630

/-- Catalogue relationship between TBE-OP-2287 and TBE-OP-4142. -/
public theorem implies2287_4142 :
    TopologyByExample.OpenProblems.Opit2Ch38To55.TkachukCpMetacompactGeneralClosedSubspace → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactCompactClosedSubspace :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2287_4142

/-- Catalogue relationship between TBE-OP-2293 and TBE-OP-1907. -/
public theorem implies2293_1907 :
    TopologyByExample.OpenProblems.QagtPartQ2.TkachukScatteredCompactCpPointCountablePiBase → TopologyByExample.OpenProblems.TkachukCpVol4.ScatteredCompactCpPointCountablePiBase :=
  fun source x0 x1 _ h1 h2 h3 ↦ @source x0 x1 h1 h2 h3
assert_standard_axioms implies2293_1907

/-- Catalogue relationship between TBE-OP-2301 and TBE-OP-3214. -/
public theorem implies2301_3214 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpClosedSubspacesSeparableSquare → TopologyByExample.OpenProblems.TkachukCpOpenProblems.ZeroDimCpClosedSubspacesSeparableSquare :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies2301_3214

/-- Catalogue relationship between TBE-OP-2303 and TBE-OP-2746. -/
public theorem implies2303_2746 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilyMetacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilyMetacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2303_2746

/-- Catalogue relationship between TBE-OP-2435 and TBE-OP-1576. -/
public theorem implies2435_1576 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.InfiniteTotallyMinimalGroupHasConvSeq → TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactTotallyMinimalGroupHasConvSeq :=
  fun source x0 x1 x2 h0 _ h2 ↦ @source x0 x1 x2 h0 h2
assert_standard_axioms implies2435_1576

/-- Catalogue relationship between TBE-OP-2440 and TBE-OP-1123. -/
public theorem implies2440_1123 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiCompactGDeltaInParatopGroupDyadic → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetTychonoffParaDyadic :=
  fun source x0 x1 x2 x3 h0 h1 h2 h3 ↦ @source x0 x1 x2 x3 h0 h1 h2 h3
assert_standard_axioms implies2440_1123

/-- Catalogue relationship between TBE-OP-2440 and TBE-OP-2358. -/
public theorem implies2440_2358 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiCompactGDeltaInParatopGroupDyadic → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CompactGDeltaInTychonoffParatopologicalGroupDyadic :=
  fun source x0 x1 x2 x3 h0 h1 h2 _ h4 ↦ @source x0 x1 x2 x3 h0 h1 h2 h4
assert_standard_axioms implies2440_2358

/-- Catalogue relationship between TBE-OP-2495 and TBE-OP-3638. -/
public theorem implies2495_3638 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.LumArcwiseConnectedHomogeneousSmallSimpleClosedCurves → TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis100BellamyArcwiseConnectedHomogeneousSmallCircles :=
  fun source x0 x1 h0 h1 h2 h3 ↦ @source x0 x1 h0 h2 h1 h3
assert_standard_axioms implies2495_3638

/-- Catalogue relationship between TBE-OP-2577 and TBE-OP-2971. -/
public theorem implies2577_2971 :
    TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonTychonoffConnectedSubsetsExactlyCofinite → TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonConnectedSubsetsExactlyCofinite :=
  by
    rintro ⟨x0, x1, h0, -, h2⟩
    exact ⟨x0, x1, h0, h2⟩
assert_standard_axioms implies2577_2971

/-- Catalogue relationship between TBE-OP-2589 and TBE-OP-0975. -/
public theorem exhaustive2589_0975 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakKatetovMaximalMadIsTight ∨ TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakKatetovMaximalMadFamilyZfc :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakKatetovMaximalMadFamilyZfc
    · exact Or.inr he
    · left
      intro x0 h0
      by_contra hc
      apply he
      exact ⟨x0, by tauto⟩
assert_standard_axioms exhaustive2589_0975

/-- Catalogue relationship between TBE-OP-2590 and TBE-OP-0975. -/
public theorem exhaustive2590_0975 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakKatetovMaximalMadIsWeaklyTight ∨ TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakKatetovMaximalMadFamilyZfc :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakKatetovMaximalMadFamilyZfc
    · exact Or.inr he
    · left
      intro x0 h0
      by_contra hc
      apply he
      exact ⟨x0, by tauto⟩
assert_standard_axioms exhaustive2590_0975

/-- Catalogue relationship between TBE-OP-2664 and TBE-OP-0075. -/
public theorem implies2664_0075 :
    TopologyByExample.OpenProblems.GeneralAndOrdered.PavlovConnectedLindelofIrresolvable → TopologyByExample.OpenProblems.GeneralAndOrdered.PavlovRegularConnectedIrresolvable :=
  by
    rintro ⟨x0, x1, h0, h1, h2, h3, -, h5⟩
    exact ⟨x0, x1, h0, h1, h2, h3, h5⟩
assert_standard_axioms implies2664_0075

/-- Catalogue relationship between TBE-OP-2691 and TBE-OP-3692. -/
public theorem implies2691_3692 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings2.NyikosSurveyWatson111ParaLindelofScreenableNormalParacompact → TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonParaLindelofScreenableNormalParacompact :=
  fun source x0 x1 h0 h1 h2 h3 ↦ @source x0 x1 h2 h3 h0 h1
assert_standard_axioms implies2691_3692

/-- Catalogue relationship between TBE-OP-2718 and TBE-OP-2747. -/
public theorem implies2718_2747 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactImpliesRealcompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpMetacompactImpliesRealcompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2718_2747

/-- Catalogue relationship between TBE-OP-2726 and TBE-OP-3116. -/
public theorem implies2726_3116 :
    TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareMetrizable → TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies2726_3116

/-- Catalogue relationship between TBE-OP-2729 and TBE-OP-4384. -/
public theorem implies2729_4384 :
    TopologyByExample.OpenProblems.Opit2Ch38To55.TkachukCpUnitIntervalMetacompactGeneralImpliesCp → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpUnitIntervalMetacompactImpliesCpMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2729_4384

/-- Catalogue relationship between TBE-OP-2736 and TBE-OP-3513. -/
public theorem implies2736_3513 :
    TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyMonolithicCaliberAlephOneCosmic → TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyMonolithicLindelofCaliberAlephOneCosmic :=
  fun source x0 x1 h0 _ h2 h3 ↦ @source x0 x1 h0 h2 h3
assert_standard_axioms implies2736_3513

/-- Catalogue relationship between TBE-OP-2737 and TBE-OP-3890. -/
public theorem implies2737_3890 :
    TopologyByExample.OpenProblems.QagtPartQ2.TkachukScatteredCompactOmegaModMonotonicallySokolov → TopologyByExample.OpenProblems.QagtPartQ2.TkachukScatteredSokolovCompactOmegaModMonotonicallySokolov :=
  fun source x0 x1 h0 h1 h2 _ ↦ @source x0 x1 h0 h1 h2
assert_standard_axioms implies2737_3890

/-- Catalogue relationship between TBE-OP-2756 and TBE-OP-3524. -/
public theorem implies2756_3524 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilyParaLindelofImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilyParaLindelofImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2756_3524

/-- Catalogue relationship between TBE-OP-2760 and TBE-OP-3193. -/
public theorem implies2760_3193 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSigmaMetacompactImpliesLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSigmaMetacompactImpliesLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2760_3193

/-- Catalogue relationship between TBE-OP-2761 and TBE-OP-3194. -/
public theorem implies2761_3194 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSubmetacompactImpliesLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubmetacompactImpliesLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies2761_3194

/-- Catalogue relationship between TBE-OP-2774 and TBE-OP-2333. -/
public theorem implies2774_2333 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At143BooleanGroupAllDenseSubgroupsConnected → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At143AbelianGroupAllDenseSubgroupsConnected :=
  by
    rintro ⟨x0, x1, x2, h0, h1, h2, -, h4⟩
    exact ⟨x0, x1, x2, h0, h1, h2, h4⟩
assert_standard_axioms implies2774_2333

/-- Catalogue relationship between TBE-OP-2824 and TBE-OP-3937. -/
public theorem implies2824_3937 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.TychonoffMoscowParatopologicalGroupDieudonneGroup → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.TychonoffMoscowCountablePsiParatopologicalGroupDieudonneGroup :=
  fun source x0 x1 x2 h0 h1 h2 _ ↦ @source x0 x1 x2 h0 h1 h2
assert_standard_axioms implies2824_3937

/-- Catalogue relationship between TBE-OP-2847 and TBE-OP-2422. -/
public theorem implies2847_2422 :
    TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiQuotientPreimageDugundjiGeneral → TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiQuotientPreimageDugundjiNormal :=
  fun source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 _ h4 h5 ↦ @source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h4 h5
assert_standard_axioms implies2847_2422

/-- Catalogue relationship between TBE-OP-2856 and TBE-OP-3965. -/
public theorem implies2856_3965 :
    TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovAlpha2GroupHasRamseyProperty → TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovTotallyBoundedAlpha2GroupHasRamseyProperty :=
  fun source x0 x1 x2 h0 h1 _ h3 ↦ @source x0 x1 x2 h0 h1 h3
assert_standard_axioms implies2856_3965

/-- Catalogue relationship between TBE-OP-2866 and TBE-OP-3588. -/
public theorem implies2866_3588 :
    TopologyByExample.OpenProblems.RecentProgress3Part1.LocallyMinimalAbelianGroupIsLocallyGtg → TopologyByExample.OpenProblems.RecentProgress3Part1.LocallyMinimalNssAbelianGroupIsLocallyGtg :=
  fun source x0 x1 x2 h0 _ ↦ @source x0 x1 x2 h0
assert_standard_axioms implies2866_3588

/-- Catalogue relationship between TBE-OP-2927 and TBE-OP-1206. -/
public theorem implies2927_1206 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis136BellamyPlanarHiEmbedsTwoPseudoArcs → TopologyByExample.OpenProblems.Opit2Ch18To37.BellamyPlanarHiEmbedsProductTwoPseudoArcs :=
  fun source x0 x1 h0 h1 h2 ↦ @source x0 x1 h0 h2 h1
assert_standard_axioms implies2927_1206

/-- Catalogue relationship between TBE-OP-2976 and TBE-OP-2125. -/
public theorem implies2976_2125 :
    TopologyByExample.OpenProblems.Opit1SetTheoretic.WeissPartitionArrowAllRegular → TopologyByExample.OpenProblems.Opit1SetTheoretic.WeissPartitionArrowAllCountableRegular :=
  fun source x0 x1 _ h1 h2 ↦ @source x0 x1 h1 h2
assert_standard_axioms implies2976_2125

/-- Catalogue relationship between TBE-OP-3010 and TBE-OP-3006. -/
public theorem exhaustive3010_3006 :
    TopologyByExample.OpenProblems.QagtPartQ3.BanakhProtasovOrbitClosureFiberImpliesPPoint ∨ TopologyByExample.OpenProblems.QagtPartQ3.BanakhProtasovExistsOrbitClosureFiberUltrafilterZfc :=
  by
    classical
    by_cases he : TopologyByExample.OpenProblems.QagtPartQ3.BanakhProtasovExistsOrbitClosureFiberUltrafilterZfc
    · exact Or.inr he
    · left
      intro x0 h0
      by_contra hc
      apply he
      exact ⟨x0, by tauto⟩
assert_standard_axioms exhaustive3010_3006

/-- Catalogue relationship between TBE-OP-3035 and TBE-OP-0550. -/
public theorem implies3035_0550 :
    TopologyByExample.OpenProblems.CompactaAndHomogeneity.DowScatteredCompactSequentialOrderGtTwo → TopologyByExample.OpenProblems.SetTheoreticFlagship.CompactSequentialOrderGtTwo :=
  by
    rintro ⟨x0, x1, h0, h1, -, h3, h4⟩
    exact ⟨x0, x1, h0, h1, h3, h4⟩
assert_standard_axioms implies3035_0550

/-- Catalogue relationship between TBE-OP-3046 and TBE-OP-3449. -/
public theorem implies3046_3449 :
    TopologyByExample.OpenProblems.QagtPartQ2.TkachukCompactUniqueUncountableCharIsJapanese → TopologyByExample.OpenProblems.QagtPartQ2.TkachukEberleinUniqueUncountableCharIsJapanese :=
  fun source x0 x1 h0 h1 _ h3 ↦ @source x0 x1 h0 h1 h3
assert_standard_axioms implies3046_3449

/-- Catalogue relationship between TBE-OP-3087 and TBE-OP-4057. -/
public theorem implies3087_4057 :
    TopologyByExample.OpenProblems.QagtPartQ2.GutevCwnConvexGDeltaCompactOrFullSelection → TopologyByExample.OpenProblems.QagtPartQ2.GutevCwnCSpaceConvexGDeltaCompactOrFullSelection :=
  fun source x0 x1 x2 x3 x4 h0 h1 _ h3 ↦ @source x0 x1 x2 x3 x4 h0 h1 h3
assert_standard_axioms implies3087_4057

/-- Catalogue relationship between TBE-OP-3098 and TBE-OP-4369. -/
public theorem implies3098_4369 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.JunnilaDirectedSigmaCushionedRefinementImpliesSubmetacompact → TopologyByExample.OpenProblems.RecentProgress3Part2.YajimaSuborthocompactDirectedSigmaCushionedIsSubmetacompact :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies3098_4369

/-- Catalogue relationship between TBE-OP-3109 and TBE-OP-3873. -/
public theorem implies3109_3873 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactSquareMetacompact → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactCompactSquareMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3109_3873

/-- Catalogue relationship between TBE-OP-3166 and TBE-OP-3159. -/
public theorem implies3166_3159 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukLindelofExpOmegaCofinalCountableIWeight → TopologyByExample.OpenProblems.QagtPartQ3.TkachukFirstCountableLindelofExpOmegaCofinalCountableIWeight :=
  fun source x0 x1 h0 _ h2 h3 ↦ @source x0 x1 h0 h2 h3
assert_standard_axioms implies3166_3159

/-- Catalogue relationship between TBE-OP-3168 and TBE-OP-3138. -/
public theorem implies3168_3138 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukLindelofSigmaCpUniformlyPsiSeparable → TopologyByExample.OpenProblems.QagtPartQ3.TkachukBothLindelofSigmaCpUniformlyPsiSeparable :=
  fun source x0 x1 h0 _ ↦ @source x0 x1 h0
assert_standard_axioms implies3168_3138

/-- Catalogue relationship between TBE-OP-3180 and TBE-OP-3142. -/
public theorem implies3180_3142 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukScatteredCpDenseFrechet → TopologyByExample.OpenProblems.QagtPartQ3.TkachukCountablyCompactScatteredCpDenseFrechet :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies3180_3142

/-- Catalogue relationship between TBE-OP-3180 and TBE-OP-3179. -/
public theorem implies3180_3179 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukScatteredCpDenseFrechet → TopologyByExample.OpenProblems.QagtPartQ3.TkachukPseudocompactScatteredCpDenseFrechet :=
  fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h0 h2
assert_standard_axioms implies3180_3179

/-- Catalogue relationship between TBE-OP-3181 and TBE-OP-1086. -/
public theorem implies3181_1086 :
    TopologyByExample.OpenProblems.QagtPartQ3.TkachukSecondCountableFrechetCpDiscretelyGSelective → TopologyByExample.OpenProblems.QagtPartQ3.TkachukFrechetCpDiscretelyGSelective :=
  by
    rintro ⟨x0, x1, h0, h1, -, h3, h4⟩
    exact ⟨x0, x1, h0, h1, h3, h4⟩
assert_standard_axioms implies3181_1086

/-- Catalogue relationship between TBE-OP-3196 and TBE-OP-3528. -/
public theorem implies3196_3528 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactZdCpBoolMetacompactImpliesLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactZdCpBoolNormalMetacompactImpliesLindelof :=
  fun source x0 x1 h0 h1 h2 h3 _ h5 ↦ @source x0 x1 h0 h1 h2 h3 h5
assert_standard_axioms implies3196_3528

/-- Catalogue relationship between TBE-OP-3198 and TBE-OP-2751. -/
public theorem implies3198_2751 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpClosedSeparableHereditaryToSubspaces → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpClosedSeparableHereditaryToClosedSubspaces :=
  fun source x0 x1 x2 h0 _ h2 ↦ @source x0 x1 x2 h0 h2
assert_standard_axioms implies3198_2751

/-- Catalogue relationship between TBE-OP-3201 and TBE-OP-3525. -/
public theorem implies3201_3525 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofSquareMetaLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpLindelofSquareMetaLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3201_3525

/-- Catalogue relationship between TBE-OP-3202 and TBE-OP-3526. -/
public theorem implies3202_3526 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofSquareSubparacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpLindelofSquareSubparacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3202_3526

/-- Catalogue relationship between TBE-OP-3220 and TBE-OP-2775. -/
public theorem implies3220_2775 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At162ProductGDeltaTightGroupsGDeltaTight → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At162ProductGDeltaTightCountablePseudocharGroups :=
  fun source x0 x1 x2 x3 x4 x5 h0 h1 h2 _ h4 h5 h6 _ ↦ @source x0 x1 x2 x3 x4 x5 h0 h1 h2 h4 h5 h6
assert_standard_axioms implies3220_2775

/-- Catalogue relationship between TBE-OP-3284 and TBE-OP-4173. -/
public theorem incompatible3284_4173 :
    ¬ (TopologyByExample.OpenProblems.RecentProgress2.ArhangelskiiHusekProductPseudocompactQuasitopologicalGroups ∧ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.TwoPseudocompactMoscowQuasitopologicalGroupsNonPseudocompactProduct) :=
  by
    classical
    rintro ⟨hu, ⟨x0, x1, x2, x3, x4, x5, facts⟩⟩
    have h := @hu x0 x1 x2 x3 x4 x5
    clear hu
    tauto
assert_standard_axioms incompatible3284_4173

/-- Catalogue relationship between TBE-OP-3294 and TBE-OP-3291. -/
public theorem implies3294_3291 :
    TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovRamseyGroupIsAlpha2 → TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovFrechetRamseyGroupIsAlpha2 :=
  fun source x0 x1 x2 h0 h1 _ h3 ↦ @source x0 x1 x2 h0 h1 h3
assert_standard_axioms implies3294_3291

/-- Catalogue relationship between TBE-OP-3331 and TBE-OP-3328. -/
public theorem implies3331_3328 :
    TopologyByExample.OpenProblems.Opit2Ch18To37.CharatonikLambdaDendroidNonUnicoherentF2 → TopologyByExample.OpenProblems.Opit2Ch18To37.CastanedaHereditarilyUnicoherentNonUnicoherentF2 :=
  by
    rintro ⟨x0, x1, h0, h1, -, h3⟩
    exact ⟨x0, x1, h0, h1, h3⟩
assert_standard_axioms implies3331_3328

/-- Catalogue relationship between TBE-OP-3435 and TBE-OP-3745. -/
public theorem implies3435_3745 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNoguraProperlyContWeakSelectionWeaklyOrderable → TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNoguraSepFirstCountLocallyCompactProperlyContWeakOrderable :=
  fun source x0 x1 h0 _ _ _ h4 ↦ @source x0 x1 h0 h4
assert_standard_axioms implies3435_3745

/-- Catalogue relationship between TBE-OP-3489 and TBE-OP-4269. -/
public theorem implies3489_4269 :
    TopologyByExample.OpenProblems.QagtPartQ2.TartirNearlyMetacompactOnDenseCountablyCompactIsCompact → TopologyByExample.OpenProblems.QagtPartQ2.TartirNearlyMetacompactOnDenseAlephOneCompact :=
  fun source x0 x1 h0 h1 h2 _ ↦ @source x0 x1 h0 h1 h2
assert_standard_axioms implies3489_4269

/-- Catalogue relationship between TBE-OP-3517 and TBE-OP-1899. -/
public theorem implies3517_1899 :
    TopologyByExample.OpenProblems.QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic → TopologyByExample.OpenProblems.TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork :=
  fun source x0 x1 x2 x3 x4 _ h1 h2 h3 h4 h5 h6 h7 ↦ @source x0 x1 x2 x3 x4 h1 h2 h3 h4 h5 h6 h7
assert_standard_axioms implies3517_1899

/-- Catalogue relationship between TBE-OP-3530 and TBE-OP-3895. -/
public theorem implies3530_3895 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilySubparacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySubparacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3530_3895

/-- Catalogue relationship between TBE-OP-3531 and TBE-OP-3896. -/
public theorem implies3531_3896 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofSquareSubmetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpLindelofSquareSubmetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3531_3896

/-- Catalogue relationship between TBE-OP-3532 and TBE-OP-3897. -/
public theorem implies3532_3897 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpMetaLindelofSquareMetaLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpMetaLindelofSquareMetaLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3532_3897

/-- Catalogue relationship between TBE-OP-3638 and TBE-OP-2495. -/
public theorem implies3638_2495 :
    TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis100BellamyArcwiseConnectedHomogeneousSmallCircles → TopologyByExample.OpenProblems.Opit2Ch18To37.LumArcwiseConnectedHomogeneousSmallSimpleClosedCurves :=
  fun source x0 x1 h0 h1 h2 h3 ↦ @source x0 x1 h0 h2 h1 h3
assert_standard_axioms implies3638_2495

/-- Catalogue relationship between TBE-OP-3692 and TBE-OP-2691. -/
public theorem implies3692_2691 :
    TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonParaLindelofScreenableNormalParacompact → TopologyByExample.OpenProblems.PearlTopologyProceedings2.NyikosSurveyWatson111ParaLindelofScreenableNormalParacompact :=
  fun source x0 x1 h0 h1 h2 h3 ↦ @source x0 x1 h2 h3 h0 h1
assert_standard_axioms implies3692_2691

/-- Catalogue relationship between TBE-OP-3905 and TBE-OP-4147. -/
public theorem implies3905_4147 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilyMetacompactSquareHereditarilyMetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilyMetacompactSquareHereditarilyMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3905_4147

/-- Catalogue relationship between TBE-OP-3907 and TBE-OP-4148. -/
public theorem implies3907_4148 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilySigmaMetacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3907_4148

/-- Catalogue relationship between TBE-OP-3909 and TBE-OP-4149. -/
public theorem implies3909_4149 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofSquareSigmaMetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpLindelofSquareSigmaMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3909_4149

/-- Catalogue relationship between TBE-OP-3911 and TBE-OP-4150. -/
public theorem implies3911_4150 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSubparacompactSquareSubparacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubparacompactSquareSubparacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies3911_4150

/-- Catalogue relationship between TBE-OP-3998 and TBE-OP-4000. -/
public theorem implies3998_4000 :
    TopologyByExample.OpenProblems.HoustonAndNadlerContinua.LelekLocallyCompactNonseparatingPlanarContinuousBijectionHomeo → TopologyByExample.OpenProblems.HoustonAndNadlerContinua.LelekNonseparatingPlanarContinuousBijectionHomeo :=
  by
    rintro ⟨x0, -, h1, h2, h3, h4⟩
    exact ⟨x0, h1, h2, h3, h4⟩
assert_standard_axioms implies3998_4000

/-- Catalogue relationship between TBE-OP-4152 and TBE-OP-4392. -/
public theorem implies4152_4392 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilySubmetacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySubmetacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4152_4392

/-- Catalogue relationship between TBE-OP-4155 and TBE-OP-4393. -/
public theorem implies4155_4393 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.IteratedCpHereditarilyMetacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactIteratedCpHereditarilyMetacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4155_4393

/-- Catalogue relationship between TBE-OP-4156 and TBE-OP-4394. -/
public theorem implies4156_4394 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.IteratedCpSubparacompactImpliesLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactIteratedCpSubparacompactImpliesLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4156_4394

/-- Catalogue relationship between TBE-OP-4281 and TBE-OP-4282. -/
public theorem implies4281_4282 :
    TopologyByExample.OpenProblems.RecentProgress3Part2.CostantiniGutevCompleteMetricTotallyDDisconnectedProximalSelection → TopologyByExample.OpenProblems.RecentProgress3Part2.CostantiniGutevStronglyZdCompleteMetricTotallyDDisconnectedProximal :=
  fun source x0 x1 _ h1 h2 ↦ @source x0 x1 h1 h2
assert_standard_axioms implies4281_4282

/-- Catalogue relationship between TBE-OP-4360 and TBE-OP-4127. -/
public theorem implies4360_4127 :
    TopologyByExample.OpenProblems.QagtPartQ2.TkachukPower2017DSeparable2016And2018Not → TopologyByExample.OpenProblems.QagtPartQ2.TkachukPower2016NotDSeparablePower2017DSeparable :=
  by
    rintro ⟨x0, x1, h0, h1, h2, -⟩
    exact ⟨x0, x1, h0, h1, h2⟩
assert_standard_axioms implies4360_4127

/-- Catalogue relationship between TBE-OP-4383 and TBE-OP-3871. -/
public theorem implies4383_3871 :
    TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpContinuousSurjectionOntoSquare → TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpContinuousSurjectionOntoSquareCompact :=
  fun source x0 x1 h0 h1 _ _ ↦ @source x0 x1 h0 h1
assert_standard_axioms implies4383_3871

/-- Catalogue relationship between TBE-OP-4396 and TBE-OP-4562. -/
public theorem implies4396_4562 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilySubparacompactSquareHereditarilySubparacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySubparacompactSquareHereditarilySubparacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4396_4562

/-- Catalogue relationship between TBE-OP-4398 and TBE-OP-4563. -/
public theorem implies4398_4563 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSigmaMetacompactSquareSigmaMetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSigmaMetacompactSquareSigmaMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4398_4563

/-- Catalogue relationship between TBE-OP-4400 and TBE-OP-4564. -/
public theorem implies4400_4564 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSubmetacompactSquareSubmetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubmetacompactSquareSubmetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4400_4564

/-- Catalogue relationship between TBE-OP-4463 and TBE-OP-4610. -/
public theorem implies4463_4610 :
    TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukTransfiniteIndEqIndInfty → TopologyByExample.OpenProblems.QagtPartQ1.FedorchukTrIndMStabilizationImpliesTrIndInfty :=
  fun source x0 x1 h0 h1 _ ↦ @source x0 x1 h0 h1
assert_standard_axioms implies4463_4610

/-- Catalogue relationship between TBE-OP-4567 and TBE-OP-4660. -/
public theorem implies4567_4660 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.IteratedCpHereditarilySubparacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactIteratedCpHereditarilySubparacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4567_4660

/-- Catalogue relationship between TBE-OP-4568 and TBE-OP-4661. -/
public theorem implies4568_4661 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.IteratedCpSigmaMetacompactImpliesLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactIteratedCpSigmaMetacompactImpliesLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4568_4661

/-- Catalogue relationship between TBE-OP-4573 and TBE-OP-4421. -/
public theorem implies4573_4421 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.HomomorphicImageRThreeFactorizableParatopologicalGroup → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientRThreeFactorizableParatopologicalGroup :=
  fun source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h3 h4 h5 _ h7 ↦ @source x0 x1 x2 x3 x4 x5 x6 h0 h1 h2 h3 h4 h5 h7
assert_standard_axioms implies4573_4421

/-- Catalogue relationship between TBE-OP-4663 and TBE-OP-4731. -/
public theorem implies4663_4731 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilySigmaMetacompactSquareHereditarilySigmaMetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySigmaMetacompactSquareHereditarilySigmaMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4663_4731

/-- Catalogue relationship between TBE-OP-4732 and TBE-OP-4761. -/
public theorem implies4732_4761 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpHereditarilySubmetacompactSquareHereditarilySubmetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySubmetacompactSquareHereditarilySubmetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4732_4761

/-- Catalogue relationship between TBE-OP-4733 and TBE-OP-4762. -/
public theorem implies4733_4762 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.IteratedCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactIteratedCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4733_4762

/-- Catalogue relationship between TBE-OP-4763 and TBE-OP-4798. -/
public theorem implies4763_4798 :
    TopologyByExample.OpenProblems.TkachukCpOpenProblems.IteratedCpHereditarilySubmetacompactImpliesHereditarilyMetacompact → TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactIteratedCpHereditarilySubmetacompactImpliesHereditarilyMetacompact :=
  fun source x0 x1 h0 _ _ h3 ↦ @source x0 x1 h0 h3
assert_standard_axioms implies4763_4798

/-- Catalogue relationship between TBE-OP-4956 and TBE-OP-1141. -/
public theorem implies4956_1141 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SeparableRFactorizableCountableExtentNonLindelofZFC → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.RFactorizableCountableExtentNonLindelofZFC :=
  by
    rintro ⟨x0, x1, x2, h0, h1, -, h3, h4, h5⟩
    exact ⟨x0, x1, x2, h0, h1, h3, h4, h5⟩
assert_standard_axioms implies4956_1141

/-- Catalogue relationship between TBE-OP-4957 and TBE-OP-1141. -/
public theorem implies4957_1141 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalSeparableRFactorizableCountableExtentNonLindelofZFC → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.RFactorizableCountableExtentNonLindelofZFC :=
  by
    rintro ⟨x0, x1, x2, h0, h1, -, -, h4, h5, h6⟩
    exact ⟨x0, x1, x2, h0, h1, h4, h5, h6⟩
assert_standard_axioms implies4957_1141

/-- Catalogue relationship between TBE-OP-4957 and TBE-OP-1522. -/
public theorem implies4957_1522 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalSeparableRFactorizableCountableExtentNonLindelofZFC → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalRFactorizableCountableExtentNonLindelofZFC :=
  by
    rintro ⟨x0, x1, x2, h0, h1, h2, -, h4, h5, h6⟩
    exact ⟨x0, x1, x2, h0, h1, h2, h4, h5, h6⟩
assert_standard_axioms implies4957_1522

/-- Catalogue relationship between TBE-OP-4957 and TBE-OP-4956. -/
public theorem implies4957_4956 :
    TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalSeparableRFactorizableCountableExtentNonLindelofZFC → TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SeparableRFactorizableCountableExtentNonLindelofZFC :=
  by
    rintro ⟨x0, x1, x2, h0, h1, -, h3, h4, h5, h6⟩
    exact ⟨x0, x1, x2, h0, h1, h3, h4, h5, h6⟩
assert_standard_axioms implies4957_4956

/-- Catalogue relationship between TBE-OP-4958 and TBE-OP-2481. -/
public theorem implies4958_2481 :
    TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraRegularNonZeroDimDenseSelectionValues → TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraNonZeroDimDenseSelectionValues :=
  by
    rintro ⟨x0, x1, h0, h1, -, h3, h4⟩
    exact ⟨x0, x1, h0, h1, h3, h4⟩
assert_standard_axioms implies4958_2481

namespace implies4965_4966Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : CompactSpace X) (h1 : TopologyByExample.CWComplexSpace X) (h2 : TopologyByExample.AsphericalSpace X) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := @TopologyByExample.AsphericalCW.torsionFree X _ h0 h1 h2

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AsphericalSpace X) (h1 : CompactSpace X) (h2 : PreconnectedSpace X) (h3 : TopologyByExample.CWComplexSpace X) (h4 : ¬(TopologyByExample.TorsionFreeHomologySpace X)) :
    (CompactSpace X) ∧
    (PreconnectedSpace X) ∧
    (TopologyByExample.CWComplexSpace X) ∧
    (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧
    (¬(TopologyByExample.TorsionFreeHomologySpace X)) := by
  have h5 : TopologyByExample.TorsionFreeFundamentalGroupSpace X := (@deriveProfileRule0 X t h1 h3 h0)
  exact ⟨h1, h2, h3, h5, h4⟩
end implies4965_4966Proof

/-- Catalogue relationship between TBE-OP-4965 and TBE-OP-4966. -/
public theorem implies4965_4966 :
    TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x004AsphericalAndNotTorsionFreeHomology → TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies4965_4966Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies4965_4966

namespace implies4980_4969Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : TopologyByExample.CWComplexSpace X) (h3 : TopologyByExample.EulerCharacteristicZeroSpace X) (h4 : TopologyByExample.FixedPointProperty X) :
    (CompactSpace X) ∧
    (PreconnectedSpace X) ∧
    (TopologyByExample.CWComplexSpace X) ∧
    (TopologyByExample.FixedPointProperty X) ∧
    (¬(TopologyByExample.RationallyAcyclicSpace X)) := by
  have h5 : ¬(TopologyByExample.RationallyAcyclicSpace X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h3)
  exact ⟨h0, h1, h2, h4, h5⟩
end implies4980_4969Proof

/-- Catalogue relationship between TBE-OP-4980 and TBE-OP-4969. -/
public theorem implies4980_4969 :
    TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x019EulerCharacteristicZeroAndFixedPoinH99F1BC → TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x008NotRationallyAcyclicAndFixedPointProperty :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies4980_4969Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies4980_4969

namespace implies4982_4985Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : LocallyPathConnectedSpace X) (h1 : TopologyByExample.AbelianFundamentalGroupSpace X) (h2 : TopologyByExample.TrivialFirstHomologySpace X) :
    TopologyByExample.FiniteFundamentalGroupSpace X := @TopologyByExample.FiniteT0.finiteFundamentalGroup_of_abelian_of_trivialFirstHomology X _ h0 h1 h2

private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AbelianFundamentalGroupSpace X) (h1 : CompactSpace X) (h2 : PreconnectedSpace X) (h3 : TopologyByExample.CWComplexSpace X) (h4 : ¬(TopologyByExample.FiniteFundamentalGroupSpace X)) (h5 : ¬(TopologyByExample.AdmitsHSpaceStructure X)) :
    (TopologyByExample.AbelianFundamentalGroupSpace X) ∧
    (CompactSpace X) ∧
    (PreconnectedSpace X) ∧
    (TopologyByExample.CWComplexSpace X) ∧
    (¬(TopologyByExample.AdmitsHSpaceStructure X)) ∧
    (¬(TopologyByExample.TrivialFirstHomologySpace X)) := by
  have h6 : LocallyPathConnectedSpace X := (@deriveProfileRule1 X t h3)
  have h7 : ¬(TopologyByExample.TrivialFirstHomologySpace X) := (fun hx ↦ h4 (@deriveProfileRule0 X t h6 h0 hx))
  exact ⟨h0, h1, h2, h3, h5, h7⟩
end implies4982_4985Proof

/-- Catalogue relationship between TBE-OP-4982 and TBE-OP-4985. -/
public theorem implies4982_4985 :
    TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 → TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5⟩
    exact ⟨X, t, implies4982_4985Proof.deriveProfile X a0 a1 a2 a3 a4 a5⟩
assert_standard_axioms implies4982_4985

namespace implies4995_4975Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
private theorem deriveProfileRule1 (X : Type) [TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : TopologyByExample.CWComplexSpace X) (h3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    ¬(TopologyByExample.RationallyAcyclicSpace X) := (fun hx ↦ TopologyByExample.Lefschetz.tbe_op_4978 ⟨X, inferInstance, h0, h1, h2, h3, hx⟩)

private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [ContractibleSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_compact_contractible_admitsHSpaceStructure
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : ContractibleSpace X) (h3 : TopologyByExample.CWComplexSpace X) (h4 : TopologyByExample.HomogeneousSpace X) (h5 : ¬(Subsingleton X)) :
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) ∧
    (CompactSpace X) ∧
    (PreconnectedSpace X) ∧
    (TopologyByExample.CWComplexSpace X) ∧
    (TopologyByExample.AdmitsHSpaceStructure X) ∧
    (TopologyByExample.HomogeneousSpace X) := by
  have h6 : TopologyByExample.RationallyAcyclicSpace X := (@deriveProfileRule2 X t h2)
  have h7 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction (fun hx ↦ (@deriveProfileRule1 X t h0 h1 h3 hx) h6)
  have h8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h5 (@deriveProfileRule0 X t hx h7))
  have h9 : TopologyByExample.AdmitsHSpaceStructure X := (@deriveProfileRule3 X t h3 h0 h2)
  exact ⟨h8, h0, h1, h3, h9, h4⟩
end implies4995_4975Proof

/-- Catalogue relationship between TBE-OP-4995 and TBE-OP-4975. -/
public theorem implies4995_4975 :
    TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x034ContractibleAndNotSubsingletonAndHoH052892 → TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x014HSpaceAndHomogeneousAndNotAdmitsTopH956207 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5⟩
    exact ⟨X, t, implies4995_4975Proof.deriveProfile X a0 a1 a2 a3 a4 a5⟩
assert_standard_axioms implies4995_4975

namespace implies4995_5492Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
private theorem deriveProfileRule1 (X : Type) [TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : TopologyByExample.CWComplexSpace X) (h3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    ¬(TopologyByExample.RationallyAcyclicSpace X) := (fun hx ↦ TopologyByExample.Lefschetz.tbe_op_4978 ⟨X, inferInstance, h0, h1, h2, h3, hx⟩)

private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    (TopologyByExample.CWComplexes.cw_connected_locallyCompact_polish (X := X)).1
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_compact_locallyCompact
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finiteDimensional
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : ContractibleSpace X) (h3 : TopologyByExample.CWComplexSpace X) (h4 : TopologyByExample.HomogeneousSpace X) (h5 : ¬(Subsingleton X)) :
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) ∧
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (ContractibleSpace X) ∧
    (TopologyByExample.FiniteDimensionalSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h6 : TopologyByExample.RationallyAcyclicSpace X := (@deriveProfileRule2 X t h2)
  have h7 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction (fun hx ↦ (@deriveProfileRule1 X t h0 h1 h3 hx) h6)
  have h8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h5 (@deriveProfileRule0 X t hx h7))
  have h9 : LocallyCompactSpace X := (@deriveProfileRule4 X t h3 h0)
  have h10 : TopologicalSpace.IsCompletelyMetrizableSpace X := (@deriveProfileRule3 X t h3 h1 h9)
  have h11 : TopologyByExample.FiniteDimensionalSpace X := (@deriveProfileRule5 X t h3 h0)
  have h12 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule6 X t h3 h0)
  exact ⟨h8, h10, h2, h11, h4, h12⟩
end implies4995_5492Proof

/-- Catalogue relationship between TBE-OP-4995 and TBE-OP-5492. -/
public theorem implies4995_5492 :
    TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x034ContractibleAndNotSubsingletonAndHoH052892 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x141ContractibleAndHomogeneousAndNotAdmitsTopologicalGHB7372F :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5⟩
    exact ⟨X, t, implies4995_5492Proof.deriveProfile X a0 a1 a2 a3 a4 a5⟩
assert_standard_axioms implies4995_5492

namespace implies4995_5506Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
private theorem deriveProfileRule1 (X : Type) [TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : TopologyByExample.CWComplexSpace X) (h3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    ¬(TopologyByExample.RationallyAcyclicSpace X) := (fun hx ↦ TopologyByExample.Lefschetz.tbe_op_4978 ⟨X, inferInstance, h0, h1, h2, h3, hx⟩)

private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_bihomogeneous
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    (TopologyByExample.CWComplexes.cw_connected_locallyCompact_polish (X := X)).1
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_compact_locallyCompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_separable
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finiteDimensional
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] [SecondCountableTopology X] [RegularSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_metrizable
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : PreconnectedSpace X) (h2 : ContractibleSpace X) (h3 : TopologyByExample.CWComplexSpace X) (h4 : TopologyByExample.HomogeneousSpace X) (h5 : ¬(Subsingleton X)) :
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) ∧
    (TopologyByExample.BihomogeneousSpace X) ∧
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (ContractibleSpace X) ∧
    (TopologyByExample.CountableDimensionalSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h6 : TopologyByExample.RationallyAcyclicSpace X := (@deriveProfileRule2 X t h2)
  have h7 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction (fun hx ↦ (@deriveProfileRule1 X t h0 h1 h3 hx) h6)
  have h8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h5 (@deriveProfileRule0 X t hx h7))
  have h9 : LocallyCompactSpace X := (@deriveProfileRule5 X t h3 h0)
  have h10 : TopologicalSpace.IsCompletelyMetrizableSpace X := (@deriveProfileRule4 X t h3 h1 h9)
  have h11 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule6 X t h3 h0)
  have h12 : TopologyByExample.FiniteDimensionalSpace X := (@deriveProfileRule9 X t h3 h0)
  have h13 : TopologyByExample.StronglyLocallyHomogeneousSpace X := (@deriveProfileRule8 X t h3 h12 h4)
  have h14 : TopologyByExample.CountableDenseHomogeneousSpace X := (@deriveProfileRule7 X t h10 h13)
  have h15 : TopologyByExample.BihomogeneousSpace X := (@deriveProfileRule3 X t h10 h11 h1 h9 h14)
  have h16 : TopologicalSpace.MetrizableSpace X := (@deriveProfileRule12 X t h3 h0)
  have h17 : SecondCountableTopology X := (@deriveProfileRule11 X t h16 h11)
  have h18 : RegularSpace X := (@deriveProfileRule13 X t h16)
  have h19 : TopologyByExample.CountableDimensionalSpace X := (@deriveProfileRule10 X t h12 h17 h18)
  exact ⟨h8, h15, h10, h2, h19, h11⟩
end implies4995_5506Proof

/-- Catalogue relationship between TBE-OP-4995 and TBE-OP-5506. -/
public theorem implies4995_5506 :
    TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x034ContractibleAndNotSubsingletonAndHoH052892 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x155ContractibleAndBihomogeneousAndNotAdmitsTopologicaH419A3E :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5⟩
    exact ⟨X, t, implies4995_5506Proof.deriveProfile X a0 a1 a2 a3 a4 a5⟩
assert_standard_axioms implies4995_5506

namespace implies4999_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h1 : CompactSpace X) (h2 : TopologicalSpace.SeparableSpace X) (h3 : SeqCompactSpace X) (h4 : T2Space X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h5 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx h4) h3)
  have h6 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h2)
  exact ⟨h0, h1, h5, h6, h4⟩
end implies4999_5003Proof

/-- Catalogue relationship between TBE-OP-4999 and TBE-OP-5003. -/
public theorem implies4999_5003 :
    TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies4999_5003Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies4999_5003

namespace implies5010_5181Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : LocallyConnectedSpace X) (h2 : ¬(LocallyPathConnectedSpace X)) (h3 : PerfectlyNormalSpace X) :
    (LocallyConnectedSpace X) ∧
    (¬(LocallyPathConnectedSpace X)) ∧
    (PerfectlyNormalSpace X) ∧
    (WeaklyLocallyCompactSpace X) := by
  have h4 : WeaklyLocallyCompactSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h1, h2, h3, h4⟩
end implies5010_5181Proof

/-- Catalogue relationship between TBE-OP-5010 and TBE-OP-5181. -/
public theorem implies5010_5181 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA4x001PerfectlyNormalAndLocallyConnecHD38729 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x040PerfectlyNormalAndLocallyConnectedAndNotLocallyH506100 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3⟩
    exact ⟨X, t, implies5010_5181Proof.deriveProfile X a0 a1 a2 a3⟩
assert_standard_axioms implies5010_5181

namespace implies5012_5226Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : LocallyConnectedSpace X) (h2 : ¬(TopologicalSpace.MetrizableSpace X)) (h3 : PerfectlyNormalSpace X) (h4 : T0Space X) :
    (CompactSpace X) ∧
    (LocallyConnectedSpace X) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(SecondCountableTopology X)) := by
  have h5 : CompletelyNormalSpace X := (@deriveProfileRule4 X t h3)
  have h6 : NormalSpace X := (@deriveProfileRule3 X t h5)
  have h7 : R0Space X := (@deriveProfileRule5 X t h3)
  have h8 : CompletelyRegularSpace X := (@deriveProfileRule2 X t h6 h7)
  have h9 : RegularSpace X := (@deriveProfileRule1 X t h8)
  have h10 : SigmaCompactSpace X := (@deriveProfileRule9 X t h0)
  have h11 : LindelofSpace X := (@deriveProfileRule8 X t h10)
  have h12 : TopologyByExample.RealcompactSpace X := (@deriveProfileRule7 X t h8 h4 h11)
  have h13 : T2Space X := (@deriveProfileRule6 X t h12)
  have h14 : ¬(SecondCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule0 X t h9 h13 hx))
  exact ⟨h0, h1, h3, h14⟩
end implies5012_5226Proof

/-- Catalogue relationship between TBE-OP-5012 and TBE-OP-5226. -/
public theorem implies5012_5226 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5012_5226Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5012_5226

namespace implies5012_5310Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : LocallyConnectedSpace X) (h2 : ¬(TopologicalSpace.MetrizableSpace X)) (h3 : PerfectlyNormalSpace X) (h4 : T0Space X) :
    (LocallyConnectedSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) ∧
    (PerfectlyNormalSpace X) ∧
    (T0Space X) ∧
    (WeaklyLocallyCompactSpace X) := by
  have h5 : WeaklyLocallyCompactSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h1, h2, h3, h4, h5⟩
end implies5012_5310Proof

/-- Catalogue relationship between TBE-OP-5012 and TBE-OP-5310. -/
public theorem implies5012_5310 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x196T0AndPerfectlyNormalAndLocallyConnectedAndNotMeHDB3D7A :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5012_5310Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5012_5310

namespace implies5013_5012Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) (h2 : LocallyPathConnectedSpace X) (h3 : PerfectlyNormalSpace X) (h4 : T1Space X) :
    (CompactSpace X) ∧
    (LocallyConnectedSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) ∧
    (PerfectlyNormalSpace X) ∧
    (T0Space X) := by
  have h5 : LocallyConnectedSpace X := (@deriveProfileRule0 X t h2)
  have h6 : WeaklyLocallyCompactSpace X := (@deriveProfileRule2 X t h0)
  have h7 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@deriveProfileRule1 X t hx h6))
  have h8 : T0Space X := (@deriveProfileRule3 X t h4)
  exact ⟨h0, h5, h7, h3, h8⟩
end implies5013_5012Proof

/-- Catalogue relationship between TBE-OP-5013 and TBE-OP-5012. -/
public theorem implies5013_5012 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF → TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5013_5012Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5013_5012

namespace implies5013_5226Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) (h2 : LocallyPathConnectedSpace X) (h3 : PerfectlyNormalSpace X) (h4 : T1Space X) :
    (CompactSpace X) ∧
    (LocallyConnectedSpace X) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(SecondCountableTopology X)) := by
  have h5 : LocallyConnectedSpace X := (@deriveProfileRule0 X t h2)
  have h6 : CompletelyNormalSpace X := (@deriveProfileRule5 X t h3)
  have h7 : NormalSpace X := (@deriveProfileRule4 X t h6)
  have h8 : R0Space X := (@deriveProfileRule6 X t h3)
  have h9 : CompletelyRegularSpace X := (@deriveProfileRule3 X t h7 h8)
  have h10 : RegularSpace X := (@deriveProfileRule2 X t h9)
  have h11 : T0Space X := (@deriveProfileRule9 X t h4)
  have h12 : SigmaCompactSpace X := (@deriveProfileRule11 X t h0)
  have h13 : LindelofSpace X := (@deriveProfileRule10 X t h12)
  have h14 : TopologyByExample.RealcompactSpace X := (@deriveProfileRule8 X t h9 h11 h13)
  have h15 : T2Space X := (@deriveProfileRule7 X t h14)
  have h16 : WeaklyLocallyCompactSpace X := (@deriveProfileRule13 X t h0)
  have h17 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@deriveProfileRule12 X t hx h16))
  have h18 : ¬(SecondCountableTopology X) := (fun hx ↦ h17 (@deriveProfileRule1 X t h10 h15 hx))
  exact ⟨h0, h5, h3, h18⟩
end implies5013_5226Proof

/-- Catalogue relationship between TBE-OP-5013 and TBE-OP-5226. -/
public theorem implies5013_5226 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5013_5226Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5013_5226

namespace implies5013_5248Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) (h2 : LocallyPathConnectedSpace X) (h3 : PerfectlyNormalSpace X) (h4 : T1Space X) :
    (CountablyCompactSpace X) ∧
    (LocallyPathConnectedSpace X) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(SecondCountableTopology X)) := by
  have h5 : CountablyCompactSpace X := (@deriveProfileRule0 X t h0)
  have h6 : CompletelyNormalSpace X := (@deriveProfileRule5 X t h3)
  have h7 : NormalSpace X := (@deriveProfileRule4 X t h6)
  have h8 : R0Space X := (@deriveProfileRule6 X t h3)
  have h9 : CompletelyRegularSpace X := (@deriveProfileRule3 X t h7 h8)
  have h10 : RegularSpace X := (@deriveProfileRule2 X t h9)
  have h11 : T0Space X := (@deriveProfileRule9 X t h4)
  have h12 : SigmaCompactSpace X := (@deriveProfileRule11 X t h0)
  have h13 : LindelofSpace X := (@deriveProfileRule10 X t h12)
  have h14 : TopologyByExample.RealcompactSpace X := (@deriveProfileRule8 X t h9 h11 h13)
  have h15 : T2Space X := (@deriveProfileRule7 X t h14)
  have h16 : WeaklyLocallyCompactSpace X := (@deriveProfileRule13 X t h0)
  have h17 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@deriveProfileRule12 X t hx h16))
  have h18 : ¬(SecondCountableTopology X) := (fun hx ↦ h17 (@deriveProfileRule1 X t h10 h15 hx))
  exact ⟨h5, h2, h3, h18⟩
end implies5013_5248Proof

/-- Catalogue relationship between TBE-OP-5013 and TBE-OP-5248. -/
public theorem implies5013_5248 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x120PerfectlyNormalAndLocallyPathConnectedAndNotSecH6E8FD5 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5013_5248Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5013_5248

namespace implies5013_5252Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) (h2 : LocallyPathConnectedSpace X) (h3 : PerfectlyNormalSpace X) (h4 : T1Space X) :
    (LindelofSpace X) ∧
    (LocallyPathConnectedSpace X) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(SecondCountableTopology X)) ∧
    (WeaklyLocallyCompactSpace X) := by
  have h5 : SigmaCompactSpace X := (@deriveProfileRule1 X t h0)
  have h6 : LindelofSpace X := (@deriveProfileRule0 X t h5)
  have h7 : CompletelyNormalSpace X := (@deriveProfileRule6 X t h3)
  have h8 : NormalSpace X := (@deriveProfileRule5 X t h7)
  have h9 : R0Space X := (@deriveProfileRule7 X t h3)
  have h10 : CompletelyRegularSpace X := (@deriveProfileRule4 X t h8 h9)
  have h11 : RegularSpace X := (@deriveProfileRule3 X t h10)
  have h12 : T0Space X := (@deriveProfileRule10 X t h4)
  have h13 : TopologyByExample.RealcompactSpace X := (@deriveProfileRule9 X t h10 h12 h6)
  have h14 : T2Space X := (@deriveProfileRule8 X t h13)
  have h15 : WeaklyLocallyCompactSpace X := (@deriveProfileRule12 X t h0)
  have h16 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@deriveProfileRule11 X t hx h15))
  have h17 : ¬(SecondCountableTopology X) := (fun hx ↦ h16 (@deriveProfileRule2 X t h11 h14 hx))
  exact ⟨h6, h2, h3, h17, h15⟩
end implies5013_5252Proof

/-- Catalogue relationship between TBE-OP-5013 and TBE-OP-5252. -/
public theorem implies5013_5252 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x124PerfectlyNormalAndLocallyPathConnectedAndNotSecH0310F6 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5013_5252Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5013_5252

namespace implies5013_5310Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) (h2 : LocallyPathConnectedSpace X) (h3 : PerfectlyNormalSpace X) (h4 : T1Space X) :
    (LocallyConnectedSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) ∧
    (PerfectlyNormalSpace X) ∧
    (T0Space X) ∧
    (WeaklyLocallyCompactSpace X) := by
  have h5 : LocallyConnectedSpace X := (@deriveProfileRule0 X t h2)
  have h6 : WeaklyLocallyCompactSpace X := (@deriveProfileRule2 X t h0)
  have h7 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@deriveProfileRule1 X t hx h6))
  have h8 : T0Space X := (@deriveProfileRule3 X t h4)
  exact ⟨h5, h7, h3, h8, h6⟩
end implies5013_5310Proof

/-- Catalogue relationship between TBE-OP-5013 and TBE-OP-5310. -/
public theorem implies5013_5310 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x196T0AndPerfectlyNormalAndLocallyConnectedAndNotMeHDB3D7A :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5013_5310Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5013_5310

namespace implies5013_5336Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) (h2 : LocallyPathConnectedSpace X) (h3 : PerfectlyNormalSpace X) (h4 : T1Space X) :
    (LocallyPathConnectedSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) ∧
    (PerfectlyNormalSpace X) ∧
    (T1Space X) ∧
    (WeaklyLocallyCompactSpace X) := by
  have h5 : WeaklyLocallyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h6 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@deriveProfileRule0 X t hx h5))
  exact ⟨h2, h6, h3, h4, h5⟩
end implies5013_5336Proof

/-- Catalogue relationship between TBE-OP-5013 and TBE-OP-5336. -/
public theorem implies5013_5336 :
    TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x222T1AndPerfectlyNormalAndLocallyPathConnectedAndNHC20CAC :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5013_5336Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5013_5336

namespace implies5124_5123Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_coreCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.DSpace X) (h1 : LocallyCompactSpace X) (h2 : TopologyByExample.ScottTopologySpace X) (h3 : ¬(TopologyByExample.SoberSpace X)) (h4 : T0Space X) :
    (TopologyByExample.CoreCompactSpace X) ∧
    (TopologyByExample.DSpace X) ∧
    (TopologyByExample.ScottTopologySpace X) ∧
    (T0Space X) ∧
    (¬(TopologyByExample.WellFilteredSpace X)) := by
  have h5 : TopologyByExample.CoreCompactSpace X := (@deriveProfileRule0 X t h1)
  have h6 : ¬(TopologyByExample.WellFilteredSpace X) := (fun hx ↦ h3 (@deriveProfileRule1 X t h4 hx h5))
  exact ⟨h5, h0, h2, h4, h6⟩
end implies5124_5123Proof

/-- Catalogue relationship between TBE-OP-5124 and TBE-OP-5123. -/
public theorem implies5124_5123 :
    TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact → TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5124_5123Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5124_5123

namespace implies5210_5207Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : ¬(CompactSpace X)) (h1 : CompletelyRegularSpace X) (h2 : FirstCountableTopology X) (h3 : TopologicalSpace.SeparableSpace X) (h4 : SeqCompactSpace X) :
    (CountablyCompactSpace X) ∧
    (FirstCountableTopology X) ∧
    (¬(LindelofSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h5 : CountablyCompactSpace X := (@deriveProfileRule0 X t h4)
  have h6 : ¬(LindelofSpace X) := (fun hx ↦ h0 (@deriveProfileRule1 X t hx h5))
  have h7 : RegularSpace X := (@deriveProfileRule2 X t h1)
  exact ⟨h5, h2, h6, h7, h3⟩
end implies5210_5207Proof

/-- Catalogue relationship between TBE-OP-5210 and TBE-OP-5207. -/
public theorem implies5210_5207 :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5210_5207Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5210_5207

namespace implies5336_5310Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : LocallyPathConnectedSpace X) (h1 : ¬(TopologicalSpace.MetrizableSpace X)) (h2 : PerfectlyNormalSpace X) (h3 : T1Space X) (h4 : WeaklyLocallyCompactSpace X) :
    (LocallyConnectedSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) ∧
    (PerfectlyNormalSpace X) ∧
    (T0Space X) ∧
    (WeaklyLocallyCompactSpace X) := by
  have h5 : LocallyConnectedSpace X := (@deriveProfileRule0 X t h0)
  have h6 : T0Space X := (@deriveProfileRule1 X t h3)
  exact ⟨h5, h1, h2, h6, h4⟩
end implies5336_5310Proof

/-- Catalogue relationship between TBE-OP-5336 and TBE-OP-5310. -/
public theorem implies5336_5310 :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x222T1AndPerfectlyNormalAndLocallyPathConnectedAndNHC20CAC → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x196T0AndPerfectlyNormalAndLocallyConnectedAndNotMeHDB3D7A :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5336_5310Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5336_5310

namespace implies5395_5011Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X) (h1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h2 : ¬(TopologyByExample.HasDispersionPoint X)) (h3 : ¬(TopologyByExample.PathPreconnectedSpace X)) (_h4 : TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (¬(TopologyByExample.HasDispersionPoint X)) ∧
    (TopologicalSpace.MetrizableSpace X) ∧
    (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  have h5 : TopologicalSpace.MetrizableSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h2, h5, h3⟩
end implies5395_5011Proof

/-- Catalogue relationship between TBE-OP-5395 and TBE-OP-5011. -/
public theorem implies5395_5011 :
    TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint → TopologyByExample.OpenProblems.FrontierMined.ConnectednessSeparationCoveringRowMUA4x002NotPathConnectedAndBiconnectedAH2C7F2A :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5395_5011Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5395_5011

namespace implies5422_5510Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X)) (h3 : TopologyByExample.HasCountableDispersionSet X) (h4 : TopologicalSpace.SeparableSpace X) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h5 : TopologyByExample.BihomogeneousSpace X := (@deriveProfileRule1 X t h0)
  have h6 : TopologyByExample.HomogeneousSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h1, h2, h3, h6, h4⟩
end implies5422_5510Proof

/-- Catalogue relationship between TBE-OP-5422 and TBE-OP-5510. -/
public theorem implies5422_5510 :
    TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x070HasCountableDispersionSetAndNotCountableDenseHomogH3A2065 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x159HasCountableDispersionSetAndHomogeneousAndNotCountH5C64D5 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5422_5510Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5422_5510

namespace implies5442_5372Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BihomogeneousSpace X) (h1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X)) (h3 : TopologyByExample.PathPreconnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologyByExample.PathPreconnectedSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h5 : TopologyByExample.HomogeneousSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h1, h2, h5, h3, h4⟩
end implies5442_5372Proof

/-- Catalogue relationship between TBE-OP-5442 and TBE-OP-5372. -/
public theorem implies5442_5372 :
    TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x091PathConnectedAndBihomogeneousAndNotCountableDenseHHEA3D55 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x017PathConnectedAndHomogeneousAndNotCountableDenseHomH415EAB :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5442_5372Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5442_5372

namespace implies5465_5493Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : ¬(TopologyByExample.BiconnectedSpace X)) (h1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h2 : TopologyByExample.FixedPointProperty X) (h3 : TopologyByExample.HasCountableDispersionSet X) (h4 : TopologyByExample.HomogeneousSpace X) (h5 : TopologicalSpace.SeparableSpace X) :
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) ∧
    (¬(TopologyByExample.BiconnectedSpace X)) ∧
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h6 : TopologyByExample.HomeomorphismFixedPointProperty X := (@deriveProfileRule1 X t h2)
  have h7 : ¬(Subsingleton X) := (fun hx ↦ h0 (@deriveProfileRule2 X t hx))
  have h8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h7 (@deriveProfileRule0 X t hx h6))
  exact ⟨h8, h0, h1, h3, h4, h5⟩
end implies5465_5493Proof

/-- Catalogue relationship between TBE-OP-5465 and TBE-OP-5493. -/
public theorem implies5465_5493 :
    TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x114NotBiconnectedAndHasCountableDispersionSetAndFixedH5F9328 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x142NotBiconnectedAndHasCountableDispersionSetAndHomogHEA0BAC :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5⟩
    exact ⟨X, t, implies5465_5493Proof.deriveProfile X a0 a1 a2 a3 a4 a5⟩
assert_standard_axioms implies5465_5493

namespace implies5468_5499Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.connected_locallyCompact_metrizable_sigmaCompact
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.PolishSpaces.contractible_pathPreconnected
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_of_homogeneous_locallyConnected_cds
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [T2Space X] [RegularSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_of_homogeneous_cds_not_punctiform h7
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton
private theorem deriveProfileRule14 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
private theorem deriveProfileRule15 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.discrete_linearlyOrderable
private theorem deriveProfileRule16 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem deriveProfileRule17 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_linearlyOrderable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BihomogeneousSpace X) (h1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h2 : ContractibleSpace X) (h3 : TopologyByExample.HasCountableDispersionSet X) (h4 : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) (h5 : TopologicalSpace.SeparableSpace X) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (ContractibleSpace X) ∧
    (TopologyByExample.DimAtMostOneSpace X) ∧
    (¬(TopologyByExample.EmbeddableInRealLine X)) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h6 : TopologyByExample.PathPreconnectedSpace X := (@deriveProfileRule3 X t h2)
  have h7 : PreconnectedSpace X := (@deriveProfileRule2 X t h6)
  have h8 : TopologicalSpace.MetrizableSpace X := (@deriveProfileRule7 X t h1)
  have h9 : T2Space X := (@deriveProfileRule6 X t h8)
  have h10 : RegularSpace X := (@deriveProfileRule8 X t h8)
  have h11 : SecondCountableTopology X := (@deriveProfileRule9 X t h8 h5)
  have h12 : BaireSpace X := (@deriveProfileRule10 X t h1)
  have h13 : TopologyByExample.HomogeneousSpace X := (@deriveProfileRule11 X t h0)
  have h14 : ¬(DiscreteTopology X) := (fun hx ↦ h4 (@deriveProfileRule15 X t hx))
  have h15 : ¬(Subsingleton X) := (fun hx ↦ h14 (@deriveProfileRule14 X t hx))
  have h16 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) := (fun hx ↦ h15 (@deriveProfileRule13 X t hx h6))
  have h17 : ¬(TopologyByExample.PunctiformSpace X) := (fun hx ↦ h16 (@deriveProfileRule12 X t hx))
  have h18 : LocallyConnectedSpace X := (@deriveProfileRule5 X t h9 h10 h11 h12 h13 h3 h17)
  have h19 : LocallyCompactSpace X := (@deriveProfileRule4 X t h1 h5 h18 h13 h3)
  have h20 : SigmaCompactSpace X := (@deriveProfileRule1 X t h7 h19 h8)
  have h21 : T1Space X := (@deriveProfileRule16 X t h9)
  have h22 : TopologyByExample.DimAtMostOneSpace X := (@deriveProfileRule0 X t h20 h10 h21 h3)
  have h23 : ¬(TopologyByExample.EmbeddableInRealLine X) := (fun hx ↦ h4 (@deriveProfileRule17 X t h7 hx))
  exact ⟨h1, h2, h22, h23, h13, h5⟩
end implies5468_5499Proof

/-- Catalogue relationship between TBE-OP-5468 and TBE-OP-5499. -/
public theorem implies5468_5499 :
    TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x117HasCountableDispersionSetAndContractibleAndBihomogH4212D7 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x148ContractibleAndHomogeneousAndNotEmbeddableInRealLiH2D28B0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5⟩
    exact ⟨X, t, implies5468_5499Proof.deriveProfile X a0 a1 a2 a3 a4 a5⟩
assert_standard_axioms implies5468_5499

namespace implies5509_5486Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(TopologyByExample.FiniteDimensionalSpace X)) (h3 : TopologyByExample.HasCountableDispersionSet X) (h4 : TopologicalSpace.SeparableSpace X) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (¬(TopologyByExample.DimAtMostOneSpace X)) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h5 : ¬(TopologyByExample.DimAtMostOneSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h5, h3, h4⟩
end implies5509_5486Proof

/-- Catalogue relationship between TBE-OP-5509 and TBE-OP-5486. -/
public theorem implies5509_5486 :
    TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x158HasCountableDispersionSetAndCountableDenseHomogeneH675AE5 → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x135HasCountableDispersionSetAndCountableDenseHomogeneHD91CF7 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4⟩
    exact ⟨X, t, implies5509_5486Proof.deriveProfile X a0 a1 a2 a3 a4⟩
assert_standard_axioms implies5509_5486

/-- Catalogue relationship between TBE-OP-5697 and TBE-OP-5382. -/
public theorem implies5697_5382 :
    TopologyByExample.OpenProblems.FrontierMined.PartialMatchPseudoArcHasBihomogeneous → TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 :=
  TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps.polish_witness
assert_standard_axioms implies5697_5382

/-- Catalogue relationship between TBE-OP-5697 and TBE-OP-5586. -/
public theorem implies5697_5586 :
    TopologyByExample.OpenProblems.FrontierMined.PartialMatchPseudoArcHasBihomogeneous → TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountablePowerPseudoArcHasBihomogeneous :=
  TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps.countablePower_bihomogeneous
assert_standard_axioms implies5697_5586

namespace implies5814_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5814_5003Proof

/-- Catalogue relationship between TBE-OP-5814 and TBE-OP-5003. -/
public theorem implies5814_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000000000010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5814_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5814_5003

namespace implies5815_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5815_5003Proof

/-- Catalogue relationship between TBE-OP-5815 and TBE-OP-5003. -/
public theorem implies5815_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000000000010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5815_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5815_5003

namespace implies5816_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5816_5003Proof

/-- Catalogue relationship between TBE-OP-5816 and TBE-OP-5003. -/
public theorem implies5816_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000000000010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5816_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5816_5003

namespace implies5817_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : ¬(SeqCompactSpace X)) (_h7 : TopologyByExample.HasNontrivialConvergentSequence X) (h8 : CompletelyNormalSpace X) (_h9 : ¬(ZeroDimensionalSpace X)) (_h10 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h11 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h8)
  exact ⟨h2, h0, h11, h4, h1⟩
end implies5817_5003Proof

/-- Catalogue relationship between TBE-OP-5817 and TBE-OP-5003. -/
public theorem implies5817_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000000100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩
    exact ⟨X, t, implies5817_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10⟩
assert_standard_axioms implies5817_5003

namespace implies5818_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : ¬(SeqCompactSpace X)) (_h7 : TopologyByExample.HasNontrivialConvergentSequence X) (h8 : CompletelyNormalSpace X) (_h9 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h8)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5818_5003Proof

/-- Catalogue relationship between TBE-OP-5818 and TBE-OP-5003. -/
public theorem implies5818_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000000100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5818_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5818_5003

namespace implies5819_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : ¬(SeqCompactSpace X)) (_h7 : TopologyByExample.HasNontrivialConvergentSequence X) (h8 : CompletelyNormalSpace X) (_h9 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h8)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5819_5003Proof

/-- Catalogue relationship between TBE-OP-5819 and TBE-OP-5003. -/
public theorem implies5819_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000000100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5819_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5819_5003

namespace implies5820_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5820_5003Proof

/-- Catalogue relationship between TBE-OP-5820 and TBE-OP-5003. -/
public theorem implies5820_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000001100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5820_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5820_5003

namespace implies5821_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5821_5003Proof

/-- Catalogue relationship between TBE-OP-5821 and TBE-OP-5003. -/
public theorem implies5821_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000001100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5821_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5821_5003

namespace implies5822_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : ¬(TopologyByExample.CountablyTightSpace X)) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5822_5003Proof

/-- Catalogue relationship between TBE-OP-5822 and TBE-OP-5003. -/
public theorem implies5822_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000001100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5822_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5822_5003

namespace implies5823_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : TopologyByExample.CountablyTightSpace X) (_h6 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5823_5003Proof

/-- Catalogue relationship between TBE-OP-5823 and TBE-OP-5003. -/
public theorem implies5823_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000100000010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5823_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5823_5003

namespace implies5824_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : TopologyByExample.CountablyTightSpace X) (_h6 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5824_5003Proof

/-- Catalogue relationship between TBE-OP-5824 and TBE-OP-5003. -/
public theorem implies5824_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000100000010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5824_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5824_5003

namespace implies5825_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : TopologyByExample.CountablyTightSpace X) (_h6 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5825_5003Proof

/-- Catalogue relationship between TBE-OP-5825 and TBE-OP-5003. -/
public theorem implies5825_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000100000010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5825_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5825_5003

namespace implies5826_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h5 : TopologyByExample.CountablyTightSpace X) (_h6 : SeqCompactSpace X) (_h7 : ¬(CompletelyNormalSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h5)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5826_5003Proof

/-- Catalogue relationship between TBE-OP-5826 and TBE-OP-5003. -/
public theorem implies5826_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000101100000000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5826_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5826_5003

namespace implies5827_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h5 : TopologyByExample.CountablyTightSpace X) (_h6 : SeqCompactSpace X) (_h7 : ¬(CompletelyNormalSpace X)) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h5)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5827_5003Proof

/-- Catalogue relationship between TBE-OP-5827 and TBE-OP-5003. -/
public theorem implies5827_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000101100000000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5827_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5827_5003

namespace implies5828_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h5 : TopologyByExample.CountablyTightSpace X) (_h6 : SeqCompactSpace X) (_h7 : ¬(CompletelyNormalSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h5)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5828_5003Proof

/-- Catalogue relationship between TBE-OP-5828 and TBE-OP-5003. -/
public theorem implies5828_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000101100000010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5828_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5828_5003

namespace implies5829_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : TopologyByExample.CountablyTightSpace X) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h10, h4, h1⟩
end implies5829_5003Proof

/-- Catalogue relationship between TBE-OP-5829 and TBE-OP-5003. -/
public theorem implies5829_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000101100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5829_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5829_5003

namespace implies5830_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : TopologyByExample.CountablyTightSpace X) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5830_5003Proof

/-- Catalogue relationship between TBE-OP-5830 and TBE-OP-5003. -/
public theorem implies5830_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000101100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5830_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5830_5003

namespace implies5831_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : ¬(TopologicalSpace.SeparableSpace X)) (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (_h5 : TopologyByExample.CountablyTightSpace X) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  exact ⟨h2, h0, h9, h4, h1⟩
end implies5831_5003Proof

/-- Catalogue relationship between TBE-OP-5831 and TBE-OP-5003. -/
public theorem implies5831_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001001000101100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5831_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5831_5003

namespace implies5832_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5832_5003Proof

/-- Catalogue relationship between TBE-OP-5832 and TBE-OP-5003. -/
public theorem implies5832_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000000010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5832_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5832_5003

namespace implies5832_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h6, h11, h13, h3⟩
end implies5832_5151Proof

/-- Catalogue relationship between TBE-OP-5832 and TBE-OP-5151. -/
public theorem implies5832_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000000010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5832_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5832_5151

namespace implies5833_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h8 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h8, h9, h1⟩
end implies5833_5003Proof

/-- Catalogue relationship between TBE-OP-5833 and TBE-OP-5003. -/
public theorem implies5833_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000000010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5833_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5833_5003

namespace implies5833_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  have h11 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : RegularSpace X := (@deriveProfileRule3 X t h1 h11)
  exact ⟨h6, h10, h12, h3⟩
end implies5833_5151Proof

/-- Catalogue relationship between TBE-OP-5833 and TBE-OP-5151. -/
public theorem implies5833_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000000010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5833_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5833_5151

namespace implies5834_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h8 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h8, h9, h1⟩
end implies5834_5003Proof

/-- Catalogue relationship between TBE-OP-5834 and TBE-OP-5003. -/
public theorem implies5834_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000000010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5834_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5834_5003

namespace implies5834_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  have h11 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : RegularSpace X := (@deriveProfileRule3 X t h1 h11)
  exact ⟨h6, h10, h12, h3⟩
end implies5834_5151Proof

/-- Catalogue relationship between TBE-OP-5834 and TBE-OP-5151. -/
public theorem implies5834_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000000010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5834_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5834_5151

namespace implies5835_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  have h11 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h10, h11, h1⟩
end implies5835_5003Proof

/-- Catalogue relationship between TBE-OP-5835 and TBE-OP-5003. -/
public theorem implies5835_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5835_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5835_5003

namespace implies5835_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h11 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h12 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h11 (@deriveProfileRule0 X t h10 hx))
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule3 X t h1 h13)
  exact ⟨h7, h12, h14, h3⟩
end implies5835_5151Proof

/-- Catalogue relationship between TBE-OP-5835 and TBE-OP-5151. -/
public theorem implies5835_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000100010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5835_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5835_5151

namespace implies5836_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5836_5003Proof

/-- Catalogue relationship between TBE-OP-5836 and TBE-OP-5003. -/
public theorem implies5836_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5836_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5836_5003

namespace implies5836_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h7, h11, h13, h3⟩
end implies5836_5151Proof

/-- Catalogue relationship between TBE-OP-5836 and TBE-OP-5151. -/
public theorem implies5836_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5836_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5836_5151

namespace implies5837_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h7)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5837_5003Proof

/-- Catalogue relationship between TBE-OP-5837 and TBE-OP-5003. -/
public theorem implies5837_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5837_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5837_5003

namespace implies5837_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h7, h11, h13, h3⟩
end implies5837_5151Proof

/-- Catalogue relationship between TBE-OP-5837 and TBE-OP-5151. -/
public theorem implies5837_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000000100010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5837_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5837_5151

namespace implies5838_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : SeqCompactSpace X) (_h6 : CompletelyNormalSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5838_4999Proof

/-- Catalogue relationship between TBE-OP-5838 and TBE-OP-4999. -/
public theorem implies5838_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5838_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5838_4999

namespace implies5838_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5838_5003Proof

/-- Catalogue relationship between TBE-OP-5838 and TBE-OP-5003. -/
public theorem implies5838_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5838_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5838_5003

namespace implies5838_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h6, h11, h13, h3⟩
end implies5838_5151Proof

/-- Catalogue relationship between TBE-OP-5838 and TBE-OP-5151. -/
public theorem implies5838_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5838_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5838_5151

namespace implies5839_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : SeqCompactSpace X) (_h6 : CompletelyNormalSpace X) (_h7 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5839_4999Proof

/-- Catalogue relationship between TBE-OP-5839 and TBE-OP-4999. -/
public theorem implies5839_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5839_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5839_4999

namespace implies5839_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h8 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h8, h9, h1⟩
end implies5839_5003Proof

/-- Catalogue relationship between TBE-OP-5839 and TBE-OP-5003. -/
public theorem implies5839_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5839_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5839_5003

namespace implies5839_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  have h11 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : RegularSpace X := (@deriveProfileRule3 X t h1 h11)
  exact ⟨h6, h10, h12, h3⟩
end implies5839_5151Proof

/-- Catalogue relationship between TBE-OP-5839 and TBE-OP-5151. -/
public theorem implies5839_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5839_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5839_5151

namespace implies5840_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : SeqCompactSpace X) (_h6 : CompletelyNormalSpace X) (_h7 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5840_4999Proof

/-- Catalogue relationship between TBE-OP-5840 and TBE-OP-4999. -/
public theorem implies5840_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5840_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5840_4999

namespace implies5840_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h8 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h8, h9, h1⟩
end implies5840_5003Proof

/-- Catalogue relationship between TBE-OP-5840 and TBE-OP-5003. -/
public theorem implies5840_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5840_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5840_5003

namespace implies5840_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  have h11 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : RegularSpace X := (@deriveProfileRule3 X t h1 h11)
  exact ⟨h6, h10, h12, h3⟩
end implies5840_5151Proof

/-- Catalogue relationship between TBE-OP-5840 and TBE-OP-5151. -/
public theorem implies5840_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000001100010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5840_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5840_5151

namespace implies5841_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h11 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h10, h11, h1⟩
end implies5841_5003Proof

/-- Catalogue relationship between TBE-OP-5841 and TBE-OP-5003. -/
public theorem implies5841_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000100000010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5841_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5841_5003

namespace implies5841_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h11 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h12 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h11 (@deriveProfileRule0 X t h10 hx))
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule3 X t h1 h13)
  exact ⟨h6, h12, h14, h3⟩
end implies5841_5151Proof

/-- Catalogue relationship between TBE-OP-5841 and TBE-OP-5151. -/
public theorem implies5841_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000100000010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5841_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5841_5151

namespace implies5842_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5842_5003Proof

/-- Catalogue relationship between TBE-OP-5842 and TBE-OP-5003. -/
public theorem implies5842_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000100000010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5842_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5842_5003

namespace implies5842_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h6, h11, h13, h3⟩
end implies5842_5151Proof

/-- Catalogue relationship between TBE-OP-5842 and TBE-OP-5151. -/
public theorem implies5842_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000100000010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5842_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5842_5151

namespace implies5843_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5843_5003Proof

/-- Catalogue relationship between TBE-OP-5843 and TBE-OP-5003. -/
public theorem implies5843_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000100000010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5843_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5843_5003

namespace implies5843_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h6, h11, h13, h3⟩
end implies5843_5151Proof

/-- Catalogue relationship between TBE-OP-5843 and TBE-OP-5151. -/
public theorem implies5843_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000100000010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5843_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5843_5151

namespace implies5844_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : SeqCompactSpace X) (_h6 : ¬(CompletelyNormalSpace X)) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5844_4999Proof

/-- Catalogue relationship between TBE-OP-5844 and TBE-OP-4999. -/
public theorem implies5844_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100000000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5844_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5844_4999

namespace implies5844_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (_h6 : ¬(CompletelyNormalSpace X)) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h4)
  have h11 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h10, h11, h1⟩
end implies5844_5003Proof

/-- Catalogue relationship between TBE-OP-5844 and TBE-OP-5003. -/
public theorem implies5844_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100000000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5844_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5844_5003

namespace implies5845_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : SeqCompactSpace X) (_h6 : ¬(CompletelyNormalSpace X)) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5845_4999Proof

/-- Catalogue relationship between TBE-OP-5845 and TBE-OP-4999. -/
public theorem implies5845_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100000000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5845_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5845_4999

namespace implies5845_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (_h6 : ¬(CompletelyNormalSpace X)) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h4)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5845_5003Proof

/-- Catalogue relationship between TBE-OP-5845 and TBE-OP-5003. -/
public theorem implies5845_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100000000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5845_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5845_5003

namespace implies5846_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : SeqCompactSpace X) (_h6 : ¬(CompletelyNormalSpace X)) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5846_4999Proof

/-- Catalogue relationship between TBE-OP-5846 and TBE-OP-4999. -/
public theorem implies5846_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100000010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5846_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5846_4999

namespace implies5846_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (_h6 : ¬(CompletelyNormalSpace X)) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h4)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5846_5003Proof

/-- Catalogue relationship between TBE-OP-5846 and TBE-OP-5003. -/
public theorem implies5846_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100000010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5846_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5846_5003

namespace implies5847_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  exact ⟨h0, h5, h10, h1⟩
end implies5847_4997Proof

/-- Catalogue relationship between TBE-OP-5847 and TBE-OP-4997. -/
public theorem implies5847_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5847_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5847_4997

namespace implies5847_4999Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h2, h0, h8, h3, h1⟩
end implies5847_4999Proof

/-- Catalogue relationship between TBE-OP-5847 and TBE-OP-4999. -/
public theorem implies5847_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5847_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5847_4999

namespace implies5847_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h8 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx h1) h3)
  have h9 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h9)
  exact ⟨h2, h0, h8, h10, h1⟩
end implies5847_5003Proof

/-- Catalogue relationship between TBE-OP-5847 and TBE-OP-5003. -/
public theorem implies5847_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5847_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5847_5003

namespace implies5848_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h9 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h8 (@deriveProfileRule0 X t h7 hx))
  exact ⟨h0, h5, h9, h1⟩
end implies5848_4997Proof

/-- Catalogue relationship between TBE-OP-5848 and TBE-OP-4997. -/
public theorem implies5848_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5848_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5848_4997

namespace implies5848_4999Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  have h7 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h2, h0, h7, h3, h1⟩
end implies5848_4999Proof

/-- Catalogue relationship between TBE-OP-5848 and TBE-OP-4999. -/
public theorem implies5848_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5848_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5848_4999

namespace implies5848_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h7 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx h1) h3)
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h8)
  exact ⟨h2, h0, h7, h9, h1⟩
end implies5848_5003Proof

/-- Catalogue relationship between TBE-OP-5848 and TBE-OP-5003. -/
public theorem implies5848_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5848_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5848_5003

namespace implies5849_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h9 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h8 (@deriveProfileRule0 X t h7 hx))
  exact ⟨h0, h5, h9, h1⟩
end implies5849_4997Proof

/-- Catalogue relationship between TBE-OP-5849 and TBE-OP-4997. -/
public theorem implies5849_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5849_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5849_4997

namespace implies5849_4999Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  have h7 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h2, h0, h7, h3, h1⟩
end implies5849_4999Proof

/-- Catalogue relationship between TBE-OP-5849 and TBE-OP-4999. -/
public theorem implies5849_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5849_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5849_4999

namespace implies5849_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h7 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx h1) h3)
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h8)
  exact ⟨h2, h0, h7, h9, h1⟩
end implies5849_5003Proof

/-- Catalogue relationship between TBE-OP-5849 and TBE-OP-5003. -/
public theorem implies5849_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100001010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5849_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5849_5003

namespace implies5850_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : SeqCompactSpace X) (_h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5850_4999Proof

/-- Catalogue relationship between TBE-OP-5850 and TBE-OP-4999. -/
public theorem implies5850_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5850_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5850_4999

namespace implies5850_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h10 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h11 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h10, h11, h1⟩
end implies5850_5003Proof

/-- Catalogue relationship between TBE-OP-5850 and TBE-OP-5003. -/
public theorem implies5850_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5850_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5850_5003

namespace implies5850_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h11 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h12 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h11 (@deriveProfileRule0 X t h10 hx))
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule3 X t h1 h13)
  exact ⟨h6, h12, h14, h3⟩
end implies5850_5151Proof

/-- Catalogue relationship between TBE-OP-5850 and TBE-OP-5151. -/
public theorem implies5850_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5850_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5850_5151

namespace implies5851_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : SeqCompactSpace X) (_h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5851_4999Proof

/-- Catalogue relationship between TBE-OP-5851 and TBE-OP-4999. -/
public theorem implies5851_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5851_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5851_4999

namespace implies5851_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5851_5003Proof

/-- Catalogue relationship between TBE-OP-5851 and TBE-OP-5003. -/
public theorem implies5851_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5851_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5851_5003

namespace implies5851_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h6, h11, h13, h3⟩
end implies5851_5151Proof

/-- Catalogue relationship between TBE-OP-5851 and TBE-OP-5151. -/
public theorem implies5851_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5851_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5851_5151

namespace implies5852_4999Proof

private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : SeqCompactSpace X) (_h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  exact ⟨h2, h0, h3, h5, h1⟩
end implies5852_4999Proof

/-- Catalogue relationship between TBE-OP-5852 and TBE-OP-4999. -/
public theorem implies5852_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5852_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5852_4999

namespace implies5852_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h9 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h6)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h3)
  exact ⟨h2, h0, h9, h10, h1⟩
end implies5852_5003Proof

/-- Catalogue relationship between TBE-OP-5852 and TBE-OP-5003. -/
public theorem implies5852_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5852_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5852_5003

namespace implies5852_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (_h5 : SeqCompactSpace X) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h9 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule3 X t h1 h12)
  exact ⟨h6, h11, h13, h3⟩
end implies5852_5151Proof

/-- Catalogue relationship between TBE-OP-5852 and TBE-OP-5151. -/
public theorem implies5852_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5852_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5852_5151

namespace implies5853_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  exact ⟨h0, h5, h10, h1⟩
end implies5853_4997Proof

/-- Catalogue relationship between TBE-OP-5853 and TBE-OP-4997. -/
public theorem implies5853_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5853_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5853_4997

namespace implies5853_4999Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h2, h0, h8, h3, h1⟩
end implies5853_4999Proof

/-- Catalogue relationship between TBE-OP-5853 and TBE-OP-4999. -/
public theorem implies5853_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5853_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5853_4999

namespace implies5853_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h8 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h4)
  have h9 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h9)
  exact ⟨h2, h0, h8, h10, h1⟩
end implies5853_5003Proof

/-- Catalogue relationship between TBE-OP-5853 and TBE-OP-5003. -/
public theorem implies5853_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5853_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5853_5003

namespace implies5853_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h10 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h9 (@deriveProfileRule0 X t h8 hx))
  have h11 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : RegularSpace X := (@deriveProfileRule3 X t h1 h11)
  have h13 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule5 X t h5)
  exact ⟨h4, h10, h12, h13⟩
end implies5853_5151Proof

/-- Catalogue relationship between TBE-OP-5853 and TBE-OP-5151. -/
public theorem implies5853_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5853_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5853_5151

namespace implies5854_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h9 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h8 (@deriveProfileRule0 X t h7 hx))
  exact ⟨h0, h5, h9, h1⟩
end implies5854_4997Proof

/-- Catalogue relationship between TBE-OP-5854 and TBE-OP-4997. -/
public theorem implies5854_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5854_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5854_4997

namespace implies5854_4999Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  have h7 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h2, h0, h7, h3, h1⟩
end implies5854_4999Proof

/-- Catalogue relationship between TBE-OP-5854 and TBE-OP-4999. -/
public theorem implies5854_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5854_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5854_4999

namespace implies5854_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h7 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h4)
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h8)
  exact ⟨h2, h0, h7, h9, h1⟩
end implies5854_5003Proof

/-- Catalogue relationship between TBE-OP-5854 and TBE-OP-5003. -/
public theorem implies5854_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5854_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5854_5003

namespace implies5854_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h9 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h8 (@deriveProfileRule0 X t h7 hx))
  have h10 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : RegularSpace X := (@deriveProfileRule3 X t h1 h10)
  have h12 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule5 X t h5)
  exact ⟨h4, h9, h11, h12⟩
end implies5854_5151Proof

/-- Catalogue relationship between TBE-OP-5854 and TBE-OP-5151. -/
public theorem implies5854_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5854_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5854_5151

namespace implies5855_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h9 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h8 (@deriveProfileRule0 X t h7 hx))
  exact ⟨h0, h5, h9, h1⟩
end implies5855_4997Proof

/-- Catalogue relationship between TBE-OP-5855 and TBE-OP-4997. -/
public theorem implies5855_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5855_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5855_4997

namespace implies5855_4999Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (h3 : SeqCompactSpace X) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (SeqCompactSpace X) ∧
    (T2Space X) := by
  have h7 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule0 X t h5)
  exact ⟨h2, h0, h7, h3, h1⟩
end implies5855_4999Proof

/-- Catalogue relationship between TBE-OP-5855 and TBE-OP-4999. -/
public theorem implies5855_4999 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5855_4999Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5855_4999

namespace implies5855_5003Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧
    (CompactSpace X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (T2Space X) := by
  have h7 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h4)
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h9 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule1 X t h8)
  exact ⟨h2, h0, h7, h9, h1⟩
end implies5855_5003Proof

/-- Catalogue relationship between TBE-OP-5855 and TBE-OP-5003. -/
public theorem implies5855_5003 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5855_5003Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5855_5003

namespace implies5855_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : ¬(Cardinal.mk X ≤ Cardinal.continuum)) (_h3 : SeqCompactSpace X) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h2 (@deriveProfileRule2 X t h0 h1 hx))
  have h9 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h8 (@deriveProfileRule0 X t h7 hx))
  have h10 : WeaklyLocallyCompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : RegularSpace X := (@deriveProfileRule3 X t h1 h10)
  have h12 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule5 X t h5)
  exact ⟨h4, h9, h11, h12⟩
end implies5855_5151Proof

/-- Catalogue relationship between TBE-OP-5855 and TBE-OP-5151. -/
public theorem implies5855_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0001011000101100011010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5855_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5855_5151

namespace implies5913_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h3 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule6 X t h1 h13)
  have h15 : ¬(SequentialSpace X) := (fun hx ↦ h4 (@deriveProfileRule10 X t hx))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule9 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule8 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule5 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h6, h19, h14, h3⟩
end implies5913_5151Proof

/-- Catalogue relationship between TBE-OP-5913 and TBE-OP-5151. -/
public theorem implies5913_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000000000010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5913_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5913_5151

namespace implies5914_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h9 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h10 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h8 h9)
  have h11 : LindelofSpace X := (@deriveProfileRule1 X t h3 h10)
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule6 X t h1 h12)
  have h14 : ¬(SequentialSpace X) := (fun hx ↦ h4 (@deriveProfileRule10 X t hx))
  have h15 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h14 (@deriveProfileRule9 X t hx))
  have h16 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h15 (@deriveProfileRule8 X t h0 h1 hx))
  have h17 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h16 (@deriveProfileRule5 X t hx h13))
  have h18 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h17 (@deriveProfileRule0 X t h11 hx))
  exact ⟨h6, h18, h13, h3⟩
end implies5914_5151Proof

/-- Catalogue relationship between TBE-OP-5914 and TBE-OP-5151. -/
public theorem implies5914_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000000000010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5914_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5914_5151

namespace implies5915_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (h4 : ¬(TopologyByExample.CountablyTightSpace X)) (_h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h9 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h10 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h8 h9)
  have h11 : LindelofSpace X := (@deriveProfileRule1 X t h3 h10)
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule6 X t h1 h12)
  have h14 : ¬(SequentialSpace X) := (fun hx ↦ h4 (@deriveProfileRule10 X t hx))
  have h15 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h14 (@deriveProfileRule9 X t hx))
  have h16 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h15 (@deriveProfileRule8 X t h0 h1 hx))
  have h17 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h16 (@deriveProfileRule5 X t hx h13))
  have h18 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h17 (@deriveProfileRule0 X t h11 hx))
  exact ⟨h6, h18, h13, h3⟩
end implies5915_5151Proof

/-- Catalogue relationship between TBE-OP-5915 and TBE-OP-5151. -/
public theorem implies5915_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000000000010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5915_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5915_5151

namespace implies5916_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h3 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule6 X t h1 h14)
  have h16 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h5 (@deriveProfileRule10 X t hx h0 h1))
  have h17 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t hx))
  have h18 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h17 (@deriveProfileRule8 X t h0 h1 hx))
  have h19 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h18 (@deriveProfileRule5 X t hx h15))
  have h20 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h19 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h7, h20, h15, h3⟩
end implies5916_5151Proof

/-- Catalogue relationship between TBE-OP-5916 and TBE-OP-5151. -/
public theorem implies5916_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000000100010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5916_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5916_5151

namespace implies5917_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h3 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule6 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h5 (@deriveProfileRule10 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule9 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule8 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule5 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h7, h19, h14, h3⟩
end implies5917_5151Proof

/-- Catalogue relationship between TBE-OP-5917 and TBE-OP-5151. -/
public theorem implies5917_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000000100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5917_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5917_5151

namespace implies5918_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h3 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule6 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h5 (@deriveProfileRule10 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule9 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule8 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule5 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h7, h19, h14, h3⟩
end implies5918_5151Proof

/-- Catalogue relationship between TBE-OP-5918 and TBE-OP-5151. -/
public theorem implies5918_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000000100010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5918_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5918_5151

namespace implies5919_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : ¬(TopologyByExample.RadialSpace X)) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h3 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule6 X t h1 h14)
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h5 (@deriveProfileRule9 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule8 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule5 X t hx h15))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h7, h19, h15, h3⟩
end implies5919_5151Proof

/-- Catalogue relationship between TBE-OP-5919 and TBE-OP-5151. -/
public theorem implies5919_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000001100010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5919_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5919_5151

namespace implies5920_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : ¬(TopologyByExample.RadialSpace X)) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h3 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule6 X t h1 h13)
  have h15 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h5 (@deriveProfileRule9 X t hx))
  have h16 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h15 (@deriveProfileRule8 X t h0 h1 hx))
  have h17 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h16 (@deriveProfileRule5 X t hx h14))
  have h18 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h17 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h7, h18, h14, h3⟩
end implies5920_5151Proof

/-- Catalogue relationship between TBE-OP-5920 and TBE-OP-5151. -/
public theorem implies5920_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000001100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5920_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5920_5151

namespace implies5921_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : ¬(TopologyByExample.CountablyTightSpace X)) (h5 : ¬(TopologyByExample.RadialSpace X)) (_h6 : SeqCompactSpace X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(TopologyByExample.ScatteredSpace X)) (_h9 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h3 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule6 X t h1 h14)
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h5 (@deriveProfileRule9 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule8 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule5 X t hx h15))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h7, h19, h15, h3⟩
end implies5921_5151Proof

/-- Catalogue relationship between TBE-OP-5921 and TBE-OP-5151. -/
public theorem implies5921_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000001100010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5921_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5921_5151

namespace implies5922_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : TopologicalSpace.SeparableSpace X) (_h3 : ¬(TopologyByExample.CountablyTightSpace X)) (h4 : ¬(TopologyByExample.RadialSpace X)) (h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.ScatteredSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h7 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h8 : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := (fun hx ↦ h4 (@deriveProfileRule4 X t hx))
  have h9 : ¬(Countable X) := (fun hx ↦ h8 (@deriveProfileRule3 X t h0 h1 hx))
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h9 (@deriveProfileRule2 X t h0 h1 h6 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h7 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule6 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule5 X t h1 h12)
  exact ⟨h5, h11, h13, h2⟩
end implies5922_5151Proof

/-- Catalogue relationship between TBE-OP-5922 and TBE-OP-5151. -/
public theorem implies5922_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000001100010110000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5922_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5922_5151

namespace implies5923_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : TopologicalSpace.SeparableSpace X) (h3 : ¬(TopologyByExample.CountablyTightSpace X)) (_h4 : TopologyByExample.RadialSpace X) (h5 : CompletelyNormalSpace X) (_h6 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h7 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h8 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h9 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h7 h8)
  have h10 : LindelofSpace X := (@deriveProfileRule1 X t h2 h9)
  have h11 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h12 : RegularSpace X := (@deriveProfileRule6 X t h1 h11)
  have h13 : ¬(SequentialSpace X) := (fun hx ↦ h3 (@deriveProfileRule10 X t hx))
  have h14 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h13 (@deriveProfileRule9 X t hx))
  have h15 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h14 (@deriveProfileRule8 X t h0 h1 hx))
  have h16 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h15 (@deriveProfileRule5 X t hx h12))
  have h17 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h16 (@deriveProfileRule0 X t h10 hx))
  exact ⟨h5, h17, h12, h2⟩
end implies5923_5151Proof

/-- Catalogue relationship between TBE-OP-5923 and TBE-OP-5151. -/
public theorem implies5923_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000011100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5923_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5923_5151

namespace implies5927_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (_h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h4 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h5, h8, h1⟩
end implies5927_4997Proof

/-- Catalogue relationship between TBE-OP-5927 and TBE-OP-4997. -/
public theorem implies5927_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000001000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5927_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5927_4997

namespace implies5928_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (_h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : PreconnectedSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h7 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h4 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h5, h7, h1⟩
end implies5928_4997Proof

/-- Catalogue relationship between TBE-OP-5928 and TBE-OP-4997. -/
public theorem implies5928_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000001000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5928_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5928_4997

namespace implies5929_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (_h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(CompletelyNormalSpace X)) (h5 : TopologyByExample.HereditarilySeparableSpace X) (_h6 : ZeroDimensionalSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h7 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h4 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h5, h7, h1⟩
end implies5929_4997Proof

/-- Catalogue relationship between TBE-OP-5929 and TBE-OP-4997. -/
public theorem implies5929_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000001010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6⟩
    exact ⟨X, t, implies5929_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6⟩
assert_standard_axioms implies5929_4997

namespace implies5930_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (_h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (h8 : ¬(ZeroDimensionalSpace X)) (_h9 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h3 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule6 X t h1 h14)
  have h16 : T1Space X := (@deriveProfileRule11 X t h1)
  have h17 : TopologyByExample.SequentiallyDiscreteSpace X := (@deriveProfileRule10 X t h16 h5)
  have h18 : ¬(DiscreteTopology X) := (fun hx ↦ h8 (@deriveProfileRule12 X t hx))
  have h19 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h18 (@deriveProfileRule9 X t h17 hx))
  have h20 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h19 (@deriveProfileRule8 X t h0 h1 hx))
  have h21 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h20 (@deriveProfileRule5 X t hx h15))
  have h22 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h21 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h6, h22, h15, h3⟩
end implies5930_5151Proof

/-- Catalogue relationship between TBE-OP-5930 and TBE-OP-5151. -/
public theorem implies5930_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5930_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5930_5151

namespace implies5931_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
    TopologyByExample.countable_of_ccc_of_discreteTopology h1
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule14 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h3 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule6 X t h1 h13)
  have h15 : T1Space X := (@deriveProfileRule11 X t h1)
  have h16 : TopologyByExample.SequentiallyDiscreteSpace X := (@deriveProfileRule10 X t h15 h5)
  have h17 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule13 X t h3)
  have h18 : ¬(Countable X) := (fun hx ↦ h7 (@deriveProfileRule14 X t hx))
  have h19 : ¬(DiscreteTopology X) := (fun hx ↦ h18 (@deriveProfileRule12 X t h17 hx))
  have h20 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h19 (@deriveProfileRule9 X t h16 hx))
  have h21 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h20 (@deriveProfileRule8 X t h0 h1 hx))
  have h22 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h21 (@deriveProfileRule5 X t hx h14))
  have h23 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h22 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h6, h23, h14, h3⟩
end implies5931_5151Proof

/-- Catalogue relationship between TBE-OP-5931 and TBE-OP-5151. -/
public theorem implies5931_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5931_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5931_5151

namespace implies5932_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
    TopologyByExample.countable_of_ccc_of_discreteTopology h1
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem deriveProfileRule14 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h6 : CompletelyNormalSpace X) (h7 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h8 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h3 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule6 X t h1 h13)
  have h15 : T1Space X := (@deriveProfileRule11 X t h1)
  have h16 : TopologyByExample.SequentiallyDiscreteSpace X := (@deriveProfileRule10 X t h15 h5)
  have h17 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule13 X t h3)
  have h18 : ¬(Countable X) := (fun hx ↦ h7 (@deriveProfileRule14 X t hx))
  have h19 : ¬(DiscreteTopology X) := (fun hx ↦ h18 (@deriveProfileRule12 X t h17 hx))
  have h20 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h19 (@deriveProfileRule9 X t h16 hx))
  have h21 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h20 (@deriveProfileRule8 X t h0 h1 hx))
  have h22 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h21 (@deriveProfileRule5 X t hx h14))
  have h23 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h22 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h6, h23, h14, h3⟩
end implies5932_5151Proof

/-- Catalogue relationship between TBE-OP-5932 and TBE-OP-5151. -/
public theorem implies5932_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5932_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5932_5151

namespace implies5933_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (_h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : T1Space X := (@deriveProfileRule12 X t h1)
  have h16 : TopologyByExample.SequentiallyDiscreteSpace X := (@deriveProfileRule11 X t h15 h3)
  have h17 : ¬(DiscreteTopology X) := (fun hx ↦ h6 (@deriveProfileRule13 X t hx))
  have h18 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h17 (@deriveProfileRule10 X t h16 hx))
  have h19 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h18 (@deriveProfileRule9 X t h0 h1 hx))
  have h20 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h19 (@deriveProfileRule6 X t hx h14))
  have h21 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h20 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h0, h5, h21, h1⟩
end implies5933_4997Proof

/-- Catalogue relationship between TBE-OP-5933 and TBE-OP-4997. -/
public theorem implies5933_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000011000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5933_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5933_4997

namespace implies5933_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
private theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : CompletelyNormalSpace X) (h5 : TopologyByExample.HereditarilySeparableSpace X) (h6 : ¬(ZeroDimensionalSpace X)) (_h7 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h5)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : T1Space X := (@deriveProfileRule12 X t h1)
  have h16 : TopologyByExample.SequentiallyDiscreteSpace X := (@deriveProfileRule11 X t h15 h3)
  have h17 : ¬(DiscreteTopology X) := (fun hx ↦ h6 (@deriveProfileRule13 X t hx))
  have h18 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h17 (@deriveProfileRule10 X t h16 hx))
  have h19 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h18 (@deriveProfileRule9 X t h0 h1 hx))
  have h20 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h19 (@deriveProfileRule6 X t hx h14))
  have h21 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h20 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h4, h21, h14, h8⟩
end implies5933_5151Proof

/-- Catalogue relationship between TBE-OP-5933 and TBE-OP-5151. -/
public theorem implies5933_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000011000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5933_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5933_5151

namespace implies5934_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (_h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : PreconnectedSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h0, h6, h19, h1⟩
end implies5934_4997Proof

/-- Catalogue relationship between TBE-OP-5934 and TBE-OP-4997. -/
public theorem implies5934_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000011000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5934_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5934_4997

namespace implies5934_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h5, h19, h14, h8⟩
end implies5934_5151Proof

/-- Catalogue relationship between TBE-OP-5934 and TBE-OP-5151. -/
public theorem implies5934_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000011000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5934_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5934_5151

namespace implies5935_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (_h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h0, h6, h19, h1⟩
end implies5935_4997Proof

/-- Catalogue relationship between TBE-OP-5935 and TBE-OP-4997. -/
public theorem implies5935_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000011010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5935_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5935_4997

namespace implies5935_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h5, h19, h14, h8⟩
end implies5935_5151Proof

/-- Catalogue relationship between TBE-OP-5935 and TBE-OP-5151. -/
public theorem implies5935_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100000011010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5935_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5935_5151

namespace implies5936_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h9 : ¬(ZeroDimensionalSpace X)) (_h10 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h11 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h12 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h13 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h11 h12)
  have h14 : LindelofSpace X := (@deriveProfileRule1 X t h3 h13)
  have h15 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h16 : RegularSpace X := (@deriveProfileRule6 X t h1 h15)
  have h17 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h5 (@deriveProfileRule10 X t hx h0 h1))
  have h18 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h17 (@deriveProfileRule9 X t hx))
  have h19 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h18 (@deriveProfileRule8 X t h0 h1 hx))
  have h20 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h19 (@deriveProfileRule5 X t hx h16))
  have h21 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h20 (@deriveProfileRule0 X t h14 hx))
  exact ⟨h7, h21, h16, h3⟩
end implies5936_5151Proof

/-- Catalogue relationship between TBE-OP-5936 and TBE-OP-5151. -/
public theorem implies5936_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100010000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩
    exact ⟨X, t, implies5936_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10⟩
assert_standard_axioms implies5936_5151

namespace implies5937_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h9 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h3 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule6 X t h1 h14)
  have h16 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h5 (@deriveProfileRule10 X t hx h0 h1))
  have h17 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t hx))
  have h18 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h17 (@deriveProfileRule8 X t h0 h1 hx))
  have h19 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h18 (@deriveProfileRule5 X t hx h15))
  have h20 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h19 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h7, h20, h15, h3⟩
end implies5937_5151Proof

/-- Catalogue relationship between TBE-OP-5937 and TBE-OP-5151. -/
public theorem implies5937_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100010000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5937_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5937_5151

namespace implies5938_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : TopologicalSpace.SeparableSpace X) (_h4 : TopologyByExample.CountablyTightSpace X) (h5 : ¬(SeqCompactSpace X)) (_h6 : TopologyByExample.HasNontrivialConvergentSequence X) (h7 : CompletelyNormalSpace X) (_h8 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (_h9 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h10 : NormalSpace X := (@deriveProfileRule3 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule4 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule2 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h3 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule7 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule6 X t h1 h14)
  have h16 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h5 (@deriveProfileRule10 X t hx h0 h1))
  have h17 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t hx))
  have h18 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h17 (@deriveProfileRule8 X t h0 h1 hx))
  have h19 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h18 (@deriveProfileRule5 X t hx h15))
  have h20 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h19 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h7, h20, h15, h3⟩
end implies5938_5151Proof

/-- Catalogue relationship between TBE-OP-5938 and TBE-OP-5151. -/
public theorem implies5938_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100010010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩
    exact ⟨X, t, implies5938_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8 a9⟩
assert_standard_axioms implies5938_5151

namespace implies5939_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : TopologyByExample.HasNontrivialConvergentSequence X) (_h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h9 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h10 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h9 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule7 X t h1 h14)
  have h16 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h17 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h16 (@deriveProfileRule10 X t hx))
  have h18 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h17 (@deriveProfileRule9 X t h0 h1 hx))
  have h19 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h18 (@deriveProfileRule6 X t hx h15))
  have h20 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h19 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h0, h6, h20, h1⟩
end implies5939_4997Proof

/-- Catalogue relationship between TBE-OP-5939 and TBE-OP-4997. -/
public theorem implies5939_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100011000000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5939_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5939_4997

namespace implies5939_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : TopologyByExample.HasNontrivialConvergentSequence X) (h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : ¬(ZeroDimensionalSpace X)) (_h8 : ¬(PreconnectedSpace X)) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h9 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h10 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h11 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h12 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h10 h11)
  have h13 : LindelofSpace X := (@deriveProfileRule1 X t h9 h12)
  have h14 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h15 : RegularSpace X := (@deriveProfileRule7 X t h1 h14)
  have h16 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h17 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h16 (@deriveProfileRule10 X t hx))
  have h18 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h17 (@deriveProfileRule9 X t h0 h1 hx))
  have h19 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h18 (@deriveProfileRule6 X t hx h15))
  have h20 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h19 (@deriveProfileRule0 X t h13 hx))
  exact ⟨h5, h20, h15, h9⟩
end implies5939_5151Proof

/-- Catalogue relationship between TBE-OP-5939 and TBE-OP-5151. -/
public theorem implies5939_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100011000000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7, a8⟩
    exact ⟨X, t, implies5939_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7 a8⟩
assert_standard_axioms implies5939_5151

namespace implies5940_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : TopologyByExample.HasNontrivialConvergentSequence X) (_h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : PreconnectedSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h0, h6, h19, h1⟩
end implies5940_4997Proof

/-- Catalogue relationship between TBE-OP-5940 and TBE-OP-4997. -/
public theorem implies5940_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100011000000001 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5940_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5940_4997

namespace implies5940_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : TopologyByExample.HasNontrivialConvergentSequence X) (h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : PreconnectedSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h5, h19, h14, h8⟩
end implies5940_5151Proof

/-- Catalogue relationship between TBE-OP-5940 and TBE-OP-5151. -/
public theorem implies5940_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100011000000001 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5940_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5940_5151

namespace implies5941_4997Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : TopologyByExample.HasNontrivialConvergentSequence X) (_h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (T2Space X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h0, h6, h19, h1⟩
end implies5941_4997Proof

/-- Catalogue relationship between TBE-OP-5941 and TBE-OP-4997. -/
public theorem implies5941_4997 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100011010000000 → TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5941_4997Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5941_4997

namespace implies5941_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (_h2 : Cardinal.mk X ≤ Cardinal.continuum) (h3 : ¬(SeqCompactSpace X)) (_h4 : TopologyByExample.HasNontrivialConvergentSequence X) (h5 : CompletelyNormalSpace X) (h6 : TopologyByExample.HereditarilySeparableSpace X) (_h7 : ZeroDimensionalSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : TopologicalSpace.SeparableSpace X := (@deriveProfileRule2 X t h6)
  have h9 : NormalSpace X := (@deriveProfileRule4 X t h0 h1)
  have h10 : ParacompactSpace X := (@deriveProfileRule5 X t h0)
  have h11 : TopologyByExample.FullyT4Space X := (@deriveProfileRule3 X t h9 h10)
  have h12 : LindelofSpace X := (@deriveProfileRule1 X t h8 h11)
  have h13 : WeaklyLocallyCompactSpace X := (@deriveProfileRule8 X t h0)
  have h14 : RegularSpace X := (@deriveProfileRule7 X t h1 h13)
  have h15 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h3 (@deriveProfileRule11 X t hx h0 h1))
  have h16 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h16 (@deriveProfileRule9 X t h0 h1 hx))
  have h18 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h17 (@deriveProfileRule6 X t hx h14))
  have h19 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h18 (@deriveProfileRule0 X t h12 hx))
  exact ⟨h5, h19, h14, h8⟩
end implies5941_5151Proof

/-- Catalogue relationship between TBE-OP-5941 and TBE-OP-5151. -/
public theorem implies5941_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000100100011010000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5941_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5941_5151

namespace implies5942_5151Proof
private theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable
private theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
private theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : T2Space X) (h2 : TopologicalSpace.SeparableSpace X) (_h3 : TopologyByExample.CountablyTightSpace X) (_h4 : ¬(TopologyByExample.RadialSpace X)) (h5 : CompletelyNormalSpace X) (h6 : ¬(TopologyByExample.HereditarilySeparableSpace X)) (h7 : TopologyByExample.ScatteredSpace X) :
    (CompletelyNormalSpace X) ∧
    (¬(PerfectlyNormalSpace X)) ∧
    (RegularSpace X) ∧
    (TopologicalSpace.SeparableSpace X) := by
  have h8 : CountablyCompactSpace X := (@deriveProfileRule1 X t h0)
  have h9 : ¬(Countable X) := (fun hx ↦ h6 (@deriveProfileRule3 X t hx))
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h9 (@deriveProfileRule2 X t h0 h1 h7 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@deriveProfileRule0 X t h8 hx))
  have h12 : WeaklyLocallyCompactSpace X := (@deriveProfileRule5 X t h0)
  have h13 : RegularSpace X := (@deriveProfileRule4 X t h1 h12)
  exact ⟨h5, h11, h13, h2⟩
end implies5942_5151Proof

/-- Catalogue relationship between TBE-OP-5942 and TBE-OP-5151. -/
public theorem implies5942_5151 :
    TopologyByExample.OpenProblems.CompactProfiles.CompactProfile0011011000101100010110000000 → TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 :=
  by
    rintro ⟨X, t, a0, a1, a2, a3, a4, a5, a6, a7⟩
    exact ⟨X, t, implies5942_5151Proof.deriveProfile X a0 a1 a2 a3 a4 a5 a6 a7⟩
assert_standard_axioms implies5942_5151

end TopologyByExample.OpenProblems.Links
