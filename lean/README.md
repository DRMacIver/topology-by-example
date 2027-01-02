# TopologyByExample (Lean)

Lean 4 formalisation of the project's space studies and theorems, built on Mathlib.

This project is primarily AI-authored. The initial work was written by Claude (Anthropic),
with subsequent contributions by Codex (OpenAI) and Gemini (Google). All work under the direction
of David R. MacIver, who reviews the work and is responsible for it. External community
contributions are credited to their respective authors.

For homotopy groups, coverings, homology, CW-complexes and their
applications see the [algebraic topology guide](../notes/algebraic-topology/README.md).
It links the proofs to the examples and questions, with a
[reproducible inventory](../notes/algebraic-topology/verification.md)
that distinguishes references in theorem statements from uses in proofs.

## Setup

Needs [`elan`](https://github.com/leanprover/elan). The `lean-toolchain` file selects the
toolchain, so no global default is needed. From this directory:

```sh
lake exe cache get   # download prebuilt Mathlib oleans (~7.5 GB in .lake/)
lake build
```

**Never build Mathlib from source.** If `lake build` starts compiling `Mathlib.*` files, stop
it and run `lake exe cache get` (again). The first `lake update` or `cache get` downloads about
9,000 files and takes a couple of minutes on a good connection.

## Pinned Mathlib

`lakefile.toml` pins Mathlib to commit `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`
(master, 2026-11-29). The toolchain is `leanprover/lean4:v4.37.0-rc1`, the one in Mathlib's
`lean-toolchain` at that commit.

To bump:

1. Change `rev` in `lakefile.toml` to the new Mathlib commit or release tag.
2. Copy Mathlib's `lean-toolchain` at that revision into ours. They must match exactly.
3. Run `lake update mathlib`. This rewrites `lake-manifest.json` and fetches the cache.
4. Update `data/crosswalks/steen-seebach--mathlib/snapshot.yaml` to match, run
   `lake build --wfail` and then, from the repository root,
   `uv run python -m topology_by_example.catalogue crosswalk`.

Commit `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` and the crosswalk together.

## Standard

The code should be fit for inclusion in Mathlib, even if it is never upstreamed:

- Mathlib's definition is canonical wherever one exists. New definitions follow Mathlib's style
  and its naming, documentation and file-header conventions.
- Every file has the copyright header, a `module` line with `public import`s, and a module
  docstring (see `TopologyByExample/Sanity.lean`). The library root `TopologyByExample.lean`
  is an import list only and, like `Mathlib.lean`, has no header.
- Authorship follows Mathlib's practice: the header's `Authors:` line names the responsible
  human (David R. MacIver) only, and the module docstring states which AI system wrote the file
  under his direction. Existing disclosures are retained; files substantially rewritten by
  another system name both systems. See "AI authorship"
  in `../AGENTS.md`.
- `lakefile.toml` sets Mathlib's recommended options (`autoImplicit false` etc.) and turns on
  Mathlib's standard linter set (`weak.linter.mathlibStandardSet`). Treat its warnings as errors.
  These syntax linters (line length, file headers, style) run under `lake build`, on every
  module of the library, but not under `lake env lean File.lean`, which ignores the lakefile's
  options. The environment linters (`docBlame` for missing docstrings, `simpNF`, ...) are not run
  by `lake build`; run them on the modules you changed with `lake lint -- --no-build <Module> ...`.
  The lint driver refuses to lint the whole library, which crashes the machine; CI does that.
  Check with `lake build --wfail` (an incremental build replays stored warnings, so it fails on
  old warnings too). Rebuild from scratch (`rm -rf .lake/build`, which leaves
  Mathlib's cache in `.lake/packages/` alone) after changing the toolchain, manifest or lakefile;
  see `docs/agents/lean.md`.

## Library architecture and major results

### Implications for the additional properties

* `Theorems/DeletedSquareExtensions`, `ArtinianTopologyCount` and
  `CantorCopiesSequences` treat open extensions, cardinal bounds on an
  Artinian topology and subspace obstructions from Cantor space and βℕ.
* `Theorems/SmallDiagonalCountability` and `DiagonalCoding` give
  countability tests and a small diagonal in every Q-space.
  `Spaces/SmallDiagonalExamples` and `SmallDiagonalOrdinals` cover cubes,
  the fibre line, ordinals and long rays.
* `Theorems/DiscreteCoversCompactSets`, `CountablyCompactQSpaces` and
  `DeltaSetPaths` bound the size of compact subspaces and path images.
  `WeaklySigmaDiscreteKernels` constructs closed discrete kernels.
  `Spaces/PsiDiscreteCovers` includes local countability criteria.
* `Theorems/QuasiDefs` defines quasi-metrizability, Smyth completeness,
  convergent strong Choquet play and quasi-Polishness. `QuasiBase`,
  `QuasiGame` and `QuasiForward` prove the game characterisation in
  `QuasiPolish`. `QuasiLocal` covers locally compact sober spaces and
  `QuasiClassical` identifies regular quasi-Polish spaces with Polish spaces.
  `QuasiTransfers`, `QuasiGDelta`, `QuasiPi` and `QuasiExtensions`
  treat constructions by distances. `QuasiStrategy`, `QuasiStrategyPi`,
  `QuasiStrategyExtensions`, `QuasiImages` and `QuasiQuotients` treat
  constructions by games. `QuasiNeighbourhoods` localises the quotient
  argument. `QuasiDoubleOrigin` and `QuasiSorgenfrey` give examples
  separating the properties.
  `QuasiAnalytic` and `QuasiProductive` relate quasi-Polish spaces to Baire
  space. `QuasiOuter` and `QuasiGenerated` give countable type and compact
  coherence. `QuasiScott` treats convergent strategies on C-spaces, with
  `QuasiScottExamples`, `QuasiScottSupports` and `QuasiScottTests` covering
  powers of Sierpiński space and compact Hausdorff probes. `QuasiLong`
  and `QuasiMoore` give obstructions to quasi-metrizability, and
  `QuasiMeasurable` treats the measurable cardinal bound.
* `Theorems/DomainQuasiMetricGame` builds a Smyth-complete quasi-metric
  from convergent play and a compatible quasi-metric. `DomainQuasiMetric`,
  `DomainQuasiLocal`, `DomainQuasiOrder`, `DomainQuasiScattered` and
  `DomainQuasiCount` treat compactness, order and countability.
  `DomainQuasiSober`, `DomainQuasiCountSober` and `DomainQuasiCountCore`
  relate convergent strategies to sobriety and core-compactness.
  `DomainQuasiCompactOpen` treats countable tests on compact neighbourhoods.
  `DomainQuasiExtension`, `DomainQuasiSmyth` and `DomainQuasiSmythMetric`
  give transfer theorems. `DomainQuasiCountOmega`, `DomainQuasiChains`,
  `DomainQuasiNoeth` and `DomainQuasiTree` give ordinal and tree examples.
* `Theorems/DomainQuasiMAOrder`, `DomainQuasiMAPredecessors` and
  `DomainQuasiMartin` prove the result for first-countable locally compact
  Scott dcpos under Martin’s axiom at ℵ₁. `DomainQuasiTwins`,
  `DomainQuasiTwinsOrder`, `DomainQuasiTwinsCompact`, `DomainQuasiTwinsScott`
  and `DomainQuasiTwinsGame` develop the tagged product construction.
  `DomainQuasiLuzin` supplies the counterexample from a Luzin set.
* `Theorems/CompletelyBaireCriteria` treats closed subspaces using
  well-filteredness and the nodec property. `Spaces/RealDirectSumVolterra`
  separates two dense Gδ sets by the sign of the last nonzero coordinate.
* `Theorems/RegularGDeltaSequences`, `ClosedPseudocharacterCompact` and
  `ClosedPseudocharacterSequences` use pointwise tests to improve compactness
  and convergence. `FeebleRegularDiagonal`, `RegularDiagonalSemiregularization`
  and `SmallDiagonalLindelofOrder` use diagonal tests in the square.
  `Spaces/StoneanSmallDiagonal` gives a counterexample using coordinate flips.
* `Theorems/CompletelyBairePieces`, `CantorCubes`, `CantorInPSpaces`,
  `DiscreteBetaNat` and `DeltaSetSpaceFibres` provide subspace and mapping
  results. `Operators/BairePointExtensions`, `BaireCopies`, `DeltaSetSpacePoints`
  and `DeltaSetSpaceCopies` apply these criteria to the extensions.
* `Spaces/OrdinalDiscreteCovers`, `ClosedIncidenceCycles`, `ThreeColourDelta`
  and `ArithProgSuperconnected` supply individual examples.
* `Theorems/SmallDiagonalScattered`, `SmallDiagonalCH`,
  `SmallDiagonalPiWeight` and `SmallDiagonalTight` study condensation
  points, small separating families, ccc images and countable tightness.
* `Theorems/CompactOmegaResolvable`, `SequentialFSpaces` and
  `AlmostPCountability` give disjoint dense sets and restrictions on
  continuous images. `Spaces/RemainderAlmostP` treats the remainder of ℕ.
* `Theorems/SmallQSpaces`, `PracompactQSpaces`, `DoorSigmaDiscrete` and
  `WeaklySigmaDiscreteParacompact` give cardinal and covering criteria.
  `Spaces/CodedLeftRay`, `BaloghSigmaDiscrete` and `DeltaCentres` study
  the effect of a finer topology or a discrete cover.
* `Operators/KatetovExtension` and `KatetovTransfers` construct a dense
  open embedding into a quasi-H-closed space and compare the properties
  of the two spaces. `Spaces/GolombSheets` joins copies of the Golomb
  space along the even integers.
* `Theorems/SmallDiagonalOCA`, `SmallDiagonalBetaNat`, `TightAlmostP` and
  `FeebleDiagonalConsequences` treat the Open Coloring Axiom, copies of βℕ,
  countable tightness and semiregularization.
* `Theorems/PracompactCompression`, `PracompactImages`, `LocalCountableBases`
  and `NodecConvergence` concern images, neighbourhoods and sequence
  selection. `Spaces/CantorTraceSelections`, `DiscreteSierpinskiLevels`,
  `StationaryLadders` and `FranklinDiscreteCovers` apply these tests or
  separate the properties.
* `Spaces/CofiniteRowLimits`, `CofiniteRowExamples`, `CofiniteRowProperties`,
  `SequenceIncidence` and `ExclusionFamilies` give examples for star covers,
  base multiplicity and compact-boundedness.
* `Spaces/FinitePrefixBounds` and `RowIncidenceBases` separate base
  conditions by bounding the number of basic neighbourhoods through
  a single point. `Spaces/IncidenceStarBases`, `LevelledExclusions` and
  `ApexRows` examine star covers and compact-boundedness.
* `Theorems/HereditarySmallDiagonal`, `SmallDiagonalPoint`,
  `SmallDiagonalSelections` and `AlsterCompactDiagonal` relate small
  diagonals, compact subsets and covering properties.
  `Spaces/DoubleArrowCantor` excludes Cantor subspaces of two ordered
  compacta.
* `Theorems/DeltaDiscreteRank` and `ScatteredCorsonAssignments` give
  weakly σ-discrete covers. `Spaces/CompactPsiFullTree` separates strong
  and strict Fréchet–Urysohn selection. `Operators/UncountableDuplicate`
  supplies a compactness-preserving construction with dense isolated points.
* `Theorems/PracompactRefinements` and `FeebleSelections` concern open
  covers and dense isolated points. `Operators/KatetovClustering`,
  `KatetovDisjoint` and `KatetovSizes` are applied to the joined Golomb
  sheets in `Spaces/KatetovGolomb`.

* `Theorems/CpCaliber` characterises a small diagonal of a compact
  Hausdorff space by caliber of the pointwise function space. Evgenii
  Pavlov's `OpenProblems/Resolved/CpDiagonal` proves the equivalence of the
  two metrizability questions, and `OpenProblems/Resolved/CpCaliber` derives
  it from this criterion.
* `Theorems/DisjointRefinement`, `AntiUrysohnBases`, `CutPointClosures`,
  `CountableCompactTests` and `FiniteCellularityIsolated` concern base
  refinements, separation and compact covers. See `Spaces/EdgeFans`,
  `FiniteRecords`, `FiniteRecordTests`, `LargeDiscreteTail` and `OrdinalEndpoint`.
* `Theorems/ProductiveCH` and `LindelofSigmaCardinality` give a
  projective consequence of productive Lindelöfness under CH and a size
  bound for Lindelöf Σ spaces. `Spaces/UltrafilterLevelsSize` shows
  that the ultrafilter tower exceeds the bound. `Spaces/BernsteinDouble`, `OpenRationalAxis`, `ColumnLimit`
  and `ContinuumComplements` separate diagonal and compactness properties.
* `Theorems/AlmostPRemainder`, `Spaces/SequenceRemainder`,
  `HalfLineCantorQuotient` and `LexicographicCubeAlmostP` treat almost
  P-spaces. `Operators/UniformConeSelection` studies selection in cones.

* `Theorems/FiniteDiscreteSubspaces`, `FiniteDiscreteBases`,
  `FiniteDiscreteGames` and `FirstCountableTargets` study chain
  conditions, bases and selection strategies. `Spaces/TraceQSpace`
  and `TraceQTests` separate Gδ subsets from diagonal properties.
* `Theorems/AlmostPOrdered`, `RegularDiagonalCardinality`,
  `AntiUrysohnCut`, `SubmaximalCompactSets` and `SubmaximalPracompact`
  give obstructions and size bounds. Examples include
  `Spaces/LexicographicArcQuotient`, `ClosedRayPointCountable`,
  `SequenceIncidenceFan`, `SequenceIncidenceFanCovers`, `WidePsi`,
  `WidePsiCovers`, `LargeDiscreteTailDiagonal` and `CantorOpenTrace`.
* `Operators/MaximalIdealSubmaximal`, `SubmaximalOnePoint`,
  `KatetovDenseSets`, `CocountableRefinementClosure` and
  `CocountableRefinementProperties` give transfer results. See
  `Spaces/MaximalIdealRationals`, `SeparableIdealLine`,
  `CocountableFiniteRecords`, `KatetovGolombPower`, `JoinedGolomb`,
  `JoinedGolombExamples` and `JoinedGolombPaths`.

* `Spaces/PowerThreshold` gives sums of Michael lines separating
  Lindelöfness of the square, all finite powers and the countable power.
  `Operators/RefinedLindelofProducts` allows countable deletions in one
  factor of a Lindelöf product.
* `Theorems/SmallDiagonalSplitting`, `SmallDiagonalTree`,
  `DeltaSmallCompactSets`, `SmallDiagonalSigmaDiscrete` and
  `SmallDiagonalNodec` bound the size of compact subspaces.
  `Operators/CofiniteRowDiscreteCovers`, `LargePrivateExtension`,
  `LargePrivateDiagonal`, `LargePrivateTests`, `LargePrivateReflection`,
  `LayeredSheets` and `LayeredSheetMaps` study discrete covers and images.
* `Theorems/WedgeDiagonals`, `WedgeSmallDiagonal`, `WedgeNetworks` and
  `WedgePathComponents` apply to `Spaces/WedgeRoyLattice`.
  `WedgeFiniteFundamentalGroup` lifts loops in a wedge of copies to the
  space of labels. `FiniteHomologyCharacters` bounds the number of
  characters of a fundamental group by finite generation of first homology
  and applies this to `Spaces/ThreeColourGraph`.
  `Operators/DenseAttachmentIsolated` and `DenseAttachmentRetracts` supply
  examples in `Spaces/DenseAttachmentExamples`. See also
  `Spaces/SplitCocountableRows`.
* `Operators/KatetovSequences`, `KatetovPaths`, `KatetovHomology`,
  `KatetovReflections` and `KatetovOrbits` study Katětov extensions.
  `Spaces/KatetovLabels`, `GolombTriangle`, `LabelSquare`, `MarkedInterval`
  and `FilteredInterval` complement `Theorems/HClosedBasis`, `FeebleBase`
  and `ClopenNetwork` on covering and separation properties.

* `Spaces/CantorGapFilter` and `Operators/RefinedSelectionProducts` separate
  Menger-type selections from Hurewicz selections. `Spaces/ArrayCube`,
  `ArrayCubeSelections`, `ArrayCubeTests`, `PrefixCube`, `OmissionCube` and
  `Theorems/UniformConeAlmostP` study sequences in compact spaces.
* `Theorems/SmallDiagonalDiscreteTest`, `SmallDiagonalSupport` and
  `SmallDiagonalClopen` apply to `Spaces/LadderPaired`, `LadderThin`,
  `LadderSparse`, `LadderWitness` and `CofiniteCosmall`.
* `Theorems/SeparableSubmaximalDiscrete`, `DiscreteDevelopability`,
  `SigmaPointFiniteMetacompact`, `LocallyCountableDiscreteBase`,
  `QuasiHClosedClopens` and `WeaklyLindelofIsolated` concern covers
  and bases. See `Spaces/FinitelyLabelledLine`, `CountablePrefixTests`
  and `CofiniteRowsApex`.
* `Operators/KatetovStars`, `KatetovClopen`, `KatetovCozero` and
  `Theorems/LocallyCountableStars` give tests for `Spaces/KatetovPowerSet`,
  `CountableTraces`, `CountableTracesStars`, `LimitRows` and `KatetovLimitRows`.

* `Theorems/StrategicLindelof` proves productive and powerful Lindelöfness
  from the Menger game. The filter criteria in `FilterLindelof` also
  apply in `AlsterProducts` and `LindelofRelativePowers`. See
  `LuzinHurewicz`, `CrowdedLuzin`, `UncountablePairColour`,
  `PracompactDiagonal` and `StrongStarExtent` for applications of
  category and cardinal bounds.
* `Spaces/DenseIntervalTips`, `DenseIntervalStars`, `DenseIntervalDiagonal`
  and `CountableTracesDiagonal` complement `Operators/KatetovDiagonal`.
  `Spaces/FlaggedCube`, `FlaggedAlmostP` and `FlaggedSelections` study
  sequence selection in compact almost P-spaces.
* `Operators/PrivateLoops` and `UncountableDuplicateGroups` concern
  connectedness and homotopy. `Operators/SequenceWedge` attaches a convergent
  sequence at a point, to give failures of cozero complementation. See `Spaces/SequenceWedgeExamples`,
  `CofiniteBranchTree`, `CofiniteRowsApexCut`, `PartialFunctionLine` and
  `TraceQColours` and the tests `Theorems/IsolatedCozero` and
  `SubmaximalPunctiform`.
* `Theorems/ClosedCoverRefinements` gives countable closed union
  theorems. `Operators/DiscreteTailCovers` and `DiscreteTailDiagonals`
  transfer cover and diagonal properties.

* `Theorems/TorontoCantor` uses the closed-subspace argument in
  `LeafBundle004` to exclude a Cantor set from a Toronto space of
  cardinality at most the continuum, and under GCH at any cardinality.
  The `Spaces/LayeredLines` example is uniquely homogeneous with a
  Cantor subspace.
* `Theorems/TorontoLimits` tests sequential discreteness of countably compact
  KC spaces by deleting points and applies the test to Toronto spaces.
  `Theorems/TorontoLocal` shows that regular countably compact Toronto spaces
  are Noetherian.
* `Theorems/GammaSize`, `Spaces/GammaSet`, `Operators/RefinedGamma`
  and `RefinedHurewicz` study small spaces and countable deletions.
  `Spaces/AlphaRoot` and `MatrixRoot` separate convergence properties.
* `Operators/CountableCofiniteLayer` and `CofiniteLayerSelections`
  complement `Spaces/CofiniteLevels` and `FinitePointSum`.
  See `Operators/KatetovCuts` for connectedness and cut points.
* `Spaces/CommonTrace`, `Theorems/CompactVisits`, `SigmaVisits` and
  `DenseComponents` study compact witnesses for sequences of open sets.
  `Spaces/DeletedRows` and `Theorems/AlmostDiscreteCovers` give closed
  discrete covers.

### Lindelöf products, punctured copies and local bases

* `Theorems/ProductiveSubspaces` studies a Lindelöf deleted square.
  `Spaces/MichaelTowerGamma`, `Theorems/PuncturedCopies` and
  `Spaces/PuncturedTower` separate the γ property from Lindelöfness of
  the countable power under CH.
* `Spaces/MichaelIsolation`, `BranchCuts`, `RealCodes`, `DoubleFan`,
  `Theorems/RothbergerSelections` and `Operators/RefinedBaire`
  study refinements, covers and selections. See `Theorems/DeltaSetSpacePatterns`,
  `CountablyCompactDeltaGDelta`, `LocallyCountableSeparation` and
  `StarGDelta` for restrictions on neighbourhoods.
* `Operators/IdealIntersections`, `KatetovOmega`, `CofiniteAlpha`,
  `Theorems/NodecAlpha` and `Spaces/TwoIdealRationals`, `IdealAxis`,
  `OmegaIdealLine`, `OmegaIdealTree` and `SelectorDense` study dense sets,
  convergence and rigidity. See also `Operators/KatetovNetworks` and
  `ClosedLocalCovers`.
* `Spaces/LargeFaces`, `CompactTrace`, `SignClosures`, `FiniteIncidenceLoops`,
  `IncidenceBranches` and `UltrafilterIncidence` give examples with common
  specializations and incidence topologies. `Spaces/SingularRows`,
  `IntervalLevels` and `OmittedRows` vary the sets at the ends of rows.

### Bases, closed discrete sets and fundamental groups

* `Spaces/DavisCylinders`, `DavisBasis`, `DavisObstruction`,
  `DavisCategory` and `DavisSeparation` separate σ-locally countable bases
  from σ-locally finite π-bases and networks. See also `Spaces/PairedFans`,
  `PairedFansNetworks`, `Theorems/IsolatedPiBase`, `SubmaximalCountableType`
  and `AnticompactLocalNetwork`.
* `Theorems/ExtentImages` bounds real images of P-spaces by countable
  extent under the T₁⁄₂ axiom. `Theorems/RegularStarExtent`, `LocalStar`,
  `Operators/KatetovLindelof`, `Spaces/MADPsiExtent`, `MarkedSelections`
  and `ShiftedIrrationals` study star covers, Lindelöf subspaces and selections.
* `Theorems/AlexandrovNodec` studies the Kolmogorov quotient.
  `Theorems/NodecPart`, `NodecLoops`, `CommonOverlap`, `NodecFundamental`
  and `NodecFirstHomology` give semilocal simple connectedness and free
  fundamental groups without assuming the Alexandrov property.

* `Theorems/DiagonalCover` and `CorsonDiagonal` treat locally countable
  families in the deleted square and countable sets of separating coordinates.
  `Spaces/HellyDiagonal` and `Operators/UncountableDuplicate` give obstructions.
* `Theorems/AlmostPCozero` studies almost P-spaces, and `RealClopenCuts`
  studies real images with countably many clopen cuts.
* `Theorems/AlmostPSpaces/` has three modules. `Complemented` treats cozero
  complements, `Unit` shows that a two-sided unit is not a limit of a Lindelöf
  subspace missing it and applies this to H-space structures, and
  `HomogeneousUnit` gives the consequences for homogeneous spaces.
* `Theorems/CozeroFibres` treats quotient maps on whose fibres continuous real
  functions are constant. `Basic` transfers zero-set separation, `Open` treats
  closures of cozero sets under open maps, and `Projection` and `Products` apply
  both to products with a strongly connected factor.
* `Theorems/ClopenSeparators`, `ClopenTraces` and `CompactClopens` use
  clopen sets to bound continuous images. `ClopenStarCovers`,
  `ClopenStarRefinement` and `ComponentStars` treat clopen refinements
  and star covers. `ClosureCoverCompact` and `AlmostLindelofImages`
  extract compact covers. `StarFiniteImages`, `FSpaceNetwork`,
  `StarNetworkImages` and `SigmaDiscreteStars` bound the images of
  strongly star-compact spaces. `Operators/ClopenCompactQuotients`
  transfers the clopen algebra and local σ-compactness.
* `Spaces/CantorBranchDouble`, `SplitTreeTraces`, `SplitTreeImages`
  and `DoubledKatetovRemainder` give spaces with uncountably many
  clopen sets and different restrictions on real images.
* `Spaces/ArensWithBridges`, `BairePairTips`, `RationalTips` and
  `DoubledFenceEdges` give spaces with dense isolated points, used to study
  convergence, real images and limit point compactness. `Spaces/KhalimskyEnds`
  treats open and closed singletons in two ordinal spaces.
* `Spaces/LabelledLevels`, `SharedTailBridges`, `RowTailBridges` and
  `WideTailBridges` vary the neighbourhoods at the ends of labelled
  sequences. `Spaces/CappedTrees` and `CappedTreeSequences` study
  convergence of injective sequences in a space of well-founded trees.
* `Spaces/SequenceSelectionExamples`, `FenceFamilies`, `AlphaFence`,
  `Operators/AlphaBases` and `Theorems/CompactLayerCount` treat selection
  properties and bases. `Operators/TwoPoleDeleted` and `TwoPoleBounds`
  treat the two-pole extension. `Spaces/RefinedOmegaOne` and
  `RefinedOmegaObstructions` treat deletions at ordinal limits.
* `Theorems/CubeSegments`, `NodecCubes`, `CommonHomology`, `NodecLayer`,
  `NodecAspherical` and `NodecHomology` study higher homotopy and integral
  homology of nodec spaces. `NodecCompact`, `NodecAlster`, `NodecRegularOpens`,
  `NodecW` and `NodecAlpha` treat covers, orbits and convergence.
* `Theorems/CompactClosedRefinements`, `CompactRefinementSequences` and
  `CompactRefinementCovers` study compact spaces with closed refinements.

* `Theorems/AlmostHereditaryBound` uses `UncountablePairColour` to bound
  cardinality by countable patterns on closed neighbourhoods.
  `FirstHitFunctions`, `FirstHitAlpha` and `Spaces/TowerFirstHits` test
  amalgamation in the pointwise function space of a Michael tower.
* `Theorems/DeltaClosedFamilies`, `DeltaClosedFamilyBounds`,
  `DeltaClosedFamilyDiagonal` and `SigmaDiscreteCompact` give compactness
  from countable compactness. Related decompositions are in
  `WeaklySigmaDiscreteFinite` and `LocallyCountablePieces`.
  `Spaces/CoordinateTests` and `CoordinateTestCovers` separate covering
  properties in a submaximal P-space.
* `Theorems/OrbitSizes`, `SubmaximalOrbits`, `Spaces/GrowingIntervals`,
  `AlephFans` and `AlephFanSheets` analyse homeomorphism orbits.
  `AlephFanOrder` orders the fans and bounds their Cantor–Bendixson rank.
  `Spaces/RealStars`, `RealStarsBases`, `RealStarsCovers` and
  `RealStarsFunctions` treat stars with real-valued edge labels.
* `Theorems/NodecCompactSubspaces`, `TwoTopsDensity`,
  `Spaces/ScatteredDoubleSelections` and `Operators/SuperconnectedSuspensions`
  concern compact sets, density and selection properties.

* `Theorems/SmallDiagonalPieces`, `Operators/ConeSmallDiagonal` and
  `Spaces/RemainderDiagonal` study diagonals under decompositions and
  compactifications. `Spaces/MetricFanCap` and `MetricFanCapGroup`
  treat a compact fan and its homeomorphism group.
* `Theorems/NodecParacompact`, `WeakFiniteRemainders`, `NodecWeak`,
  `NodecSplitting`, `NodecSigma`, `SigmaRothberger` and `NodecStrategy`
  address local bases and covers. `NodecPaths`, `FiniteChartIncrements`
  and `NodecGeneration` control generators of fundamental groups.
  `Spaces/CoDiscreteCodes` and `CoDiscreteObstructions` test K-analyticity.
* `Theorems/PiBaseResolvability`, `SubmaximalCharacter`, `SubmaximalStarCovers`,
  `SubmaximalStrongStars`, `SubmaximalConsequences`, `SubmaximalExtent`
  and `SubmaximalLocal` study discrete sets and isolated points.
  `SparseSubmaximal/` refines open covers of every subspace by disjoint open
  sets. `SparseLayer` assumes that the non-isolated points are countable,
  and `DisjointLayer` that they have disjoint open neighbourhoods.
* `Spaces/OverlappingShifts`, `CofiniteEarringGroups`, `Operators/DiscreteTailGroups`
  and `Theorems/DiscreteTailOrder` treat homotopy and discrete tails.
  `Spaces/FiniteChainSum`, `CofiniteLeftRays`, `Theorems/CountableSaturations`
  and `FiniteDiscreteFan` study spaces without infinite discrete subspaces.

* `Theorems/SmallStrict`, `StrongKCCovers` and `Spaces/MrowkaSize`
  study selection principles, compact sets and cardinal bounds.
  `Spaces/RemainderLevels` and `RemainderLevelCovers` refine the topology
  of the Stone–Čech remainder. `Spaces/BranchTails` and `BranchTailsCover`
  distinguish Lindelöf covering properties.
* `Theorems/QuasiHClosedCutPoints` and `CutPointCovers` give obstructions
  to cut-point spaces. `Operators/WedgeCuts` and `Spaces/KhalimskyLongLine`
  construct ordered examples.
* `Theorems/NodecDensePart`, `NodecFirst`, `NodecQuasiRegular`,
  `NodecPunctiform`, `NodecDeletion`, `NodecKC`, `NodecSingletonNetwork`
  and `Spaces/NodecLuzin` concern nowhere dense sets.
  `Theorems/NodecLocalSelection`, `NodecRetractSeparation` and
  `NodecUniqueCompacta` treat strict Fréchet–Urysohn selection, regular open
  separation and compact connected subsets.
  `Theorems/SubmaximalChoquet`, `SubmaximalComponents`,
  `SubmaximalMeasurable` and `MeasurableUltrafilter` link submaximality
  with games, connectedness and measurable cardinals.
* `Theorems/FiniteDiscreteNetworks`, `FiniteDiscreteChain`,
  `Operators/FiniteDiscreteTransfers`, `Spaces/CofiniteLeftRayBases`,
  `UncountableLeftRays`, `UncountableLeftRayCharacter` and
  `UncountableLeftRayCategory` study networks and chains of open sets.
  `Theorems/CocountableSquares`, `Spaces/CofiniteCosmallTight` and
  `CofinalRowsLocal` give further product and tightness tests.
* `Theorems/PowerfulSums` studies countable powers of sums.
  `Theorems/DeletedSquareBounds`, `AlmostPPaths` and
  `Operators/FiniteRemainderOpens` give separation, path and size tests.
  `Theorems/PointCountableSpread`, `LocalNetworkSpread` and
  `FiniteDiscreteCofinal` study spaces of small spread.
* `Theorems/FiniteDiscreteQuasiSober`, `Sobrification`,
  `FiniteDiscreteRelative`, `Spaces/SoberSelectors` and
  `SupercontinuumRightOrder` concern finite discrete subspaces,
  specialization and compact covers.
* `Theorems/NetworkSingletons`, `CompactRangeTests`, `NodecNetwork`,
  `NodecLocalNetwork`, `NodecLocalDimension` and
  `Spaces/PrefixSubmaximal` give local tests for nodec spaces.
  `Theorems/NodecBoundedRows`, `CutPointBounded`, `NodecStars`,
  `NodecStarImages`, `CutPointBands` and `NodecStarCover` study
  cut points and boundedness. Examples include
  `Spaces/LargeTraceUltrafilter`, `CountableSupportStars`,
  `CountableSupportCompact`, `TailStars` and `KhalimskyAlpha`.
  The last uses `Operators/AlphaSelections` and `AlphaFirst`.

* `Theorems/FeebleCountableLayers` obtains a dense countable subcover
  using a base split into locally countable families. `StarLayerExtent`
  uses the same layers to control closed discrete sets.
  `Spaces/BranchStars` separates star compactness from feeble
  compactness for spaces with a σ-locally finite base.
  `Spaces/LeastDominating` gives a subspace of Baire space of size
  𝔡 failing the Menger property.
* `Theorems/FiniteDiscreteSquare`, `FiniteDiscreteCompactGenerators`
  and `FiniteDiscreteKCover` concern point-countable bases in spaces
  without infinite discrete subspaces. `GenericPointsChoquet`,
  `GenericBases` and `FiniteCellularityGame` study the strong Choquet
  game. The cut point arguments continue in `NestedSides`,
  `BandSelections`, `CutPointBounds`, `BandDiscrete`, `BandPi`
  and `CutPointCovers`.
* `Spaces/LadderHeights` and `MarkedBranchLevels` start constructions
  controlling neighbourhoods of compact sets. `Spaces/LambdaBranches`
  with `Theorems/LambdaPrimePolishImages` uses a λ′-set to separate
  sequence selection properties from weak base conditions.
  `Operators/DuplicateStructure`, `DuplicateRefinements`,
  `AlphaSeparation` and `KatetovMetacompact` give further tests for
  duplicates and refinements.

* `Theorems/SmallDiagonalTraces`, `DeltaCountabilityCH`,
  `DeltaSmallCompactSets`, `LindelofSigmaQ`, `Operators/DuplicateDiagonal`
  and `UncountableDuplicateSize` study cardinal bounds.
  `Theorems/CompactlyAnalyticImages` and `Spaces/ThinHurewicz` use
  compact images to separate selection properties.
* `Theorems/PrincipalComparison`, `PrincipalHomology`, `AlexandrovHomology`,
  `CoherentLoops`, `CompactCDimension` and `Spaces/TwinRays` with
  `TwinRaysHomology` concern finite dimension and algebraic topology.
  `Spaces/CountableSuprema`, `OrdinalCorner`, `OrdinalTip` and their
  companion files give examples with order topologies and refinements.
* `Theorems/DiscreteGeneric`, `GenericChoquet`, `GenericDimension`,
  `AlmostPLocalOrder`, `BasisLevels`, `DiscreteCoversGDelta`,
  `Spaces/BranchCategory`, `RightOrderObstructions`,
  `Operators/PrivateLocal` and `TwoIsolatedDense` study bases, dense
  sets and generic points.

* `Theorems/MetacompactEscape`, `Operators/StrongFrechetCompactFibres`
  and `SubmetrizableInfinity` give criteria for strong selection at
  infinity. `Spaces/PsiBranchMap`, `PsiSelectingSet`, `PsiBranchSelection`
  and `PsiSelectingFacts` apply them to families of branches and test
  strict selection on the compactification.
* `Theorems/FeebleDisjoint`, `GDeltaLocalCCC`, `NetworkSaturations`,
  `SparsePiBases`, `NodecAlmostP`, `NodecAlmostPFiltered` and
  `IsolatedRetractDimension` study covers, local bases and dimension.
  `Operators/AlphaMetacompact`, `UncountableDuplicateDimension`,
  `TwoOpenHomology`, `TwoOpenSeparation` and `WedgeAlmostP` give
  construction rules.
* `Spaces/BranchStarsDiscrete`, `OrdinalPoles`, `OrdinalGenericPoint`,
  `KhalimskyAlmostP`, `OpenLexicographicCube`, `CantorRays`,
  `RefinedRightRays` and `ColouredLongLine` give further examples.
  The `SplitOrdinal`, `SignedRanks` and `CodedRight` files separate
  cover, sequence and countability properties.

* `Spaces/ChainDeletion` and `ChainDiagonal` separate strong Fréchet
  selection and a Lindelöf Gδ modification from Lindelöf Σ.
  `CantorCountableLayer`, `SignedExtensions`, `UntippedRightRays`,
  `LowerTubes` and `LowerTubesLindelof` give further tests for
  countable covers and refinements.
* `Theorems/BasicSetCovers`, `AlmostPBasicCovers`, `AlmostPCompactOuter`,
  `NodecBasicCovers`, `WeaklyDiscreteRothberger`, `PointFiniteDevelopment`,
  `AntiUrysohnPartitions`, `CutPointCompacta` and `CutPointForks`
  relate covering and separation conditions.
  `Operators/UncountableDuplicateQuasiRegular` treats duplicates.
  `Theorems/OpenFibres`, `OpenFibreActions` and `Spaces/GolombFibres`
  study functions and homeomorphisms using open fibres.

### Quadratic dynamics and plane continua

* [The Mandelbrot set](TopologyByExample/Spaces/MandelbrotSet.lean) defines the
  parameter space, its boundary, interior and exterior. The
  [local connectivity proof](TopologyByExample/Spaces/Mandelbrot/LocalConnectivity.lean)
  ends with a statement in terms of the bounded critical orbit alone.
  [Proof guide, source revisions and checks](ComplexDynamics/README.md) relates
  the imported estimates to the audit of Jaswal's papers.
* In `Spaces/Mandelbrot/`, `Hyperbolicity` identifies the interior with the
  attracting locus and proves density of hyperbolicity. `JordanRegions`,
  `Retractions`, `Access`, `RealCantor` and `BoundaryGroups` apply the
  local connectivity theorem. `RegionGroups` computes homotopy and
  homology invariants of the two open parts of the parameter plane.
* The two Julia set entries are [QuadraticJuliaSets](TopologyByExample/Spaces/QuadraticJuliaSets.lean)
  and [FilledQuadraticJuliaSets](TopologyByExample/Spaces/FilledQuadraticJuliaSets.lean).
  Their [theory](TopologyByExample/Theorems/ComplexDynamics/) includes the
  shift conjugacy for escaping parameters, local connectivity for finite
  critical orbits, the quarter-disc theorem and the partition by the number
  of bounded complementary domains.
* [CremerBoundaries](TopologyByExample/Spaces/Mandelbrot/CremerBoundaries.lean)
  extends the multiplier coordinate to each component boundary and locates
  a residual set of Cremer parameters there.
  [CremerAccumulation](TopologyByExample/Spaces/Mandelbrot/CremerAccumulation.lean)
  identifies the closure of this locus with the Mandelbrot boundary.
  [QuadraticPathImages](TopologyByExample/Theorems/ComplexDynamics/QuadraticPathImages.lean)
  shows that a countable family of paths in a Julia set which fails to
  be locally connected misses a dense subset.
* [PlaneTopology](TopologyByExample/Theorems/PlaneTopology/) develops
  conformal boundary extension, Torhorst's theorem, monotone retractions
  and the relation between external accesses and components after deletion.
  The unlinked sets of external angles prove a finite bound on disjoint
  large subcontinua of a locally connected full continuum’s boundary.
  [BoundarySubsets](TopologyByExample/Spaces/Mandelbrot/BoundarySubsets.lean)
  and [QuadraticHereditary](TopologyByExample/Theorems/ComplexDynamics/QuadraticHereditary.lean)
  deduce local connectedness of every connected subset and hereditary
  decomposability in the parameter and dynamical planes.
  `Theorems.CurveGroups` detects semilocal simple connectivity by
  countability of rational first homology and applies to the Hawaiian
  earring as well as the parameter and dynamical planes.
* [JordanContacts](TopologyByExample/Theorems/PlaneTopology/JordanContacts.lean)
  and [NullInteriorComponents](TopologyByExample/Theorems/PlaneTopology/NullInteriorComponents.lean)
  bound the intersection and diameter of interior components.
  [SmallLoops](TopologyByExample/Spaces/Mandelbrot/SmallLoops.lean)
  and [QuadraticSmallLoops](TopologyByExample/Theorems/ComplexDynamics/QuadraticSmallLoops.lean)
  use the small components to construct a continuum of loops in each
  neighbourhood, distinguishable by integer-valued characters.
* [WildPoints](TopologyByExample/Theorems/WildPoints.lean) identifies the
  failure of semilocal simple connectivity at a point of a locally path
  connected curve. [FiniteOpenCircles](TopologyByExample/Theorems/FiniteOpenCircles.lean)
  lifts small circles through maps with finite fibres, including at branch
  points. [QuadraticHomotopy](TopologyByExample/Theorems/ComplexDynamics/QuadraticHomotopy.lean)
  compares the homotopy types of Julia sets. See
  [BoundaryHomotopy](TopologyByExample/Spaces/Mandelbrot/BoundaryHomotopy.lean)
  for the parameter boundary and [QuadraticComparisons](TopologyByExample/Theorems/ComplexDynamics/QuadraticComparisons.lean)
  for the Menger curve and Hawaiian earring.
* [ResidualFibres](TopologyByExample/Theorems/ResidualFibres.lean)
  commutes fibrewise closure with taking a fibre at generic parameters.
  [DenseCriticalOrbits](TopologyByExample/Spaces/Mandelbrot/DenseCriticalOrbits.lean)
  and [CriticalOmegaLimit](TopologyByExample/Spaces/Mandelbrot/CriticalOmegaLimit.lean)
  apply this to the Mandelbrot boundary. [CantorParameters](TopologyByExample/Spaces/Mandelbrot/CantorParameters.lean)
  constructs Cantor sets of transcendental examples in each open patch.
* [MovingFrontiers](TopologyByExample/Theorems/MovingFrontiers.lean),
  [InteriorStability](TopologyByExample/Theorems/InteriorStability.lean)
  and [IncreasingCompactFamilies](TopologyByExample/Theorems/IncreasingCompactFamilies.lean)
  give general results about the Vietoris topology.
  [JuliaContinuity](TopologyByExample/Spaces/Mandelbrot/JuliaContinuity.lean)
  classifies the points of Hausdorff continuity of the Julia set and
  [QuadraticApproximation](TopologyByExample/Theorems/ComplexDynamics/QuadraticApproximation.lean)
  gives uniform convergence of the finite backward orbits of fixed points
  on compact sets of parameters with empty filled interior.
* [SpecialisedResultants](TopologyByExample/Theorems/SpecialisedResultants.lean)
  detects common zeros after specialisation, as used in
  [QuadraticMultiplierFibres](TopologyByExample/Theorems/ComplexDynamics/QuadraticMultiplierFibres.lean).
  [UnicriticalOrbits](TopologyByExample/Theorems/UnicriticalOrbits.lean)
  relates integrality of a preperiodic point to integrality of the parameter.
  [RationalParameters](TopologyByExample/Theorems/ComplexDynamics/RationalParameters.lean)
  classifies the rational parameters with finite critical orbit.
* [OrbitShadowing](TopologyByExample/Theorems/OrbitShadowing.lean)
  and [ExpandingMatches](TopologyByExample/Theorems/ExpandingMatches.lean)
  match expanding dynamics on nearby compact sets by following orbits.
  [JuliaStability](TopologyByExample/Spaces/Mandelbrot/JuliaStability.lean)
  characterises stability by the existence of conjugacies near the identity.
  [HolomorphicSemiconjugacy](TopologyByExample/Theorems/ComplexDynamics/HolomorphicSemiconjugacy.lean)
  proves holomorphic dependence from continuity and a dense set of finite orbits.
  [JuliaPlaneMotion](TopologyByExample/Spaces/Mandelbrot/JuliaPlaneMotion.lean)
  extends the local motion to the plane and transports the filled sets too.
* [RingQuasiconformal](TopologyByExample/Theorems/PlaneTopology/RingQuasiconformal.lean)
  and [QuasicircleGeometry](TopologyByExample/Theorems/PlaneTopology/QuasicircleGeometry.lean)
  develop bounded turning estimates.
  [CardioidCusp](TopologyByExample/Theorems/ComplexDynamics/CardioidCusp.lean)
  applies them in the parameter plane. The
  [parabolic directions](TopologyByExample/Theorems/ComplexDynamics/ParabolicDirections.lean)
  of an inverse orbit detect the cusp in the dynamical plane.
  [JuliaQuasicircles](TopologyByExample/Spaces/Mandelbrot/JuliaQuasicircles.lean)
  separates the Jordan and quasicircle loci.
* [JuliaGraphs](TopologyByExample/Theorems/ComplexDynamics/JuliaGraphs.lean)
  studies pairs consisting of a parameter and a point in its Julia or filled
  Julia set. [JuliaGraphFrontier](TopologyByExample/Spaces/Mandelbrot/JuliaGraphFrontier.lean)
  identifies the frontier of the closed graph of bounded orbits.
  [JuliaGraphCategory](TopologyByExample/Spaces/Mandelbrot/JuliaGraphCategory.lean)
  and [JuliaGraphLocalConnectivity](TopologyByExample/Spaces/Mandelbrot/JuliaGraphLocalConnectivity.lean)
  locate the failures of local compactness and local connectedness.
  [BoundaryGraphGroups](TopologyByExample/Spaces/Mandelbrot/BoundaryGraphGroups.lean)
  uses sections to obtain split injections on homotopy and homology groups.
* [ContinuousRoots](TopologyByExample/Theorems/PlaneTopology/ContinuousRoots.lean)
  lifts paths through power maps even at zero. This yields
  [quadratic path lifting](TopologyByExample/Theorems/ComplexDynamics/QuadraticPathLifts.lean).
  [RealJuliaCoding](TopologyByExample/Theorems/ComplexDynamics/RealJuliaCoding.lean)
  tracks the full shift up to the limiting interval at parameter `-2`.
  [JuliaDensePaths](TopologyByExample/Spaces/Mandelbrot/JuliaDensePaths.lean)
  uses both results to exhibit dense path components.
  [JuliaSelectionObstruction](TopologyByExample/Theorems/ComplexDynamics/JuliaSelectionObstruction.lean)
  rules out continuous selections over large parameter circles.
* [MappingCylinder](TopologyByExample/Theorems/MappingCylinder.lean)
  gives a deformation fixing the base. For totally disconnected labels
  [CylinderFixedPoints](TopologyByExample/Theorems/CylinderFixedPoints.lean)
  transfers the fixed point property in both directions. Applications include
  [Cantor cube cones](TopologyByExample/Spaces/CantorFanCylinder.lean)
  and the [real Julia strip](TopologyByExample/Spaces/QuadraticJuliaStrip.lean).
  [CylinderPaths](TopologyByExample/Theorems/CylinderPaths.lean)
  and [CylinderNoncuts](TopologyByExample/Theorems/CylinderNoncuts.lean)
  distinguish the effects of puncturing the strip on connectedness and
  path connectedness.
* [CountablePerfectClosure](TopologyByExample/Theorems/CountablePerfectClosure.lean)
  identifies copies of the rationals among
  [parameters](TopologyByExample/Spaces/Mandelbrot/CountableParameters.lean),
  [backward orbits](TopologyByExample/Theorems/ComplexDynamics/JuliaBackwardTopology.lean)
  and [cut points](TopologyByExample/Theorems/ComplexDynamics/RealJuliaStripCutLocus.lean).
* [MarkedMandelbrotSets](TopologyByExample/Spaces/MarkedMandelbrotSets.lean)
  treats the starting point as a second parameter.
  [MarkedConnectivity](TopologyByExample/Spaces/Mandelbrot/MarkedConnectivity.lean)
  characterises both connectedness and local connectedness of the sets and
  their boundaries. It uses
  [holomorphic motions of totally disconnected sets](TopologyByExample/Theorems/PlaneTopology/PlaneMotionSections.lean)
  to exclude nontrivial components outside the ordinary Mandelbrot set.
  [MarkedReal](TopologyByExample/Spaces/Mandelbrot/MarkedReal.lean)
  gives the exact transition to Cantor space for real marks.
* [MarkedSections](TopologyByExample/Theorems/ComplexDynamics/MarkedSections.lean)
  and [MarkedRecurrence](TopologyByExample/Theorems/ComplexDynamics/MarkedRecurrence.lean)
  allow an entire starting point depending on the parameter. On the
  boundary, short repelling landings are dense and the generic orbit
  accumulates on the whole Julia set.
* [LemniscateBounds](TopologyByExample/Theorems/PlaneTopology/LemniscateBounds.lean)
  controls leading coefficients by values on monic lemniscates.
  [UnicriticalRigidity](TopologyByExample/Theorems/ComplexDynamics/UnicriticalRigidity.lean)
  applies this to pairs of polynomial families in every degree greater
  than one. Even inclusion of a boundary in the other locus determines
  the family under the stated degree and monicity hypotheses.
* [CompactFibreRecovery](TopologyByExample/Theorems/CompactFibreRecovery.lean)
  recovers continuous functions of a parameter from intermediate compact
  sets. [QuadraticRecovery](TopologyByExample/Theorems/ComplexDynamics/QuadraticRecovery.lean)
  applies this to the Julia parameter and the squared starting point.
  [QuadraticSeparation](TopologyByExample/Theorems/ComplexDynamics/QuadraticSeparation.lean)
  gives a uniform Hausdorff gap between the two families.
* [FrontierComponents](TopologyByExample/Theorems/PlaneTopology/FrontierComponents.lean)
  preserves the space of components and their diameters on passing to
  the boundary of a full plane compactum.
  [CantorPatchActions](TopologyByExample/Theorems/CantorPatchActions.lean)
  realises countable groups in the pointwise stabiliser of any finite
  set using a single open Cantor patch.
  [MarkedActions](TopologyByExample/Spaces/Mandelbrot/MarkedActions.lean)
  applies this to every noncritical mark.
* [JordanFilling](TopologyByExample/Theorems/PlaneTopology/JordanFilling.lean)
  asks whether each Jordan curve in a plane set encloses only points of
  the set. [PeanoHulls](TopologyByExample/Theorems/PlaneTopology/PeanoHulls.lean)
  gives extensions and based contractions with control of the image.
  [JordanDetection](TopologyByExample/Theorems/PlaneTopology/JordanDetection.lean)
  tests the condition by vanishing of first homology over any nonzero
  commutative ring.
  [JordanPaths](TopologyByExample/Theorems/PlaneTopology/JordanPaths.lean)
  applies the test locally. [ThinHomology](TopologyByExample/Theorems/PlaneTopology/ThinHomology.lean)
  applies the compact factorisation tests to arbitrary subsets of the
  plane with empty interior.
* [EntireFamilyBounds](TopologyByExample/Theorems/PlaneTopology/EntireFamilyBounds.lean)
  applies the maximum principle to the pointwise bounded locus of a
  family with a continuous majorant there.
  [UnicriticalFilling](TopologyByExample/Theorems/ComplexDynamics/UnicriticalFilling.lean)
  handles simultaneous bounded orbits on entire sections.
  [QuadraticFilling](TopologyByExample/Theorems/ComplexDynamics/QuadraticFilling.lean)
  proves that positive homotopy and singular homology vanish on both
  kinds of filled fibre, even in the absence of local connectedness.
  [ComponentCardinality](TopologyByExample/Theorems/ComponentCardinality.lean)
  calculates degree-zero rank, with applications to
  [Julia sets](TopologyByExample/Theorems/ComplexDynamics/QuadraticHomology.lean)
  and [marked loci](TopologyByExample/Spaces/Mandelbrot/MarkedHomology.lean).
* [The twice-punctured plane](TopologyByExample/Spaces/TwicePuncturedPlane.lean)
  [deforms onto two tangent circles](TopologyByExample/Theorems/PlaneTopology/TwoPunctureHomotopy.lean).
  Together with the circle it models
  [ordered triples](TopologyByExample/Spaces/OrderedPlaneTriples.lean) up to homotopy.
  [Rotating inverse branches](TopologyByExample/Theorems/ComplexDynamics/RotatingBranch.lean)
  realise the two factors as [coordinates of escaping orbits](TopologyByExample/Theorems/ComplexDynamics/EscapeTriangleSections.lean).
  [EscapeConfigurations](TopologyByExample/Theorems/ComplexDynamics/EscapeConfigurations.lean)
  splits the pure braid group on three strands off their fundamental group.
* [Independent loops](TopologyByExample/Theorems/IndependentLoops.lean)
  and [independent homology classes](TopologyByExample/Theorems/IndependentHomology.lean)
  give lower bounds for the [groups of escaping pairs](TopologyByExample/Spaces/QuadraticEscapeGroups.lean).
  [CountableHomology](TopologyByExample/Theorems/CountableHomology.lean)
  bounds homology in locally contractible hereditarily Lindelöf spaces.
  [EuclideanDetection](TopologyByExample/Theorems/EuclideanDetection.lean)
  tests classes on open subsets by punctures.
  [FieldTests](TopologyByExample/Theorems/FieldTests.lean)
  passes from fields to integral homology. In particular
  [homology above degree two vanishes for escaping pairs](TopologyByExample/Spaces/QuadraticEscapeHigher.lean),
  obstructing a homotopy section for four or more points.

### Covering properties, local bases and cardinal functions

The [module index](../notes/property-expansion/modules.md) links to the individual proofs.
For definitions, examples and queries see the [guide to the properties](../notes/property-expansion/research.md).

#### Selection from covers and images

* `Theorems/HurewiczSelection`, `HurewiczPowers` and `HurewiczPowerCriterion`
  characterise Hurewicz selection in all finite powers. `DeltaSelection`,
  `DeltaRothberger`, `BorelGamma` and `RothbergerGamma` compare the
  Gerlits–Nagy δ and γ properties with Rothberger selection. The transfers
  include `Operators/CoverSelection`, `PSpaceSelection` and `SelectionReflection`.
* `Theorems/StrategicSelection*`, `SelectionRefinement`,
  `SelectionProductsFromSums` and `HurewiczStrategicProduct` compare games,
  finite sums and products. `Operators/CocountableSelectionTest`,
  `CocountableGamma` and `CocountableHurewicz` treat co-countable extensions.
* `Theorems/FunctionallyCountable*` studies countability of real images,
  its metrizable image criterion, selection principles and products.
  `Operators/FunctionallyCountable*` treats quotient maps, sums, powers
  and indiscrete fibres, as well as retractions with isolated complement.
* `Theorems/ProjectiveProperties`, `ProjectiveImplications`,
  `ProjectiveLindelof` and `ProjectivePowers` study five covering properties
  through separable metrizable images. `Spaces/LambdaPrimeFan*` separates
  strict Fréchet–Urysohn selection from the W property.
  `Theorems/StrategicMengerHurewicz` obtains the
  Hurewicz property from a winning strategy for the second player.
* `Theorems/ProjectiveCompactFactor`, `ProjectiveVietoris`,
  `ProjectiveSections`, `ProjectiveCopies` and `ProjectiveUnions` give
  product and sum results for separable metrizable images.
* `Theorems/ProjectiveThresholds` calculates the critical cardinalities
  for five projective properties. `ProjectiveClosed`, `ProjectiveExtent`
  and `Operators/Projective*` apply the results to subspaces and extensions.
* `Theorems/CountableTopologySelections` and `FiniteCellularitySelections`
  give selection results for small families of open and regular open sets.
  `SelectionCone` and `Spaces/SequenceSelectionExamples` treat the
  uniform cone and examples separating compactness conditions.

#### Submaximality and resolvability

* `Theorems/DenseSets` treats resolvability, dense isolated points, submaximality,
  nodec spaces and the half separation axiom. `DenseSetStructure`, `Resolvability`,
  `NodecCompactSets`, `DenseSetAssignments` and `SubmaximalFiltered` give the
  structural results. `SubmaximalPaths` gives semilocal simple connectivity
  and criteria for Alexandrov spaces. `QuasiRegularIsolated` relates the
  half separation axiom and density of isolated points to quasi-regularity.
* The `Operators/DenseSet*` modules treat sums, products, countable powers,
  both extensions and the one-point compactification. `IndiscreteDenseSets`
  treats indiscrete fibres. `DenseSetExamples` and `SubmaximalStars` give
  examples among almost disjoint families and finite stars.
* `Theorems/NodecSequences` gives sequential compactness from countable
  compactness and nodec. `NodecBetaNat` excludes copies of βℕ.
  `NodecUniqueLimits`, `THalfSobriety` and `GenericNodec` treat separation,
  coherence and sobriety. `IsolatedComplement`, `Operators/IsolatedLeafDensity`
  and `Operators/CofiniteLayerDensity` give further extension criteria.
* `Theorems/NodecOrder` relates nodec to directed sets and Scott topology,
  `Cardinals/NodecSpaces` compares spread, cellularity and extent,
  `Spaces/PrimeIdealNodec` treats prime ideals, and
  `Operators/PrivateSequenceDensity` treats private sequences.
* `Spaces/ClopenRefinement` builds a topology on finite supports by adjoining clopen cuts.
  `Spaces/ClopenRefinementProperties` and `ClopenRefinementCovers` treat the example on ω₁.
  `Theorems/ClopenRefinementObstruction` bounds the size of discrete subspaces
  in a closure under complete normality. `Theorems/FiniteSupportCovers`
  gives hereditary metacompactness.
* `Theorems/NodecCoverings` and `NodecCoveringDimension` treat refinements
  and dimension. `Cardinals/NodecLindelof` computes the hereditary Lindelöf
  degree and the Lindelöf degree on nodec spaces.
* `Theorems/NodecDensity` bounds the density of nodec spaces by cellularity and
  tightness (`Bounds`) and computes the hereditary density (`Hereditary`).
  `Classes` treats the indistinguishability classes of nonclosed points and the
  half separation axiom. `Orbits` and `Networks` treat compact sets and
  k-networks when the homeomorphism orbits are open. `Tests`, `Bounding` and
  `Meagre` show that small sets of nonisolated points in separable Hausdorff
  spaces are meagre, where small means below the bounding number. `Extent` and
  `Closed` apply this to separable nodec spaces of countable extent. `Selection`
  deduces countable networks and selection properties, and the module
  `Theorems/NodecDensity` itself treats normal spaces.
* `Theorems/NodecMartin` derives consequences of MA(ℵ₁). `QSet` and `Rows` treat
  small subsets of second countable T₁ spaces, `Range` and `Decisions` treat ccc
  spaces whose nowhere dense sets are countable, and `Filter`, `Unions`, `Collapse`
  and `Small` show that no such Hausdorff space has size ℵ₁. `Nonisolated` finds
  uncountable nowhere dense sets of nonisolated points in Hausdorff spaces.
  `Extent`, `Classes` and the module `Theorems/NodecMartin` itself apply this to
  nodec spaces of countable extent or countable spread.
* `Theorems/OrderGraphFundamental` computes the fundamental groupoids of
  height-one orders. `SubmaximalFiniteImage`, `SubmaximalAspherical` and
  `SubmaximalFree` use finite images to compute higher homotopy and
  describe the fundamental groups of submaximal spaces.

#### Bases, networks and convergence

* `Theorems/SigmaLocallyFinitePiBase`, `VolterraCategory`, `VolterraNetworks`
  and `VolterraSelections` connect the Volterra properties to category.
  `Cardinals/LocallyFinitePiBases` bounds π-weight by weak Lindelöf degree
  and, under T₁⁄₂, by extent. The `Operators/LocallyFinitePi*` modules
  treat the corresponding π-bases under the standard constructions.
* `Theorems/KOneHausdorff` treats compact subspaces of sums and arbitrary
  products. `Theorems/CountableNetworkProducts` and
  `Cardinals/NetworkConstructions` handle network weight in products,
  powers and sums. The k-network versions need regularity only within
  compact subsets. `Theorems/LocalCountability*` treats neighbourhoods
  with countable bases, networks, k-networks, countable dense sets,
  the countable chain condition, the Lindelöf property or σ-compactness.
* `Theorems/LocalPiBaseCriteria` and `LocalIsolatedPi` give countable
  π-bases on open neighbourhoods. `LocalLindelofNetworks` restricts
  networks to Lindelöf neighbourhoods, and `LocalNetworkLimits` uses
  strong Fréchet–Urysohn selection to obtain local second countability.
  `StarLocalCCC` passes from the local to the global countable chain
  condition in star-Lindelöf Gδ spaces.
  `Operators/LocalCountabilityQuotients` proves invariance of five
  local countability properties under inducing surjections.
* `Spaces/LabelledCones`, `ParticularPointLayers` and
  `RefinedRationalColumns` separate local separability, the local
  Lindelöf property and σ-locally finite π-bases in spaces with
  σ-locally finite k-networks. `Slices/SumSeparation` gives the
  single-failure and maximality criteria for realising combinations
  of properties by disjoint sums.
  `Slices/SumGenerators` characterises the families of spaces needed
  for generation by nonempty finite sums. `Slices/ClauseBounds` gives
  lower bounds on the number of clauses and literal occurrences in
  a theory on finitely many properties. Both apply to the studies of
  isolated points, clopen sets and real images, compact neighbourhoods
  and separation, and isolated points and local compactness.
* `Theorems/SequenceKNetworks` tests families meeting compact sets
  countably often on convergent sequences. `CountableProductNetworks`
  applies the test to products. `KNetworkPiBase`, `LocalWeakNetworks`,
  `PatchingKNetworks`, `MetaLindelofNetworks`, `CompactNetworkSelections`
  and `FrechetNetworkCovers` treat local countability, π-bases and
  covering properties. `KNetworkCharacter` proves countable character
  for compact sets in first countable spaces with σ-locally finite
  k-networks. `KNetworkCompactOpenTraces` counts the preimages of compact
  open sets under a continuous map from a Lindelöf space.
  `Spaces/RowwiseCofinite` gives a countable
  Fréchet–Urysohn space with a countable k-network and uncountable
  π-character.
* `Theorems/DiscreteLayerIsolation` and `DiscreteLayerNetworks`
  study isolation and networks in σ-discrete spaces. In first countable
  σ-discrete spaces, `SigmaDiscreteCharacter` covers each compact set
  by the saturations of countably many of its points. Together with
  `CountableCompactType` this gives a countable outer base.
  `LocalCCCNetworks` and `StarNetworkCCC` relate chain conditions,
  local countability and star covers. `SigmaNetworkSaturations`
  treats point saturations and `AlmostPPiWeight` treats π-bases of
  hereditarily separable almost P-spaces.
* `Operators/ClosedExtensionNetworks`, `ClosedExtensionDiscrete` and
  `CofiniteLayerNetworks` transfer networks, σ-discreteness and
  sequence properties across extensions. `SupportCompactness`,
  `SupportNetworks` and `SupportChainConditions` treat compact sets,
  networks and chain conditions in finite support extensions.
  `Spaces/FiniteSetWords`, `FiniteSetWordsCharacter`, `LinkedGridRows`,
  `AllSequenceTips` and `CantorIntervals` give examples separating
  local compactness, countable type and local network conditions.
* `Theorems/CoreCompactCozero` and `SigmaCompactCozero` relate closed
  cozero sets to countable tightness, σ-discreteness and compactness
  in F-spaces. `NetworkPointClosures` gives a criterion for countable
  metacompactness, and `FeebleFiniteNeighbourhoods` treats regular open sets.
  `Spaces/UltrafilterPairs`, `UltrafilterPairExamples` and
  `RationalUltrafilterLevels` give examples with dense isolated points.
* `Theorems/PseudonormalKNetworks` separates closed discrete sets
  by means of k-networks. `SigmaDiscreteBumps`, `ClopenNeighbourhoods`,
  `ClopenClosedPoints`, `CountableClopenBumps`, `CompactClopenBumps` and
  `ClosedPointComponents` study closed points in pseudonormal σ-discrete
  spaces and deduce separation and compactness properties.
* `Spaces/LuzinTraces`, `LuzinPsi` and `LuzinRecursion` develop a
  Ψ-space on a Luzin family. `LuzinColumns` and `LuzinUltrafilters`
  vary its compact sets while retaining the obstruction to separating
  an uncountable closed discrete set.
* `Theorems/RimSeparation` and `Spaces/FenceSeparation` prove
  pseudonormality for spaces built in `ThickFence`, `BranchingFence`,
  `BranchingFenceNetworks`, `FenceApex` and `FenceTransfers`. Examples
  appear in `LuzinFence`, `BranchingLuzinFences`, `OpenFence` and
  `BranchingFenceT0`.
* `Theorems/EscapingCompactOpens` and `Spaces/EscapeTreeExtension`,
  `EscapeExtensionStars`, `EscapingBranches` and `SequenceBridges`
  study compact open sets and star covers. `Operators/PrivatePointSeparation`
  and `DensePrivateLeaves` supply the extensions used with
  `Spaces/LuzinHeightSeparation`, `LuzinHeights` and `HeightLeaves`.
* `Theorems/ClosedCompactLayers`, `CoreCompactCovers`,
  `CoreCompactTypeCovers` and `SubmetaLayers` give countable
  decompositions from open refinements. `Spaces/TwinApexLayers`,
  `TwinApex`, `RationalColumnBridges`, `MadMarkers`, `MadMarkerTests`,
  `MadMarkerSpaces`, `SharedSequence`, `SharedSequenceNetworks`,
  `SharedSequenceStars`, `StaircaseRows`, `GenericIntervals` and
  `AllSequenceTipsCardinality` treat the examples for these results.
* `Cardinals/LocalDegrees`, `LocalKNetworks` and `Theorems/LocalToGlobal`
  bound the corresponding global invariants by the Lindelöf degree
  or the weak Lindelöf degree. `Theorems/LocalBaseCriteria` treats chart
  domains and partition topologies. `Cardinals/LocalTightness` reduces
  tightness bounds to neighbourhoods. `Theorems/LocalPowerRetracts` proves
  that the local conditions are global in countable powers.
* `Theorems/StrongFrechetUrysohn` and `FrechetAlpha` characterise the strong
  and strict Fréchet–Urysohn properties by sequence selection. `FrechetCompact`,
  `FrechetProductConverse` and `Operators/FrechetSelectionProducts` relate them
  to countable compactness, products and topological groups.
  `FrechetSequentialSets` supplies almost discrete examples.
* `Operators/DuplicateFrechetSelection` proves reflection and preservation
  by the Alexandroff duplicate. `Theorems/CompleteCoverMenger` deduces
  σ-compactness from Menger selection and a complete sequence of covers
  in a regular space.
* `Operators/FrechetOnePoint` describes first countability at infinity and
  transfers of sequence selection. `Theorems/CompactOuterCharacter`,
  `PointwiseTypeCriteria`, `CountableTypeAt` and `CompactCharacterCoherence`
  relate compact sets of countable outer character to countable type.
  `Spaces/DiscreteCantorFibres` separates countable type from first countability.

#### Types of compactness

* `Theorems/ClosureCovers` treats H-closed, quasi-H-closed and almost
  Lindelöf spaces. `FeebleCompactness`, `QuasiRegular`, `HClosedEmbeddings`,
  `AlmostLindelof` and `QuasiHClosedProducts` give the main implications
  and product laws. `FeebleLindelof` finds compact neighbourhoods inside
  Lindelöf ones in regular feebly compact spaces.
  See `Spaces/CantorTraceRefinement` for a non-Baire
  H-closed example and `Operators/HClosedEnvelope` for closed embeddings
  of Tychonoff spaces in H-closed spaces.
* `Theorems/CountableType*` and `Operators/CountableType*` treat products,
  sums, subspaces, extensions and indiscrete fibres.
  `Theorems/CompactCharacterDevelopments` and `CompactCharacterPSpace`
  treat developments and P-spaces. `Spaces/SplitArensFort` and
  `Spaces/UpperLexSegment` separate countable type, the k₁ condition
  and existence of a nonempty compactum of countable character.
* `Theorems/CountableProductCompactness` and `ClosureCoverShrinkings`
  treat compact boxes and closure covers. `Operators/HClosedEnvelopeLevels`,
  `HClosedEnvelopeCountableType` and `CofiniteRowCompactness` apply these
  ideas to extensions. `Theorems/CompactCharacterLocalBases` and
  `CompactCharacterSigmaBases` treat countable type via local bases.
  `Spaces/CantorTailFibres`, `UpperLexChain`, `UpperLexConnectedness`
  and `Operators/PrivateCocountableExtension*` give further examples.
* `Theorems/QuasiHClosedCutPoints` excludes cut-point spaces, and
  `Spaces/CantorTraceRemainder` describes the discrete complement and
  the failure of weak Volterra in the refined Cantor space.
* `Theorems/TotallyCountablyCompact*`, `Pracompactness*` and
  `PseudocompactSelectionsProducts` cover sequence and selection variants of
  compactness, including mixed products and arbitrary products of the
  sequential forms. `Spaces/SorgenfreyCountableType` treats all subspaces.
* `Theorems/CompactBounded*` treats compact sets meeting sequences of
  open sets and products with weakly compact-bounded spaces.
  `PracompactClosedSets` gives a finiteness criterion. `FortissimoRowsLocal`
  rules out Lindelöf neighbourhoods at the nonisolated point.
* `Theorems/AlsterCovers`, `ProductivelyLindelof` and `LindelofPowers` start
  the study of products, squares and countable powers with the Lindelöf property.
  `Operators/ProjectiveCocountable` and `Spaces/LinkedCompactRows` give examples.
* `Theorems/LindelofSigma` and its companion modules study networks
  modulo a compact cover. `CompactTraces/` bounds subsets meeting every
  compact set in a finite set (`Traces`) and applies this to the
  non-isolated points of nodec spaces (`NodecTraces`).
  `BasisMultiplicityCompact` and `BasisMultiplicityCharacter`
  handle compacta in spaces with point-countable bases. `StarCoverMultiplicity`
  and `Cardinals/StarMultiplicity` recover subcovers from star selections.
* `Theorems/CountableCompactIntersections` and `CountableCompactImages` treat
  spaces whose compact subsets are countable. Unique sequential limits then
  give coherence and well-filteredness, and compact generation gives
  sequentiality.
* `Theorems/CountableSpreadDeletions` derives the hereditary Lindelöf property
  from countable spread when countable sets are closed.
  `CountingContinuousMaps` embeds the open sets of a space into its continuous
  maps to a space that is not T₁, and shows that σ-relatively compact spaces with
  closed countable sets are countable.

#### Extensions and refinements

* `Theorems/SingletonSaturations` connects almost P-spaces with the
  interiors of singleton saturations. `Operators/CopiesDensity`,
  `CocountableDensity`, `VolterraCopies` and `VolterraCocountable` treat
  dense families of clopen copies and co-countable extensions.
* `Theorems/VolterraSpaces`, `LocalVolterra` and `VolterraInducing` study
  intersections of dense Gδ sets, almost P-spaces and the two Volterra
  properties. The `Operators/Volterra*` modules treat sums, products, powers,
  extensions, indiscrete fibres and the one-point compactification.
* `Operators/LindelofExtension*` adds a dispersion point.
  `Spaces/CocountableRows`, `FortissimoRows` and `FiniteCosingletonScott`
  contrast the Volterra properties with countability conditions.
  `Theorems/VolterraPairCriteria` relates resolvability to category.
  `Theorems/CountableVolterraTraces` shows that locally countable weakly
  Volterra T₁ spaces are irresolvable. `Spaces/IrresolvableRationalsVolterra`
  and `Spaces/CocountableBranchTree`, a resolvable P-space, are examples.
  `LocalPiBaseCriteria` and `StrongZeroDimensionalRetracts` treat local
  π-bases and extensions along retractions.
* `Theorems/IsolatedComplement*` gives covering and separation results
  for retractions with isolated complement. `Operators/DiscreteTailExtension*`
  applies these and computes six cardinal functions.
* `Operators/NowhereDenseRefinement*` treats the α-topology, and
  `Operators/CocountableRefinement*` studies the topology obtained by
  deleting countable sets from opens. `Spaces/InitialSegmentRows*`
  gives a countable topology with no dense set of isolated points.

* `Spaces/MarkedBaloghLines` gives a closed embedding of each Dowker space
  into a Dowker space of countable π-character and supplies a concrete example.
* `Operators/ClosedExtensionSingletons` separates the dense open image of a point
  from a nowhere dense closed image in the same space.
* `Spaces/OrdinalSequenceFringe` attaches convergent sequences at the limit
  ordinals below ω₁, giving a countably compact, locally countable Hausdorff
  space that is not cozero complemented. `Spaces/LongRayWithOpenTip` adds an
  open point to the closed long ray, giving a connected cozero complemented
  space that is not basically disconnected.

#### Open sets and star covers

* `Theorems/CellularSequences`, `RegularOpenFiniteness` and
  `FiniteCellularity*` characterize spaces with countably many regular
  open sets via irreducible components. `OpenFamilyCriteria` and
  `NoInfiniteDiscreteSubspace` connect these families to countability
  and separation. `OpenFamilySums` and `IrreducibleCoverProducts` cover
  their behaviour under sums and products.
* `Cardinals/CompactAtInfinity` and `AlgebrasAtInfinity` treat the effect of
  adjoining a point on weight, character, pseudocharacter, networks and
  families of opens. `CompactExamples` treats the rationals and Baire space.
  `OpenProducts` and `ProductAlgebras` bound the numbers of open, clopen
  and regular open sets in a product. For infinite powers see
  `Theorems/OpenFamilyPowers`.
* `Theorems/StarCovering` and the other `Star*` modules study point and
  family selections for open covers. `StarDiscreteClosures` constructs
  discrete families from a cover. `StarLocalFiniteness` bounds the size
  of locally finite families of nonempty open sets.
  `THalfClosedPoints` and `StarExtentClosures` use closed points and
  countable extent to select stars. `StarDiscreteExpansion` and
  `NormalStars` use separation by open sets and by continuous functions.
  `Spaces/PuncturedColumns` separates countable pracompactness from
  star-compactness even with countable extent and total separation.
  `Cardinals/StarDegrees`, `StarInequalities`,
  `StarMaps`, `StarProducts` and `StarRefinements` treat weak extent and
  star-Lindelöf degree. The `BasisMultiplicity` modules in `Theorems` and
  `Cardinals` compare pointwise and local bounds on layers of a basis.
* `Cardinals/BooleanAntichains` bounds the size of an infinite complete Boolean algebra.
  `Cardinals/TwoPowerBounds` applies it to the regular open sets.
* `Spaces/SharedCofiniteCore` and `CocountableThreeLevels` combine finite or
  countable point stars with a closed discrete set of size continuum.
  `Spaces/MarkedPartialCube` and `BinaryGraphTails` are first countable
  semi-Hausdorff spaces with more than continuum many points, one with the
  countable chain condition and one with a dense set of size continuum.
  `Spaces/OrdinalHeightFilter` is an ω-bounded Hausdorff space of size
  continuum whose weight is larger.

### Cross topologies

* `Spaces.CrossTopology` defines openness by coordinate sections.
  `CrossSymmetric` studies symmetrization. `CofiniteCrossCompact` gives the
  finite-line description of compact subsets, and `CofiniteCrosses` collects
  three [crosses of cofinite spaces](../content/families/cofinite-crosses/index.md)
  and their covering and convergence properties.

### Euler characteristic of finite aspherical spaces

`Slices/FiniteT0/AbelianEuler` proves the component count
`FiniteT0.AsphericalAbelianEulerFormula` for every finite T₀ space.
For an aspherical space with abelian fundamental groups the Euler
characteristic counts its simply connected components.

### Countable intersections and biconnected neighbourhoods

* `Theorems/CountableIntersections` proves the connected intersection theorem
  for countable downward directed families of closed sets in normal countably
  compact spaces. It also gives countable outer bases at closed Gδ sets.
* `Theorems/BiconnectedNeighbourhoods` shows that a nondegenerate Hausdorff
  biconnected space has no compact neighbourhoods. In the Urysohn case all
  but at most one point have closed totally disconnected neighbourhoods.

### Bridged sums

`Operators/BridgedSum/Main` attaches a closed interval to two spaces.
The attachment points are arbitrary. An absent summand leaves a free
endpoint. Swapping the summands reverses the interval. The operator
preserves and reflects connectedness, path connectedness, both local
variants and T₀, T₁ and Hausdorff separation. Its interval retract
rules out total disconnectedness, total separation and a clopen base.
`ArbitraryWedge` and `Separation` give the corresponding positive
transfers for wedges without closedness assumptions.

### The two-term S-unit equation

`Theorems/SUnit/Finiteness` proves the unit equation in a number field by
an auxiliary polynomial estimate and Northcott finiteness. The estimate
uses both expansions of a power series coefficient and a nonvanishing
determinant. `SInteger` supplies `UnitEquation.finite_sUnits` for ordered
pairs summing to one and `finite_sIntegers` for units with invertible
complement. `Transport` proves `finite_algebraic_units` for subrings
generated by finitely many algebraic elements, including the ring used
to bound equivalence classes of Bernoulli product measures.

### First-countable extensions

`Theorems/NyikosExtensions` relates compact and countably compact extensions
of first-countable spaces to CH, the bounding number and the splitting
number. `Regular` extends a space by countably based filters. `Tychonoff`
preserves enough continuous functions along the construction to separate
each point from every closed set missing it. `Rigid` gives the extensions
on which every continuous real-valued function is constant.

### Countably compact spaces under PFA

`Theorems/PfaCompactness` proves that the closure of any countable set in
a countably compact completely normal Hausdorff space is compact and
Fréchet–Urysohn under PFA. In particular the ambient space is sequentially
compact. The proof uses the library's Dow–Juhász selection theorem and open
colouring. It also gives C-closedness of compact Hausdorff spaces of
countable tightness under PFA. The latter means that every countably
compact subspace is closed.

`Spaces/NyikosOnePoint` applies a ZFC criterion for Fréchet–Urysohn
one-point compactifications to the diamond Dowker space of Nyikos. The
new point has character ℵ₁.

The modules in `Theorems/PfaCharacter` give dense countable character
for countably tight compact Hausdorff spaces in which the closure of
every countable set has weight below the covering number of the meagre
ideal. Under PFA the local weight bound can be dropped. A game on
finite chains of marked points produces a singleton Gδ in every nonempty
countably tight compact Hausdorff space. `Balogh` gives dense countable
character, sequentiality and sequential compactness in all universes.
`Applications` extends the consequences to k₃-spaces, compactly coherent
R₁ spaces and completely normal compacta.

### Selection principles

`Theorems/TsabanSelection` treats open and Borel cover classes,
critical cardinalities, continuous and Borel images, finite powers
and selection from large covers. The real-set constructions include
a Hurewicz subfield of size 𝔟. `Hulls` gives the Gδ hull criterion
and `BorelCounterexample` supplies an Fσδ superset of a Hurewicz
set with no intermediate σ-compact set.

### Successive orders of simple stars

* `Spaces/OdSpace` defines a stationary inverse system on the star
  with n + 1 arms. For n ≥ 2, its limit has arbitrarily small-fibre
  projections to that star, while every map to the star with n arms
  has a fibre of uniformly positive diameter. Every proper nondegenerate
  subcontinuum is an arc. `Theorems/OdExpansion` proves the obstruction
  on every subdivision, and `Theorems/GraphApproxDescent` pushes a star
  cover through a sufficiently late projection.
* `OpenProblems/Resolved/OdHierarchy` applies these results to the
  planar target models and the entire hierarchy.

### Widely connected spaces

* `Spaces/WidelyConnected/Complete` gives a Polish widely connected
  subspace of the binary odometer suspension. The deleted set is
  a countable union of closed endpoint graphs.
* `Spaces/WidelyConnected/Large` gives Tychonoff widely connected
  spaces of cardinality 2^κ for each infinite κ. Finite projections
  of a folded cube give a family of disjoint connected dense sets.
  A selection meeting every separating frontier provides the example.

### Moore's L-space and Filippov's sphere

* `Spaces/LSpaces/MooreRange` realises the L-space as an actual
  subspace of the product of ℵ₁ circles, with the countable chain condition.
* `Spaces/LSpaces/SphereProjection` collapses the boundary of the
  resolved disk and maps the result onto the two-sphere. `SphereChart`
  places the Luzin set on the two-sphere under CH, `SphereFibres`
  identifies the exceptional circles, and `SphereProperties`,
  `SphereSubsets` and `SphereCardinals` give the topology and exact
  cardinal invariants.
* `Theorems/LuzinResolution` resolves points on the axis of a triangular
  prism into intervals. `Spaces/LuzinResolution/InfiniteRank` chooses the
  sites from a Luzin set, and `Spaces/LuzinResolution/Example` collects the
  properties of the resulting space. `Spaces/LuzinResolution/Midpoint` keeps
  only the midpoint of each interval, and `Spaces/LuzinResolution/AxisExample`
  gives a rigid connected punctiform midpoint axis under CH.

### Ostaszewski’s perfectly normal space

`Spaces.OstaszewskiSpace` treats the locally countable space under diamond
before adding the point at infinity. It shows that a countable part of
any uncountable subset has closure containing a tail. A closed set is
either countable and compact or cocountable. The contrast between countable
π-weight and uncountable network weight is part of the calculation in
`Spaces.OstaszewskiCardinals`.
`Spaces.OstaszewskiUltranormal` separates disjoint closed sets by clopen sets.
`Spaces.OstaszewskiImages` shows that continuous real functions have countable
range and that a small diagonal excludes strong collectionwise normality.

The compact fan over this space appears in `Spaces.OstaszewskiFanExample`,
`Spaces.OstaszewskiFanProfile` and `Spaces.OstaszewskiFanConsequences`.
Under diamond the fan is contractible, completely normal and sequentially
compact, but fails sequentiality. The construction uses the compact fan
results in `Theorems.OstaszewskiFan`. Under PFA the obstruction from
`Theorems.OrdinalContractionLocal` precludes this combination.

### Universal hereditarily indecomposable continuum

`Spaces.UniversalHI.Space` constructs a compact connected metric space by
folding the Hilbert cube along a countable family of real-valued tests.
Intersecting subcontinua are nested, and every hereditarily indecomposable
metric continuum embeds by successively lifting a map into the cube.
`OpenProblems.Resolved.CookUniversal` proves TBE-OP-2086.

### A Baire Luzin Boolean group under CH

`Spaces/LuzinBoolean` constructs a dense subgroup of a Boolean cube
without nontrivial convergent sequences. `LuzinBooleanMatrix` assigns
rows and columns under CH. `LuzinBooleanPowers` and `LuzinBooleanBaire`
give hereditary Rothberger and Baire finite powers.
`Theorems/LuzinBooleanCountablePower` gives the countable product criterion.
`Spaces/LuzinBooleanHurewicz` applies a translate covering theorem to
rule out the Hurewicz property. `Spaces/LuzinBooleanProfile` applies
`Theorems/DenseCubeSeparation`, `DenseCubeMonotone` and `DenseCubeDifferences`
to obtain three further obstructions from the embedding into the cube.

### Clopen refinements of Luzin sets under CH

`Theorems/BooleanTrace` topologises a set by traces of ultrafilters and lifts
Rothberger selection across coordinate slices and diagonals.
`Theorems/BooleanLuzin` applies this to open sets of a Baire space, with generic
sequences for the finite powers. `Spaces/BooleanLuzin` gives the crowded Baire
extremally disconnected example and its product obstruction.

### A split Luzin subgroup under CH

`Spaces/SplitLuzin` splits the points of an additive Luzin subgroup, using
`Theorems/SplitLuzin`. `Symmetry` gives homogeneity, `RealFunctions` treats F-space
subspaces, `Square` finds an uncountable discrete set in the square and `Powers`
treats projectively Hurewicz subspaces of finite powers.

### Rigid clopen refinements of Baire space

`Theorems/RigidTraces` first treats nodec spaces: `Hereditary` (countable
extent), `Perfection` (closed sets are Gδ under ccc) and `Pytkeev`.
`Meeting`, `Shells` and `Ultrafilter` build ultrafilters at points of Baire
space with prescribed shells. `Codes` and `Diagonal` choose them so that no
countable record matches two points, `Rigidity` deduces rigidity on every
dense set and `Basic` the nodec property.
`Strategy`, `Game` and `Projection` characterise the strongly Choquet traces
by category, and `Choquet` the strongly Choquet subspaces of nodec spaces.
`Luzin` and `Meagre` classify small subspaces of nodec spaces. `Category`,
`Perfect`, `Normal` and `Patches` treat Borel sets, normal subspaces and open
pieces of the refinement of all of Baire space, which
`Spaces/RigidTraces/Full` presents as a space.
`Partition` splits Baire space into continuum many countable dense classes
and `Countable` refines each. `Transport` compares open pieces of sums,
`Overlap` characterises common open pieces by symmetric differences and
`Swap` characterises rigid sums. `Sums` passes local properties to
topological sums. `Spaces/RigidTraces/Total` treats the sum of all the
classes and proves that sums of countable T₁ spaces are σ-closed-discrete.
`Spaces/RigidTraces/Residual` adds classes to the branches with infinitely
many zeros, giving strongly Choquet dense subspaces, and `Family` shows that
there are 2^𝔠 of them with no common open pieces and a rigid sum.

### Clopen refinements of group orbits

`Theorems/ShiftOrbit` first matches countable open sets of crowded homogeneous
zero-dimensional spaces piece by piece: `Marked`, `Step` and `Glue` give the
construction, `Extension` prescribes images of closed discrete sets and `Copies`
treats open subsets, countable sums and nodec spaces.
`Action` defines free dense orbits of mixing actions on Baire space,
`Direction` and `Lift` transport one shell ultrafilter along the orbit, and
`Topology` and `Profile` give the properties of the resulting refinement.
`Generic`, `Simultaneous` and `Tuples` find starting points with prescribed
dense sets and tuples. `Shell` and `Images` recover the ultrafilter from
subspaces and maps, `Selection` and `Family` choose a sequence of 2^𝔠 separated
refinements, and `Maximal` puts them on any countably infinite group.
`Spaces/ShiftOrbit` is the example on the integers. `Polynomials`, `Graphs`,
`Arithmetic` and `Progressions` give the density of polynomial tuples and its
consequences for polynomial maps, integer arithmetic and translations.

### Clopen refinements of Boolean subgroups of Baire space

`Theorems/NodecOrbit` uses coordinatewise exclusive or on Baire space (`Boolean`).
`Codes` and `Shift` choose pairs outside a meagre set with a prescribed code, or
related by the left shift. `Stage` and `Recursion` build a Luzin subgroup under CH
whose square is coded onto Baire space. `Direction` translates one shell
ultrafilter to all points and proves that dense sets have nodec refinements,
`Action` treats homogeneity for subgroups, and `Luzin` and `Profile` give the
properties of the refinements of dense Luzin sets. `Shell` and `Graph` find closed
discrete tail relations in products of two refinements.
`Pairs`, `Selection` and `Extent` map every nonempty open part of such a product
onto Baire space, derive failures of selection, and find uncountable closed
discrete sets there. `Spaces/NodecOrbit` applies all this to the Luzin subgroup.

### Split refinements of a Luzin subgroup of the real line

- `Theorems/SplitLuzin` builds under CH a dense additive Luzin subgroup of ℝ that is
  ω-Rothberger (`Words`, `Small`, `Generated`, `Subgroup`). `Topology` splits every point of
  a set of reals into two copies with one-sided neighbourhoods modulo countable sets, and
  `Fibre` and `Projection` lift ω-selection through closed maps with finite fibres.
  `Shadows` and `Category` show that open sets fill their projected closures up to countable
  sets, and `Hereditary` deduces that every subspace is Rothberger. `Pairs`, `Compression`
  and `Consequences` decide small diagonals and separable compressions by counting doubled
  labels. `RegularOpen`, `Motions` and `Regular` show that semiregular and strongly locally
  homogeneous subspaces are countable.

### Nodec spaces and the existence of Luzin sets

`Theorems/NodecObstruction` assumes that there is no Luzin set. `Clopen` maps a
space with a countable clopen π-base to a Polish space to thin uncountable sets,
`Boundary` reduces any countable π-base to clopen sets by deleting boundaries, and
`Sparse` combines them. `Quotient` and `Small` show that nodec spaces of countable
π-weight and countable extent have countable Kolmogorov quotients, with cover
properties as consequences. `Dichotomy` characterises the existence of a Luzin set
by nodec spaces.

### Clopen refinements of Sierpiński sets under CH

`Theorems/BooleanSierpinski` topologises a set of finite outer measure by traces
of measurable sets, computes its closures and meagre sets, and proves Hurewicz
and category theorems for its powers. `Spaces/BooleanSierpinski` applies them to
a Sierpiński set avoiding null tuples. The space is Baire and extremally
disconnected, every subspace of every finite power is Hurewicz, and every power
with at least two coordinates is meagre.

### Powers of the density refinement of a Sierpiński set

`Theorems/DensityPowers` lifts open families to a measure refinement of the
line and proves hereditary Hurewicz selection and hereditary separability for
finite powers. `Spaces/DensityPowers` applies this to the density refinement of
a Sierpiński set under CH, whose countable power is hereditarily Lindelöf and
hereditarily separable.

### Ultrafilter rows and a refinement of the Cantor set

`Theorems/UltrafilterRows` studies topologies given by countably many
ultrafilter limits at each point, with criteria for separation, countable
extent and shrinking from closures under a coordinate map.
`Spaces/UltrafilterRows` assigns simultaneous limits on the Cantor set and
gives a separable locally countable space that is shrinking exactly under CH.

### Accumulation at every label and ultrafilter topologies

`Theorems/SpreadClosure` collects tools for labellings under which every
infinite set accumulates at each label. `Selection` labels compact extremally
disconnected spaces of size two to the continuum with as many labels as points,
and `Small` passes to small subspaces, which are anticompact. `Tails`,
`Pullback` and `Seed` find disjoint countably closed sets with a common adherent
point in every Hausdorff space containing βℕ and keep them in subspaces of size
continuum. `Base` combines these in a dense subspace of the absolute of the
Cantor space. `Ultra` and `Support` treat the topology given by one ultrafilter
at each point, the case of constant rows in `Theorems/UltrafilterRows`.
`Unbounded` excludes finite covering dimension by families of closed sets,
`LocalWeight` bounds the weight of locally countable spaces, and
`IsolatedActions` bounds the π-weight of R₀ spaces with countably many
homeomorphisms and dense isolated points. `Character` finds a finite open
neighbourhood of any compact set of countable character in an anticompact space.
`PiBase` and `LayeredPi` carry countable local π-bases through layering and
countable modification. `Cofinal`, `Closure` and `Cellularity` then compute
density, closures of open sets and the countable chain condition.

`Spaces/SpreadClosure` refines `Base` by ultrafilters of lower rank. `Ranks`
encodes requests, ranks and colours in the labels, `Assignment` defines the
topology and proves scatteredness and local countability, and `Accumulation`
proves countable compactness and closedness of the colour classes. `Rows` shows
that these classes exclude normality and finite covering dimension, and
`RankedValues` collects the remaining properties.
`DenseExtension` extends maps and self-homeomorphisms from dense subspaces of
extremally disconnected spaces. `Mates`, `Moves`, `Retain` and `RigidGround` use
it to choose a rigid dense subspace of the absolute of the Cantor space in which
infinite sets accumulate at every finite set of reals, and `FixedValues` has its
properties. `Tags` layers that space by its labels and takes the countable
modification. `Projection` and `Patches` find continuum many disjoint dense Gδ
sets, `Multiplicity` excludes finite covering dimension, `Lindelof` excludes
Lindelöf neighbourhoods, `Reflect` transfers rigidity through maps to regular
spaces, and `CoverValues` collects the resulting properties.

### Graphs with dense colours over P-spaces

`Theorems/ColourGraph` modifies Boolean tests along a well order so that
nowhere dense sets acquire clopen neighbourhoods while every colour stays
dense. It proves complete normality, Baire and clopen separation theorems
for graphs over P-spaces. `Spaces/ColourGraph` applies them to a colouring
by the unit interval. The graph is completely normal and totally separated,
its countable subsets are closed, and its endpoint fibres have no clopen
separator. It is also hereditarily paracompact, with every subspace a D-space
in the sense of van Douwen, but it is not strongly paracompact. Its covering
dimension is one, by a bound for completely normal unions of two ultraparacompact
subspaces. It is completely Baire and strongly Choquet, and every open set has a
dense cozero subset. Its weight and all local π-characters are 2^𝔠, while its
cellularity, extent and network weight are 𝔠. It is not monotonically normal.
`Factor` factors continuous maps locally through the colours, `Horizontal`
describes the clopen sets, and `Recover` recovers the base and the colour
space from the graph. `Invariant` and `OpenEndpoints` show that open maps
preserve the endpoint fibres, so the graph does not have open orbits.

### Subspaces of measure refinements and the interval

`Theorems/MeasureInterval` studies the refinement of a set of finite outer
measure from `Theorems/BooleanSierpinski`. For a measurable set the Borel sets,
the sets with the property of Baire, the Lebesgue measurable sets and the
strongly Choquet subspaces coincide. Normal subspaces contain no Borel set of
positive measure. It also computes the cardinal functions and proves that dense
Lindelöf subspaces exist exactly when a Sierpiński set does.
`Spaces/MeasureInterval` applies this to the open unit interval.

### Star-compact spaces of good ultrafilters

`Theorems/StarUltrafilters` maps a star-compact Tychonoff space with all
countable sets closed openly onto each nonempty compact Hausdorff space.
`Finite` separates a good ultrafilter from countably many others, `Sum`
treats sums on disjoint supports and `Regular` supplies a regular good
ultrafilter on each infinite set. `Bounds`, `Columns` and `Windows` build
the coordinates, and `Points`, `Evaluation` and `Separation` the space.
`Projection`, `Cellularity`, `Dense`, `Disjoint` and `Criterion` prove the
star-compactness criterion. `Restriction` and `Star` apply it.
`Cylinders`, `Support` and `Dependence` show that maps on dense subspaces of
K × 2^J depend on few coordinates. `Extension` extends them when small
projections are full, `Compactification` identifies the Stone–Čech
compactification, and `ZeroSets` and `Reflection` treat strong
zero-dimensionality. `Size` computes the size of the space and of its
nonempty intersections of few open sets, and `Invariants` prescribes the
compact factor of the Stone–Čech compactification together with these sizes.
`Colours`, `Blocks`, `Partition` and `Resolution` split the space into dense
star-compact subspaces with the same Stone–Čech compactification.
`Rectangles` and `WeakCover` prove weak Lindelöfness of sets with dense
vertical sections.
`Spaces/StarUltrafilters/Example` takes the one-point compactification of a
discrete space of size ℵ₁ as compact image, giving uncountable cellularity.
`ExampleInvariants` gives its Stone–Čech compactification, strong
zero-dimensionality and the size of its nonempty Gδ sets. `ExamplePartition`
gives the partition, `FortCover` weak Lindelöfness, and `LargeFort` the bounds
on size and density and a nonempty Gδ set with empty interior.
`CozeroImages` and `CozeroProjection` in `Theorems/StarUltrafilters` project
cozero sets along compact factors and under full small projections. `FortTests`
and `FortCozero` in `Spaces/StarUltrafilters` use them to refute cozero
complementation, and refute the F-space property through the open projection.

### Rows of bridges between real charts

`Theorems/LineBridges` joins consecutive marked points of a Hausdorff space by
new points whose neighbourhoods use one half of each real chart. `Rows` and
`Topology` build the space, and `Window`, `Charts` and `Remainder` give interval
charts at the new points, second countability and the closed discrete
complement. `Edges`, `Graph`, `Start` and `Walk` recover the rows from the pairs
of points without disjoint neighbourhoods. `Constant` shows that a dense row
makes every map to a Hausdorff space constant, `Rigid` bounds the homeomorphism
group by the set of rows, and `Extension` gives rigid strongly connected
extensions. `CompactOpen` shows that a dense row makes the compact-open
homeomorphism group discrete. `Pattern` takes translates of one dense sequence
in the real line as rows. `Move` extends translations to open embeddings, and
`Acts` and `Period` identify the homeomorphisms with the periods of the set of
offsets. `Actions` treats rigidity, fixed points and subgroups of offsets, and
`Order` shows that the group has no torsion.
`Straight` and `Paths` join points by injective paths when some bridge jumps
down across any two coordinates. `Turn`, `Lift`, `Direction`, `Sign` and `Arc`
show that an injective path has one direction and that no arc joins a bridge to
its first mark. `Retain` and `Tail` keep strong connectedness in subspaces
containing a dense tail of a row, hence after finite deletions. `Pieces`,
`Growth`, `Local`, `Calculation` and `Invariants` compute the homotopy and
homology of the space when the old part is contractible. `Compact` treats local
compactness, local metrizability and compact boundedness. `Avoid` characterises
the Hausdorff subspaces, and `Ray` completes an open ray with two limits to a path.
`Colours` splits a closed discrete set meeting every open closure infinitely often,
`ColourCover` and `Dimension` use it to rule out finite covering dimension, and
`DenseCharts` and `Meta` apply it to a dense row of bridges and rule out countable
metacompactness. Two modules there are general: `Baire` shows that Baire spaces
with every closed set Gδ are quasi-regular, and `Symmetric` finds symmetric
neighbourhood bases in symmetrizable Fréchet–Urysohn spaces that are locally
Hausdorff or finite-dimensional.

`TwoSided` describes an open cover by a path connected root and simply connected
pieces, each meeting the root in two simply connected sides. `Primitive` and
`Glue` extend groupoid representations over the pieces, `Change` and `Unique`
prove uniqueness on loops, and `Routes` and `Product` deduce that each piece adds
a free generator to the fundamental group. `Splitting` and `First` apply this to
rows of bridges over any path connected Hausdorff space, in the fundamental group
and first homology. `InfiniteRank` and `Consequences` derive the failure of finite
generation and of vanishing Euler characteristic.

`Feeble` shows that adding bridges preserves and reflects feeble compactness.
`Dispersion` moves countable dispersion sets across countable remainders, and
`DispersionDimension` deduces countable dimension in Lindelöf, locally compact,
locally metrizable spaces.

`Separation` proves that bridges over a Hausdorff space give a semi-Hausdorff
space, and `Closures` refutes superconnectedness and the anti-Urysohn property.
`Vertices` and `Images` show that a nonconstant map from a space with a dense row
walks along a single target row and covers a tail of it. `Retracts` deduces that
proper retracts are singletons when every row is dense, and `Returns` that such
maps preserve bounds on the gaps between visits to neighbourhoods.

`Theorems/RealChartPunctures` deletes a closed discrete set of points with real
charts, leaving a path connected subspace. `Detour` and `Adjust` move a map from
a compact Hausdorff space off one point, `Replace` moves it off all of them
relative to a closed set, and `Reflect` deduces injectivity on homotopy groups and semilocal
simple connectivity of the subspace.

`Spaces/LineBridges` gives two examples whose rows are translates of the
rationals. `Jumps` and `Enumeration` enumerate the rationals with large downward
jumps, and `Offsets` takes rational multiples of √2 as offsets. `Examples`
defines a rigid line with a fixed-point-free open self-embedding and a periodic
line. `Rational` identifies the homeomorphism group of the periodic line with the
additive rationals and finds dense orbits, and `Profile` treats the compact-open
topology, torsion, fixed points and the fundamental groups of both lines.
`Tour` and `CirclePairs` enumerate a dense set of marks on the circles of the
Hawaiian earring so that no two circles are joined twice, `Earring` adds the
bridges, and `EarringProfile` proves the local properties. `Hub`, `Arms`,
`Branch`, `Remote` and `Tracks` route paths through the common point inside
Hausdorff subspaces, and `EarringArcs` deduces arc connectedness. `SmallLoops`
shows that adding bridges to a path connected Hausdorff space is injective on
homotopy groups, so the bridged earring is not semilocally simply connected.
`EarringGroup` computes its fundamental group and first homology relative to
those of the earring. `EarringRegular` refutes semiregularity, and `EarringStars`
finds a countable dispersion set and refutes strong star-compactness.
`EarringSeparation` refutes the anti-Urysohn property, and `EarringCentre` shows
that every nonconstant continuous selfmap fixes the common point of the circles.

### Mapping tori with cofinite height

`Theorems/CofiniteTorus` replaces the interval in a mapping torus by an
infinite cofinite space with two marked points. `Basic` builds the closed
finite-to-one quotient. `Proper` transfers paracompactness along proper maps
whose fibres are covered by a compact family of self-maps, `Character` treats
countable character and nowhere local compactness, and `Transfers` applies
both to the torus. `Projection` factors Hausdorff-valued maps on sets with
dense vertical sections, and `Invariant` describes and extends such maps on the
torus. `Compact` tests compactness by the projection and the slices and collects
the basic properties. `Obstruction` and `Saturated` characterise the paracompact
subspaces with densely many full sections, and `Deletions` treats finite and
compact deletions. `Strip` studies the open set of unmarked heights, showing
failures of local connectedness and semiregularity.

`Spaces/CofiniteTorus` treats the torus of halving on the rationals with
countable height. `Half` shows that Hausdorff-valued maps are constant and treats
finite deletions, `Rational` finds the compact deletions preserving
paracompactness, `Puncture` deletes the vertex at zero, and `Example` collects
the failures of local connectedness and semiregularity.

### Local developments and Gδ sets in submetacompact spaces

`Theorems/LocalDevelopments` combines local structure over submetacompact
spaces. `LocalDevelopment` treats developments, `FibreTests` tests Gδ sets
over a submetacompact base, `LocalGDelta` treats closed sets and diagonals,
`Discrete` treats σ-discrete decompositions, and `LocalCompact` applies
the closed set criterion to hereditarily Lindelöf spaces.

### Prescribed thresholds for powers of a Lindelöf group

`Spaces.PengWuPowers.Threshold` gives, for each positive n, a subgroup
of the real product on ω₁. Its positive powers through n are L-spaces.
Every higher finite power fails Lindelöfness, normality and metacompactness.
`PengWuPowers.exists_group` states the existence theorem using only the
ambient product and standard separation and covering properties.
The powers embed in the Σ-product of real lines, so are Fréchet–Urysohn.
Their density, network weight and weight are all ℵ₁ for positive exponents,
and every point-finite family of nonempty open sets is countable.

### Cofinality spectra

`Theorems.CofinalitySpectrum` proves the cofinality spectrum theorem
for the reduct of a cofinality spectrum problem to its distinguished
orders, word trees, projections, lengths and evaluations. The
`Language.ESTT` hypotheses use first-order formulas with parameters
on these sorts. `spectrum_empty` rules out all cuts whose cofinality
sum is below the treetop cardinal. `interpolation` fills arbitrary
separated pairs of sets of size less than that cardinal. The proof
uses product codes for quadruples and does not require a particular
order on the product. The proof of 𝔭 = 𝔱 below is separate.

### A regular space omitting ℵ₂

`Spaces.OmittingAlephTwo.Omission` constructs a regular T₁ space larger
than ℵ₂ where every uncountable closed subset has full cardinality.
The proof uses βℕ when sufficiently large and a space of ranked
branches in the remaining case. `OpenProblems.Resolved.OmittingAlephTwo`
gives the requested conclusion of TBE-OP-3388.

### The pseudointersection and tower numbers

* `Axioms/PseudoIntersectionTower` proves the Malliaris–Shelah equality
  `CardinalCharacteristics.pseudoIntersectionNumber_eq_towerNumber`
  in ZFC. Its immediate corollaries give regularity of the pseudointersection
  number and the equivalence of the two continuum assumptions. The supporting
  modules work directly with finite sets indexed by the integers.
  `Thinning`, `Selection` and `Constraints` supply the recursion principles.
  `Words`, `Gap` and `Cofinality` construct and analyse a hypothetical gap.
  `Colouring`, `Freedom` and `Assignments` rule it out.

* `Axioms/Bell` proves that Martin’s axiom for σ-centred preorders at κ
  holds exactly when κ is below the pseudointersection number.
  `Bell/Branch` gives two diagonal selections, `Bell/Compatible` finds
  pairwise compatible conditions and `Bell/Suborder` constructs a small
  suborder reflecting the dense sets and centred cover.

### Ramsey sets and the Ellentuck topology

* `Spaces/Ellentuck/Ramsey` identifies the nowhere dense, meagre and
  Ramsey-null families of infinite subsets of ℕ, and characterizes the
  completely Ramsey sets by the Baire property. `Open` and `Fusion`
  provide the thinning arguments. `Silver` proves the result for analytic
  families in their usual topology. `Theorems/BaireSouslin` proves closure
  under the Souslin operation in arbitrary spaces, using the two local
  category results extracted into `Theorems/LocalMeagre`.

### Embedding ω-narrow P-groups

* `Theorems/OmegaNarrow/Obstruction` rules out embeddings of the group
  generated by a coherent family of integer functions into R-factorizable
  P-groups. `Group` and `Topology` prove ω-narrowness and the P-space
  property. `Factors` and `Branch` give the countable-range obstruction.

### Amenable path groups

* `Theorems/PathAmenability/Paths` gives an invariant mean on the path
  group of a compact group with bi-invariant metric and small Lipschitz arcs.
  `Orthogonal` applies the construction to the identity component of the
  orthogonal group of any finite-dimensional real inner product space.
  `OpenProblems/Resolved/PathAmenability` gives the case of SO(3).

### Locally compact group embeddings

* `Theorems/LCEmbedding` constructs a locally compact σ-compact
  permutation group for which every continuous homomorphism into a
  compactly generated locally compact Hausdorff group is trivial.
  Compactness controls the images of three-cycles uniformly. Conjugation
  by compact generators propagates the estimate to the whole target.

### Markov and Zariski topologies

* `Theorems/MarkovGrid` constructs a central extension with a set of
  involutions that is closed in every Hausdorff group topology and has
  the identity in its Zariski closure. `OpenProblems/Resolved/MarkovAlephOne`
  uses ω₁ columns to obtain such a group of cardinality ℵ₁.

### Finite extensions of partial isometries

* `Theorems/MetricExtension/Finite` proves Solecki's theorem for finite
  metric spaces of diameter at most one. All partial isometries extend
  within a single finite metric space with the same diameter bound.
  `Graph`, `Lift` and `Symmetry` construct covers of labelled graphs
  carrying the prescribed symmetries. `Shortcuts` excludes short walks
  undercutting an edge, and `PathMetric` constructs the bounded metric.

* `Theorems/UrysohnSphere/FixedPoint` proves Pestov’s fixed point statement
  for every discrete action of the isometry group of the Urysohn sphere on
  a nonempty compact metrizable space by homeomorphisms. `Continuity/Steinhaus`
  proves the exponent 32 estimate, `SmallAction` the action bound and
  `Ramsey` the approximation by concentration on finite powers.

* `Theorems/UrysohnSphere/Shift` constructs arbitrarily small isometries
  of any Urysohn sphere whose squares fix exactly one exchanged pair.
  This proves nondiscreteness in the uniform topology and disproves
  the local one-parameter subgroup assertion.

* `Theorems/GenericIsometry/Main` proves extreme amenability of the
  closed group generated by a generic isometry of the Urysohn universal
  space. Finite cyclic arrays yield dense open colouring tests, which
  force a common fixed point in every continuous compact Hausdorff
  action on a nonempty space. Every continuous homomorphism from the
  group to a compact Hausdorff group is then trivial.

### Partition topologies

* In `Theorems/`, `PartitionSingletons`, `PartitionLocal` and `PartitionActions`
  express the tests for a partition topology in terms of block sizes.
  `PartitionActionBounds`, `PartitionDispersion` and `PartitionPathOrbits`
  apply these tests to the discrete Kolmogorov quotient.
* `PartitionModels` and `PartitionUniform` construct mixed and homogeneous
  examples. `PartitionPatterns` prescribes their local properties and orbit
  counts, using the cardinal sequences of `PartitionLarge`. See the
  [full classification](../notes/partitions/README.md) for the replay.

### Full binary trees

* `Spaces.BinaryChevron` defines the chevron topology and a variant testing
  individual bits. `BinaryChevronCompact` proves compactness and sequential
  compactness for both. `BinaryChevronBranches` identifies the Cantor cube
  on the top level in the second topology and embeds the ultrafilter space of
  the natural numbers there. `BinaryChevronCantor` characterises density
  of the isolated points and constructs Cantor retractions.
  `BinaryChevronExamples` collects the six
  [examples](../content/families/binary-chevron/index.md).

### Initial chains and countable tightness

`Spaces.InitialChains` constructs a first countable nonseparable compact
Gδ space from the initial chains of the walk tree. A neighbourhood can
require a chain to reach a level or omit a node. `Spaces.CompactGDeltaTightness`
adjoins a point to the product of a nonseparable space with the cofinite
naturals. The new point has uncountable tightness, and the construction
preserves compactness, T₁ and the Gδ property.

### Towers of clopen sets

`Theorems.ClopenAvoidance` uses CH to build ω₁-sequences of clopen sets,
decreasing modulo finitely many coordinates, which avoid each countable subset
of a nonseparable zero-dimensional hereditarily Lindelöf space.
`Spaces.ClopenTowerPoint` uses such a tower to attach a point of uncountable
tightness to countably many copies of a compact space. The result is σ-compact
and perfectly normal. `OpenProblems.Resolved.CountableAvoidance` applies this
to the Suslin double arrow for TBE-OP-8609.

### Scott spaces of trees

* `Spaces.SupportScottTree` defines labels and nested supports.
  `Spaces.SupportScottCodes` proves compactness for finite observations, and
  `Spaces.SupportScottTopology` proves coherence and failure of well-filteredness.
  `Spaces.SupportScott` identifies the topology as the Scott topology of a dcpo
  and uses `Spaces.SupportScottProfiles` to vary compactness, second countability
  and the Baire property independently.

### Sobriety of Scott spaces

* `Theorems.CoherentLocalScottGrid` makes simultaneous choices from finite
  sets of representatives. `CoherentLocalScottBounds` obtains these sets in
  Scott spaces and proves that coherence gives infima of bounded decreasing
  sequences. Under this order hypothesis, `CoherentLocalScottBaire` constructs
  increasing sequences through open sets, and `CoherentLocalScottCompact`
  turns core compactness into local compactness. `CoherentLocalScottFamilies`
  and `CoherentLocalScottSobriety` construct a dense directed subset of each
  irreducible closed set. `OpenProblems.Resolved.CoherentScottProfiles` applies
  the results to TBE-OP-6118, 6119, 6166 and 6167.
* `Theorems.IrreducibleBaire` tests sobriety of a first-countable $d$-space
  on its irreducible closed subspaces. `Theorems.ScottClosedSubspace` shows
  that closed subspaces inherit the Scott topology of a dcpo.
  `OpenProblems.Resolved.FirstScottEquivalence` uses both results to show
  that TBE-OP-6121 and TBE-OP-6120 are equivalent.
* `Theorems.ScottBranching` selects a common lower bound while preserving
  countably many choices of successors. `Theorems.ScottDenseLower` gives
  a refinement lemma for lower sets and a compact selection lemma for
  subsets covering a principal ideal by upper cones.
* `Theorems.FirstCountableScottSobriety` proves the Baire property and
  sobriety for first-countable locally compact Scott dcpos. The supporting
  modules `FirstCountableScottPieces`, `FirstCountableScottWindows` and
  `FirstCountableScottAnchors` give the compact selection argument, and
  `FirstCountableScottTrees` makes compatible choices in successive dense
  open sets. `OpenProblems.Resolved.FirstCountableScottProfiles` rules out
  TBE-OP-6120, 6121, 6126 and 6127.
  `Theorems.FirstCountableScottOrder` restates sobriety using Mathlib's
  Scott topology on a partial order. For a sequence converging to every
  point, upper bounds of increasing sequences suffice to give a greatest
  point.
* `Theorems.FirstCountableScottSplitting` finds two separated successors
  in the same construction when every nonempty open set contains two
  disjoint nonempty open sets. `FirstCountableScottCantor` uses branch
  suprema to embed Cantor space inside a countable intersection of dense
  open sets.
* `Theorems.CompactAntichainSize` shows that an uncountable compact
  antichain in a first-countable space has size continuum and a relatively
  closed subset mapping onto Cantor space. Under the additional hypotheses
  of local compactness and the Scott topology of a dcpo,
  `ScottCantorAntichains` finds a Cantor copy in its closure and
  `ScottLocalAntichains` characterises the locally closed sets containing
  such antichains. `DisjointCantorCopies` and `ScottUniformAntichains`
  give a single sequence of disjoint Cantor antichains below the terms
  of a sequence whenever suitable antichains exist eventually in each
  nonempty open set.
* `Spaces.PowerNatScottAntichains` exhibits a bounded sequence converging
  to every point in the Scott powerset of the naturals. Each term dominates
  a compact Cantor antichain. Every nonempty open set eventually contains
  the entire antichain.
* `Spaces.HeHeight` proves that in He's locally compact Scott dcpo,
  the upper height rays give a countable π-base. A sequence converges to
  every point exactly when its heights tend to infinity. One can take
  pairwise incomparable maximal points.
* `Theorems.ScottSequenceConditions` describes the conditions on a sequence
  used in the [reduction of the sobriety problem](../notes/non-hausdorff-domain-study/first-countable-scott-sobriety.md).
  `Theorems.ScottUniversalSequence` constructs such a sequence in an
  irreducible locally compact Scott dcpo with a countable π-base and no
  greatest point. It uses the decreasing sequences of upper bounds in
  `ScottLowerBounds` and the countable tests in `ScottPrincipalIdeals`.
  `Theorems.ScottCompactAntichains` gives large compact antichains below
  all sufficiently late terms and proves sobriety when every bounded
  compact antichain has size strictly less than the continuum.
* `Spaces.ScottHeSequence` realises all the conditions in He's example.
  `Spaces.ScottTailModel` realises them in a first-countable locally
  compact $d$-space whose topology is strictly coarser than Scott.
  `Spaces.ScottBoundedSequence` combines `ScottPrefixMarkers` and
  `ScottSplitChains` to give a first-countable compact locally compact
  Scott dcpo satisfying the conditions when the greatest point alone
  may dominate infinitely many terms. The compact antichains in this
  example have size continuum and admit no countable order tests. Each
  contains a countable subset that fails to be a relative $G_\delta$ and
  a sequence converging to every point of the antichain.
  `Spaces.ScottLayerCantor` uses `Spaces.DoubleArrowCantor` to show that
  each antichain has no uncountable second-countable subspace.
* `Theorems.ScottSequenceProducts` transports these antichains along
  unbounded sequences with a common predecessor and upper bounds for
  finite subsets. `Spaces.SupportScottSequence` finds such a sequence
  in the second-countable Scott space of trees with nested supports.
  `Spaces.ScottSequenceExamples` proves sharpness for the full sequence
  conditions on dropping first countability, local compactness, the
  Scott topology or directed completeness individually.

### Finite approximation in Scott spaces

`Theorems.CompactBlockers` proves that a family of closed sets has a finite
transversal inside a compact set of cardinality less than the continuum, provided
every sequence from the family has a point of that compact set in infinitely many
terms.
`Theorems.SmallScott` applies it to principal lower sets, proving sobriety
for locally compact Scott dcpos of this size and more generally for
Scott dcpos with neighbourhood bases of upward closures of such compact sets.

### Marked Scott sums

* `Spaces.MarkedScottSums` brings together a support tower and a Smyth
  power space in the [sum with marked branches](../content/families/marked-scott-sums/index.md).
  `MarkedScottLindelof` builds countable subcovers from codes, while
  `MarkedScottDiagonal` gives a compact-set cover with no countable
  subfamily covering all pairs for an uncountable set of marks.

### Countable compact patches on the Cantor set

The modules of `Spaces/BoundaryGerms/` refine the Cantor topology by making one
countable compact set at each point open.

* `Reserve` chooses distinct points in the closures of countable sets, indexed
  by the countable ordinals. `Supports` defines the patches by recursion on the
  ordinal, and `Coherence` shows that they are closed and agree near common
  points.
* `Layer` defines the topology. `Capture` and `Accumulation` find continuum many
  accumulation points of a countable subset of any uncountable set, and
  `LayerProfile` collects the remaining properties.
* `Square` duplicates the points of a Cantor set on the edge of a square, and
  `SquareProfile` imports the modules on its properties. `Push` proves that it
  is contractible, `Exchange` finds a self-map without a fixed point, and
  `Size` treats extent and spread. `SquareCovers` proves countable
  metacompactness.
* `CountableDimension` and `InfiniteDimension` show that the enlarged square is
  countable-dimensional but not finite-dimensional. `Small` treats separability,
  cozero complements and dispersion sets, and `Rothberger` the Cantor sets in
  the square.
* `Distinct` shows that an embedded arc in the square meets each fibre at most
  once. `Interpolate` and `Arcs` join points with different projections by
  arcs, and `Loops` joins the two copies of a point by an injective path.
* `Cylinders`, `Marks` and `Shells` build a tree of marked points in countably
  many sets whose closures share a perfect set. `Common` finds continuum many
  common accumulation points of such sets in the refined topology.
  `Partitions` deduces ultranormality and countable paracompactness, and
  `Shrinking` shows that the shrinking property is equivalent to CH.
* `Levels` shows that the points of one rank form a discrete subspace, and
  `Hereditary` finds a separable nonnormal subspace in each uncountable closed
  subset. `Obstructions` proves that the space is neither σ-discrete nor a
  Δ-space, and `Rows` proves the same for the ultrafilter refinement of
  `Spaces/UltrafilterRows`.
* `Menger` shows that the refined Cantor set is not projectively Menger, and
  `RemainderProfile` imports the modules on its properties.

### Duplication in compact open patches

The modules of `Theorems/BoundaryGerms/` add a second copy of some points of a
Hausdorff space, along a continuous injection from a space covered by compact
open sets.

* `Attachment` defines the set and its charts. `Charts` gives the topology and
  shows that the projection is a local homeomorphism, and `Closed` shows that
  the extra points form a closed copy of the source.
* `Extent` and `Spread` treat countable extent and countable spread, `Models`
  local Euclidean models and `Reflection` the Hausdorff reflection.
* `Homotopy` and `Avoid` lift deformations that avoid the duplicated points.
  `Swap` lifts a self-map so that it exchanges two copies of a fixed point.
* `Paths` lifts paths with chosen endpoints, and `Subspaces` shows that points
  with equal projections are isolated in locally connected Hausdorff subspaces.
* `Finite`, `Hereditary`, `LiftSpread`, `DiscreteFibres` and `Second` treat
  finite-to-one open maps whose domain has all closed sets Gδ, lifting
  hereditary Lindelöfness, countable spread and extent, and second countability.
* `Punctures` changes a continuous surjection on countably many open fibres and
  derives an obstruction to the projective Menger property.
* `Tails` derives countable metacompactness from the closures of the images of
  decreasing closed sets, and `Remainder` applies this to a space covered by a
  countably compact subset and a continuous image. `DuplicateCovers` treats the
  enlarged space.
* `Near`, `Large` and `Kernel` localise the common closure condition of
  `Theorems/UltrafilterRows`, count common closure points over Polish
  coordinates and restrict to perfect closed sets. `Frontiers`, `Discrete` and
  `Sigma` derive that uncountable spaces with this condition are not
  σ-discrete, and `Delta` that they are not Δ-spaces.
* `Separable` applies Jones's lemma to large discrete sets in closures of
  countable sets.
* `Cozero` transfers cozero complementation between a space and a dense
  retract. `Chains` bounds covering dimension below by chains of closed sets
  under an open map, `Growth` and `Strata` build countable closed sets inside a
  dense set, and `FibreDimension` combines them to give infinite dimension.

### A hedgehog with branch-dependent neighbourhoods

The modules of `Spaces/BranchHedgehog/` take one arm for each finite word of
natural numbers and embed the hedgehog in a product of real lines.

* `Coordinates` and `Space` define the coordinates and the space. `Profile`
  imports the modules on its properties.
* `Cover` proves that it is cosmic and σ-compact, `Dilation` and `Local` that it
  is contractible and locally contractible, `Fixed` that it has the fixed-point
  property, and `Dispersion` that it has a countable dispersion set.
* `Failure` shows that it is not monotonically normal and `Tips` that it fails α₂.
* `ArmCharts` finds an open part of each nonempty subset inside one arm. `Choquet`
  and `Dimension` deduce that the hedgehog is strongly Choquet and
  countable-dimensional.
* `Meet` moves a point towards the common part of two arms. `Connector` deduces that
  two maps into the hedgehog are homotopic relative to the set where they agree, and
  that the hedgehog contracts to each point with that point fixed.
* `TipTails` follows the tips along each branch, and `Character` deduces that every
  outer base of a compact set containing the root has size continuum.
* `Shuffle` exchanges two arms and changes the heights on one of them.
  `Representatives` deduces that there are finitely many homeomorphism orbits, and
  `Group` that the homeomorphism group is neither abelian nor torsion and that every
  point has a nontrivial stabiliser.
* `FixedRoot` shows that every homeomorphism fixes the root, so that the hedgehog is
  not countable dense homogeneous. `Cuts` finds the cut points, and `ThreeOrbits`
  deduces that there are exactly three orbits.
* `Compression` squares the heights on one arm at a time and proves convergence to the
  identity in the compact-open topology. `Inversion` shows that the inverses do not
  converge, and `SelectionFailure` that the hedgehog is not k-Menger.
* `BinaryExits` treats the words which first leave a binary branch at their last digit.
  `CoverSize` uses them to find a k-cover all of whose k-subcovers have size continuum,
  so that the hedgehog is not k-Lindelöf.
* `ExchangeLimits` gives a criterion for exchanges of two arms to converge to the
  identity in the compact-open topology, and `LongSegments` finds long initial segments
  of arms near the root. `ExchangePairs` and `Cycles` apply them to two families of
  exchanges and to cycles of three arms. `Composition` deduces that composition and
  squaring of homeomorphisms are discontinuous, and that neither the homeomorphism group
  nor the space of self-maps is compactly generated.
* `MapTightness` computes the tightness of the compact-open spaces of maps to the real
  line and to the hedgehog itself, which is the continuum.
* `SmallHeights` compares neighbourhoods of the root with small heights on all arms, and
  `Reindexing` turns suitable involutions of the words into homeomorphisms.
  `EqualSlopes` finds a Cantor set of branches reading full heights, and `MarkedExits`
  compact sets of tips along them. `MovingTests`, `MovingSupport` and
  `ExchangeInjection` choose arms to exchange near the identity. `Involutions` deduces
  that the identity is a limit of involutions passing only finitely many of the compact
  tests, and `GroupTightness` that the homeomorphism group has tightness the continuum.
* `Branches` and `Filters` show that it is bisequential, and `Powers` deduces
  that its countable powers are strongly Fréchet–Urysohn and have α₃.

The modules of `Theorems/BranchHedgehog/` hold the general results.

* `Words` treats finite words and branches. `Choices` and `Criterion`
  characterise α₂ by convergent branches in trees of convergent sequences.
* `Bisequential` defines bisequential spaces and treats induced topologies and
  countable products. `Strong` and `Amalgamation` derive the strong
  Fréchet–Urysohn property and α₃.
* `Selection` chooses approximations in a monotonically normal space, and
  `Actions` finds contractible neighbourhoods from an action of the unit interval.
* `Outer` bounds outer bases of compact sets from below by families of sequences
  with no cluster points.
* `LargeCovers` bounds the size of k-subcovers from below by a compact space of
  sequences with no cluster points.
* `TightnessLower` and `TightnessUpper` bound the tightness of compact-open function
  spaces by the sizes of k-subcovers, and `TightnessLaw` combines the bounds. In
  particular the real-valued functions are countably tight exactly when the source is
  k-Lindelöf.
* `CompositionFamilies` shows that composition preserves continuity of families of maps
  over a compactly generated parameter space, for the compact-open topology.
* `ChoquetTrace` lifts strong Choquet strategies from subspaces, `ChoquetStarts`
  runs a new game from each turn, and `ChoquetGlue` combines them when every nonempty
  closed set has a nonempty relatively open part in a strongly Choquet subspace.
  `ChoquetPieces` applies this to fibres over scattered spaces and to an open set and
  its complement, `ChoquetBaire` to countable closed covers in completely Baire
  spaces, and `ChoquetLocal` to locally σ-compact spaces.

### Marked sums along an ultrafilter

The modules of `Theorems/SectionSum/` mark one point in each of countably many
copies of a space, and keep the open sets of the sum that contain the marks of
an ultrafilter set of rows.

* `Basic` defines the topology. `Compact` shows that countably compact sets
  meet finitely many rows if the ultrafilter is free, and that compactly
  generated spaces do not distinguish the new topology from the sum. `Closed`
  treats density, KC squares, strongly KC and punctiform spaces.
* `Images` shows that nonconstant continuous maps between marked sums detect
  the Rudin–Keisler order, and `Fixed` describes the continuous self-maps.
* `Marks` shows that the marks form a dense retract, and treats the fixed-point
  property, hemicompactness and countable dense homogeneity. `Networks` passes
  countable k-networks to compact-covering images.
* `Symmetry` lifts homeomorphisms of the sum that move finitely many rows, and
  `Tuples` uses them to match finite tuples of distinct points.
* `Dimension` covers a sum of compact zero-dimensional rows by zero-dimensional
  subspaces, and `Fan` shows that countable fan tightness fails when no mark is
  isolated in its row.
* `Spaces.SectionSumCantor` is the marked sum of Cantor spaces.
  `Spaces.SectionSumCompletion` adds its dimension, fan tightness and the first
  α-property.
* `Theorems.UltrafilterMotion` finds a member of an ultrafilter that a map
  without fixed points moves off itself. `Theorems.UltrafilterStationary`
  deduces that a map preserving an ultrafilter is the identity on a member.

### Ordinary and light condensation

Here condensation sends a space to its condensed set, in Mathlib's sense: the sheaf of continuous
maps from compact Hausdorff spaces (ordinary) or light profinite spaces (light). It is unrelated
to condensations in the sense of continuous bijections.

* `Operators/Kelleyfication` and `Operators/Sequentialisation` describe the
  topology detected by compact Hausdorff spaces and by convergent sequences,
  respectively. `SequentialisationKelleyfication` identifies both mixed
  composites with the sequentialisation.
* In `Theorems/Condensed/`, `Comparison` and `LightComparison` test
  isomorphisms induced by continuous maps. `LightSequence` gives the
  equivalent compact metrizable test. `Recovery` and `LightRecovery`
  identify the realisations and characterise isomorphism of the objects
  associated to two spaces. `TwoComparisons` deduces that isomorphic ordinary
  images of spaces have isomorphic light images.
* `FinerHausdorff` and `Marked` apply the comparison to changes of topology.
  `Examples/Fortissimo` compares Fortissimo with its discrete copy.
  `Examples/Markings` gives the dimension and fixed point possibilities for
  finite markings of two circles and the dimension range on Cantor space.
  Within each family all the marked spaces have isomorphic ordinary and light condensed sets.
* `Monomorphisms` and `SplitCharts` exclude a common monic factor with
  Hausdorff realisation for the two charts at a nonisolated point of a
  compactly generated space. For a point doubled in a T₁ space,
  `Theorems/CompactTests/DoubledPoint` proves local lifting through
  a compact Hausdorff cover of the test domain. `DoubledPointExamples`
  compares equalizers at a doubled sequence limit and a doubled ultrafilter.
* In `Theorems/CompactTests/`, `DiscreteKelleyfication` tests discreteness
  and `MarkedClassification` proves the dimension and fixed point formulas.
  `ProbeWeight` and `ProbeWeightExamples` study the minimum weight of a
  compact Hausdorff probe with infinite image. `IntervalCompactologies`
  distinguishes three compact families on the interval up to isomorphism
  by their admissible Cantor injections and paths.

#### Compactness and subobjects

* In `Theorems/Condensed/`, `Quasicompact` uses finite subcovers of jointly
  epimorphic families indexed in the universe of sections. `FiniteCovers`
  reduces this to a single epimorphism from a compact Hausdorff object.
  Categorical compactness means finite presentability for filtered diagrams
  in that same universe. `CompactRepresentables` proves it for compact
  Hausdorff spaces. `Separation` characterises quasiseparatedness of the
  ordinary condensed set by k₂-Hausdorffness.
* `Compactness` shows that on k₂-Hausdorff inputs either compactness test
  amounts to the Kelleyfication being compact Hausdorff. `Examples/Compactness`
  compares Cantor space, a one-mark coarsening, the one-point compactification
  of the rationals and Fortissimo. `Examples/Cofinite` rules out even
  quasicompactness for the cofinite naturals. The obstruction in
  `Theorems/CompactTests/CofiniteObstruction` builds a test from a sequence
  of disjoint relabellings of any proposed universal probe.
* `SubobjectColimit` characterises the ordinary colimit of the canonical
  diagram of quasicompact quasiseparated (qcqs) subobjects by the existence
  of a jointly epimorphic family of such pieces. The diagram exhibits a
  **filtered** colimit precisely for quasiseparated targets.
  `Examples/DoubledPoint` gives an ordinary colimit where the two covering
  charts have no common qcqs upper bound. Doubling a point of a compact
  Hausdorff space always gives a quasicompact object. By `DoubledPoint`, that
  object is categorically compact exactly when the point is isolated.
* That every qcqs condensed set comes from a compact Hausdorff space is not proved
  here in general. `Interval/Stages` proves it for subobjects of the interval sheaves.

#### Compactologies and opens

* In `Theorems/Condensed/Interval/`, `Sheaf` constructs the sheaf of admissible
  probes. `Stages` identifies its qcqs subobjects with the admissible compact
  sets. `Realisation` and `LightRealisation` show that the countable, nowhere
  dense and full families all realise the usual interval. Only the full
  family comes from a space. `LightMorphisms` shows that restriction to
  light tests preserves and reflects all maps between these sheaves.
  `Morphisms` describes those maps as the functions preserving admissible probes,
  and `Light` gives the small model of the restriction. `Interval/Compactness`
  and `Cofinality` show that quasicompactness and a countable cofinal family of
  stages each single out the full family. `Interval/Tests` characterises the
  other two families as the largest without Cantor injections or nonconstant paths.
* `PointSubobjects` takes all sections landing in a given subset of the
  points. `OpenSubobjects` and `OpenJoins` identify the probe-open subsets
  with opens of the realisation and prove that their subobjects preserve
  arbitrary joins and finite meets. `ClosedJoins` and `ReciprocalJoin` compare
  the join of the singletons at the positive reciprocals in the closed sets
  and in all subobjects. Only the former contains zero.

#### Probe weights

* In `Theorems/CompactTests/`, the `ProbeWeight` modules cover products,
  compactifications, quotients and the possible least weights of probes
  with infinite image (`ProbeWeightMaps`, `ProbeWeightProducts`,
  `ProbeWeightExtensions`, `ProbeWeightQuotients`, `ProbeWeightSpectrum`).
  `ProbeWeightSplitting` bounds every uncountable minimum below by the
  splitting number. `DiagonalWeight` instead tests for a nonclosed
  coincidence set, which exists exactly when the space is not k₂-Hausdorff
  (`DiagonalProducts`). `DiagonalDoubled` computes this test at a doubled
  point and `DiagonalExamples` compares the two minima. `DiagonalOrdinal`
  realises every infinite regular cardinal as this second minimum on a
  compact T₁ space while the first stays countable.
* `Theorems/Condensed/LightDiscrete` shows that the light condensed set of a
  space is discrete exactly when the space is T₁ without injective convergent
  sequences. `LightMinimum` identifies the least weight of an infinite
  compact Hausdorff space with discrete light image with the least
  uncountable first minimum attained on a Hausdorff target.
  In the base universe `OpenProblems/LightWeights` proves that this is the
  catalogue's `ncs` and that it lies between the splitting number and `gr`.

### Compact tests and homeomorphism actions

* `Spaces.OmegaOneEventualSuccessors` defines the topology on ω₁ whose
  nonempty open sets are the order-open sets containing a tail of the
  successors, and proves that its square is KC. `Spaces/SuccessorTails`
  continues this. `Compact` treats compact and countably compact subsets,
  `Properties` treats intersections of open sets and tightness, and `Tests`
  compares continuous maps into the space and its powers with those into the
  order topology. `Alpha` proves the first α-property for the space and its
  countable power, and `Cofinal` uses sets meeting every tail to prove that the
  space is Baire and locally Lindelöf but neither biconnected nor of countable
  spread. `Profile` collects these modules.
* `Operators.SumKThree` proves that the compact Hausdorff subspace test
  passes to closed subspaces and is preserved by disjoint sums.
  `Spaces.InjectiveMADTests` shows that the compactification of the
  injectively labelled family fails this test and is strategically Rothberger.
* `Spaces.RelabelledBlocks` and `Spaces.RelabelledTests` extend the
  compactness and compact Hausdorff subspace arguments to any injective
  labelling. `Spaces.RelabelledRegularOpen` rules out semiregularity in
  both compactifications. `Spaces.RankedBlocks` and
  `Spaces.RankedCompactification` put each label strictly above its
  block in rank, giving a scattered example of countable tightness.
* `Spaces.CompactCellColumns`, `CompactCellGames`, `CompactCellProperties`
  and `CompactCellClopens` develop the fan of labelled cells.
  `Theorems.CountableRemainders` treats single choices for finite
  subsets. The six `Spaces.BernsteinCell*` modules construct compact
  cells and a sequential KC fan with a winning strategy for finite
  choices from compact covers but no single selections.
* `Theorems.HausdorffKMenger.Selections` shows that on a Hausdorff
  k₁-space a winning strategy for finite choices does give one for
  single choices. The supporting modules turn finite game responses into closed relations
  on tuples, obtain local bounds on compact parameter spaces of
  countable π-weight, and give cofinal compact bounds for any countable
  family of intersection tests.
* `Theorems.FiniteLowerCore` relates the core compactness of a space to
  that of its finite lower Vietoris space. `Spaces.QueryCylinderWords`
  constructs a countable base space using closed subsets of the binary
  path space. `Spaces.QueryCylinder` uses these supports to rule out a
  compact neighbourhood in the finite lower Vietoris space.
* `Theorems.MarkedSheets` and `Theorems.MarkedSheetsGroup` describe the
  homeomorphisms of a rigid space times a discrete set. The extension over
  a common point at infinity is in `Theorems.MarkedSheetsExtension` and
  `Theorems.MarkedSheetsSpace`. `Spaces.MarkerTriple` applies it to four
  biconnected Polish spaces.
* `Operators.StrategicMenger` gives point-cover selections on countable
  unions of continuous images. The finite-response proof starts one
  strategy per turn, preserving the last-two-cover memory rule.
* `Theorems.CoherentLimitsExamples` imports the simultaneous-limit criteria,
  their local compactness and separation consequences, and applications
  to products and finite lower Vietoris spaces.
* `Spaces.MarkedCoarseningExamples` imports the marked topology, compact
  tests, dimension computation and classification on finite unions of
  circles. `Theorems.MarkedSheetsTransfer` handles dimension for finite
  families of rigid sheets.
* `Theorems.TargetSumsCylinder` imports the product theorems for selection
  games with prescribed information and the transfers to disjoint sums
  via upper Vietoris spaces.
* `Theorems.MixedPowersExamples` imports the construction prescribing the
  tightness spectrum of mixed products of Boolean groups, including a
  two-factor example and the antichain description.

The Lean codebase spans over **2.07 million lines** across two Lake packages — the canonical
`TopologyByExample` library (`lean/TopologyByExample/`, 2,291 files, ~1.82M lines) and the
isolated Tier-2 textbook package (`lean/Textbooks/`, 154 files, ~255k lines) — all verified
with zero `sorry` and only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **`Spaces/` (482 files, ~237k lines) & `Theorems/` (776 files, ~237k lines) & `Operators/` (11 files, ~10k lines):**
  Formalisations of 598 topological spaces (including 12 parameterised families), 133 properties,
  11 topological constructions, and 2,005 canonical theorems spanning separation, covering,
  compactness, connectedness, compact Hausdorff / Banach-space compacta, Polish spaces,
  non-Hausdorff / domain theory, and homeomorphism groups.
  At cardinality ℵ₁, `Theorems/CompactlyGeneratedAlephOne` and `Theorems/PseudoradialKC`
  prove pseudoradiality from two compactness tests. `Theorems/CountableBoxes`,
  `Theorems/SemiHausdorffOrbits` and `Theorems/OrbitCcc` bound the size or density
  of spaces with few homeomorphism orbits.
  `Theorems/PytkeevSubsequences` proves the Pytkeev property using subsequences.
  `Theorems/StabilizerEvaluation` studies homeomorphism groups by evaluating at a point.
  `Theorems/ArtinianCoversBase`, `ArtinianCovers`, `ArtinianFiniteness` and `ArtinianSize`
  use induced topologies and finite dense subsets to study covering properties and cardinality.
  `ArtinianActions`, `ArtinianActionsFibres` and `ArtinianChains` study orbits and indistinguishable
  points. `ArtinianConstructions` characterises the spaces by well-quasi-orders and proves
  the product and sum laws. `ArtinianExtensions` and `ArtinianFibres` treat finite extensions
  and indiscrete fibres.
  `ArtinianOrdinal` identifies the scattered hereditarily connected spaces and
  `ArtinianSplits` exchanges branches in a completely normal space.
  `ArtinianPaths` joins injective paths in P-spaces and `ArtinianInjective` characterises
  local injective path connectedness. `ArtinianHomotopy` studies weakly contractible
  components of normal P-spaces and extremally disconnected quasi-sober spaces.
  `ArtinianIdeals` obtains a finite ultraconnected cover. `ArtinianDimension`
  and `ArtinianTorsion` use this cover to study fundamental groups.
  `ArtinianDimensionEuler` computes the first Betti number in the aspherical case
  with vanishing Euler characteristic.
  `ArtinianModel`, `ArtinianModelShrink` and `ArtinianModelTests` construct a finite
  T₀ retract detected by compact Hausdorff domains. `ArtinianModelHomology` and
  `ArtinianModelPi` compare homology and homotopy groups. `ArtinianAlgebra`,
  `ArtinianAlgebraRetraction` and `ArtinianAlgebraFixed` apply the comparisons to
  covering dimension, H-spaces and fixed points.
  `ArtinianOrdinalModels` constructs lower set topologies of prescribed size.
  `Spaces/LowerOrdinals` applies it to the successor of the continuum, and
  `Spaces/LowerOmegaTail` puts a decreasing sequence below the countable ordinals.
  `ArtinianOrdinalTails` controls the sizes of their closed sets.
  `ArtinianProductActions`, `ArtinianProductCovers` and `ArtinianProductFixed`
  transport automorphisms, separation, covering dimension and fixed points
  to products with chains. `ArtinianProductFocal` gives continuous choices of
  fixed points in pointed d-spaces. `ArtinianProductSeparation` and
  `ArtinianProductUniform` treat hyperconnected and indiscrete factors and
  an obstruction to complete normality. `ArtinianStem` and `ArtinianStemProduct`
  use an initial chain to recognise the factors.
  `ArtinianEnds`, `ArtinianEndCovers`, `ArtinianEndCoherence`,
  `ArtinianEndActions` and `ArtinianEndModels` control separation, covers and
  symmetry groups of ordinal sums. `ArtinianEndGrid` constructs the ordinal
  grid and `ArtinianEndSplit` treats sums of unequal cardinalities.
  `ArtinianSplitEnd` computes separation, dimension and fixed point
  obstructions for an upper summand with two components.
  `ArtinianClosedProduct` treats collectionwise Hausdorffness and
  dimension at most one in Alexandrov products.
  `ArtinianProductClosed` and `ArtinianProductDimension` give tests for
  separation and bounds on covering dimension. `ArtinianPoles` characterises
  fixed points in the two-pole extension.
  `ArtinianCyclicOrder` realises rotations as order automorphisms.
  `ArtinianLevels`, `ArtinianLevelActions`, `ArtinianLevelGroups` and
  `ArtinianLevelModels` build countable ordinal sums with prescribed
  homeomorphism groups. `ArtinianActionEquiv` transports the group
  properties and `ArtinianLineActions` treats products that preserve
  vertical lines.
  `ArtinianAttachment`, `ArtinianAttachmentActions`, `ArtinianAttachmentCovers`,
  `ArtinianAttachmentCuts`, `ArtinianAttachmentDimension`,
  `ArtinianAttachmentSeparation` and `ArtinianAttachmentModels` attach
  chains at specified points, controlling the closed points, cut points,
  symmetry groups and covering properties.
  `ArtinianAttachmentFixed`, `ArtinianAttachmentPointed`,
  `ArtinianAttachmentAgreement`, `ArtinianAttachmentMarks` and
  `ArtinianAttachmentProduct` identify the homotopy and fixed point
  invariants and give simultaneous choices of marks on products.
  `ArtinianBranches`, `ArtinianBranchActions`, `ArtinianBranchCovers`,
  `ArtinianBranchCuts`, `ArtinianBranchPointed`, `ArtinianBranchDimension`
  and `ArtinianBranchSeparation` attach branches without closed points.
  `ArtinianBranchProduct` and `ArtinianBranchChoice` apply this construction
  to products, with a choice of pseudonormality.
  `ArtinianInitialChains`, `ArtinianInitialChainsProduct` and
  `ArtinianParallelActions` identify the vertical lines of a product using
  the initial chains at all minimal points and describe its symmetries.
  `ArtinianIntervals`, `ArtinianIntervalsActions`, `ArtinianIntervalsCovers`,
  `ArtinianIntervalsCoherence` and `ArtinianIntervalsModels` give two copies
  of the intervals of an ordinal with a free action of the two-element group.
  `ArtinianMinChains`, `ArtinianMinActions` and `ArtinianMinIntervals`
  lengthen the initial chains of these examples while retaining the action.
  `ArtinianMinCuts`, `ArtinianMinNormal` and `ArtinianMinSuppression` use this
  operation to remove isolated cuts and compare complete normality.
  `ArtinianNormalEnds` puts a finite space below an infinite well-order.
  `ArtinianMinProducts` separates product factors by an obstruction
  to retractions.
  `ArtinianMinSums`, `ArtinianMinLevels` and `ArtinianMinRotations`
  add infinite groups with a fixed-point-free element. `ArtinianMinMarks`,
  `ArtinianMinDimension`, `ArtinianMinTerminals`, `ArtinianMinBranches` and
  `ArtinianMinChoices` attach chains to several minima of a vertical line.
  `ArtinianForkArms`, `ArtinianForkCuts`, `ArtinianForkTests` and
  `ArtinianForkProducts` introduce pairs of inseparable closed points
  without losing the dimension bound. `ArtinianForkDisconnected` treats
  disconnected finite factors and tests the dimension in the presence
  of a generic point.
  `ArtinianSumActions` distinguishes summands by their closed points.
  `ArtinianSumCore` and `ArtinianSumDimension` vary a contractible summand
  and the dimension of a rigid space. `ArtinianDoubles` computes properties
  of the sum of two copies. `ArtinianSumLines`, `ArtinianMixedEuler`,
  `ArtinianMarkedSums` and `ArtinianMarkedBalanced` distinguish summands
  and control Euler cancellation.
  `ArtinianInvariantPiece` and `ArtinianInvariantFixed` give fixed points
  using an invariant component of an infinite abelian action.
  `ArtinianCofinalFixed` treats cofinal invariant classes and groups of
  countable size. `UltraconnectedCovers` gives a cover dichotomy under
  complete normality. `ArtinianGenericCut` forces fixed points from
  a cut in a compact T₀ space of dimension at most one with a generic point.
  `ArtinianGenericRoot`, `ArtinianGenericDimension`, `ArtinianGenericFixed`,
  `ArtinianGenericActions`, `ArtinianGenericArms`, `ArtinianGenericModels`
  and `ArtinianArmRetract` analyse two arms above a finite space.
  `ArtinianCrown`, `ArtinianCrownActions`, `ArtinianCrownCovers`,
  `ArtinianCrownPointed`, `ArtinianCrownTests`, `ArtinianCrownModels`,
  `ArtinianCrownPrefix` and `ArtinianCrownIntervals` pair isolated and
  closed points to build compact incoherent spaces.
  `ArtinianFiniteSymmetry` treats transpositions in finite forests and stars.
  `ArtinianMovingClosed` produces a closed discrete kernel from two
  closed points in a common orbit. `ArtinianClopenPairs` gives a
  compactness criterion from closed points that cannot be separated.
  `ArtinianOrbitIdeals` and `ArtinianOrbitPair` rule out a fixed-point-free
  action by studying a pair of ultraconnected open sets.
  `ArtinianClosedTriple`, `ArtinianTripleControl`, `ArtinianTripleMarks`,
  `ArtinianTripleFinite` and `ArtinianTripleLarge` retain two closed
  points with a common generisation while enlarging a third fibre.
  `ArtinianTwinCovers`, `ArtinianTwinActions`, `ArtinianTwinDimension`,
  `ArtinianTwinMotion`, `ArtinianTwinModels` and `ArtinianSuppressMotion`
  interchange branches with a choice of cut points. `ArtinianSoloActions`,
  `ArtinianSoloMotion` and `ArtinianSoloModels` confine the action to
  one branch.
  `ArtinianFiniteUnitHidden`, `ArtinianFiniteUnitVertical`,
  `ArtinianFiniteUnitBranchSites`, `ArtinianFiniteUnitBranchMarks`,
  `ArtinianFiniteUnitBranchMasks`, `ArtinianFiniteUnitBranchProduct` and
  `ArtinianFiniteUnitBranchModels` vary the isolated fibres and attach
  unbounded chains at moving closed points.
  `ArtinianComponentOrdinals`, `ArtinianOrdinalSymmetry`,
  `ArtinianEqualComponents` and `ArtinianForestCovers` identify components
  with lower ordinals in the completely normal extremally disconnected
  case and restrict their cofinalities and symmetries.
  `ArtinianOrdinalCopies` and `ArtinianSumBlocks` realise sums of
  different ordinal types with prescribed multiplicities.
  `ArtinianFreePoles`, `ArtinianFreePoleBody`, `ArtinianFreePoleArms`
  and `ArtinianFreePoleModels` exchange two infinite branches over
  a finite rigid space. `Slices/FiniteT0/ArtinianFreePoleSource`
  gives the finite inputs.
  `ArtinianEraseClosed`, `ArtinianEraseLarge` and `ArtinianEraseTwins`
  remove closed marks while controlling cuts and pseudonormality.
  `ArtinianFiniteUnitPoint`, `ArtinianFiniteUnitEndpoints` and
  `ArtinianFiniteUnitEndpointModels` keep one closed point.
  `ArtinianFiniteUnitMiddleFixed`, `ArtinianFiniteUnitGrowing` and
  `ArtinianFiniteUnitMiddleLarge` retain one point that is neither
  isolated nor closed.
  `ArtinianMarkedTails`, `ArtinianMarkedTailTag`, `ArtinianMarkedTailSites`,
  `ArtinianMarkedTailActions`, `ArtinianMarkedTailCovers`,
  `ArtinianMarkedTailDimension`, `ArtinianMarkedTailSeparation`,
  `ArtinianMarkedTailMotion` and `ArtinianMarkedTailModels` attach
  upper chains to selected closed points. `Slices/FiniteT0/ArtinianMarkedRetained`
  also treats the choices used for exact Euler cancellation.
  `ArtinianFiniteUnitCuts`, `ArtinianFiniteUnitDoor` and `ArtinianFiniteUnitAlmost`
  restrict cut points and the symmetries of door and almost discrete spaces.
  `ArtinianFiniteUnitMovingCut` shows when commutativity forces a fixed
  point in the absence of isolated or closed points.
  `ArtinianFiniteUnitSuspension` computes fundamental groups for two poles
  above a finite space. `Slices/FiniteT0/ArtinianFiniteUnitPoleCore`
  characterises contractibility of the extension via the finite core.
  `ArtinianFiniteUnitBounded`, `ArtinianFiniteUnitExceptional`,
  `ArtinianFiniteUnitForest`, `ArtinianFiniteUnitForestKernel` and
  `ArtinianFiniteUnitPartition` use stabilizers and closed points to restrict
  D-spaces, H-spaces and completely normal semiregular spaces.
  `ArtinianFiniteUnitMovingMinima` treats moving closed points when
  no isolated points are present.
  `ArtinianEndpointFixed` and `ArtinianMarkedNormalFixed` force fixed
  points using complete normality, a generic point or a noncompact
  normal component. `ArtinianHyperPseudo` restricts countable closed
  sets in hyperconnected pseudonormal spaces. `ArtinianPowerIntervals`
  constructs Toronto chains between the continuum and its power set.
  `ArtinianCountableFixed` uses least upper bounds of sequences to
  obtain the homeomorphism fixed-point property under countable
  compactness, coherence and rational acyclicity in the T₀ case.
  `ArtinianFence`, `ArtinianFenceFamily` and `ArtinianDeformation` construct finite
  homotopy models relative to prescribed finite sets. `ArtinianOrderRetract` applies
  this to finite retracts of well-partial-orders and their duals.
  `ArtinianPartitionRetract` joins retractions across a partition into one part
  of each kind. `ArtinianOrderExamples` compares the integer and rational chains,
  and `ArtinianPoleModel` illustrates the need to enlarge a set of marks.
  `ArtinianIsolatedUnit`,
  `ArtinianDeformationUnit` and `ArtinianHomotopyAgreement` apply these models
  to H-spaces, contractions and dimension. `ArtinianMarkedDeformation` lifts
  the relative homotopy with all marked points through the Kolmogorov quotient.
  `ArtinianInflation`, `ArtinianInflationSize`, `ArtinianInflationPoints`,
  `ArtinianInflationSeparation`, `ArtinianInflationActions` and
  `ArtinianInflationChange` allow arbitrary indiscrete fibres over a T₀ space.
  `ArtinianFiniteUnitFibreActions`, `ArtinianFiniteUnitFibreTorsion` and
  `ArtinianFiniteUnitFibreGroups` characterise commutativity, trivial stabilizers,
  torsion and small groups in terms of the size-preserving action on the quotient.
  `ArtinianMarked` and `ArtinianMarkedModels` prescribe the singleton fibres.
  `ArtinianMarkedMore`, `ArtinianMarkedMoreModels`, `ArtinianMarkedMoreClosed`
  and `ArtinianMarkedMoreEnds` treat disconnected quotients and choices
  involving all isolated or all closed points.
  `ArtinianMarkedInfinite`, `ArtinianMarkedInfiniteThree`,
  `ArtinianMarkedInfiniteSize` and `ArtinianMarkedInfiniteModels`
  allow three sizes of fibre on an infinite quotient.
  `ArtinianMarkedLayers`, `ArtinianMarkedLayersModels`, `ArtinianMarkedBounded`,
  `ArtinianMarkedBoundedSize` and `ArtinianMarkedBoundedModels` control the
  isolated and closed points and the effect of bounded finite fibres.
  `ArtinianMarkedSparse`, `ArtinianMarkedSparseSize`, `ArtinianMarkedSparseOrbit`,
  `ArtinianMarkedSparseModels` and `ArtinianMarkedSparseDouble` arrange a finite
  set of exceptional fibres over infinite quotients with finite group.
  `ArtinianMarkedPeriodic` compares periodicity and finiteness across
  nearly constant fibre assignments. `ArtinianMarkedCommuting`,
  `ArtinianMarkedCommutingSet`, `ArtinianMarkedCommutingModels` and
  `ArtinianMarkedCommutingProduct` arrange doubletons invariant under all
  size-preserving homeomorphisms of a quotient with abelian group.
  `ArtinianMarkedCutBase`, `ArtinianMarkedCutAttachment` and
  `ArtinianMarkedCutControl` locate the cut points of attachments and
  describe which fibres retain them. `ArtinianMarkedCapLength` and
  `ArtinianMarkedCaps` add a finite chain below every closed point.
  `ArtinianIsolatedSpurs` makes an isolated cut beside each closed
  point. `ArtinianDoubledEnds` allows these cuts to survive doubling
  all closed points. `ArtinianMarkedSingle`, `ArtinianMarkedSingleFork`
  and `ArtinianMarkedSingleTerminal` give a single doubleton on a
  rigid quotient. `ArtinianMarkedDistinguished`,
  `ArtinianMarkedDistinguishedGeneric`, `ArtinianMarkedDistinguishedCuts`
  and `ArtinianMarkedDistinguishedSum` locate the closed point to double.
  `ArtinianMarkedFiniteGroup`, `ArtinianMarkedMixed` and
  `ArtinianMarkedLift` treat finite groups on quotients and invariant
  subsums in spaces with different types of fibre.
  `ArtinianLowerMotion` controls exchanges in ordered sums and
  `ArtinianMovingGrowth` uses finite fibres of unbounded size over an
  infinite chain. `ArtinianThickGeneric` enlarges the fibres over a
  space with a generic point. `ArtinianFiniteUnitFanTop` and
  `ArtinianFiniteUnitFan` give finite spaces with moving closed points,
  while `ArtinianFiniteUnitCone` varies the isolated fibres with all
  closed points retained. `ArtinianMovingClosedCuts` retains closed
  cuts while removing all isolated marks.
  `ArtinianTipProduct`, `ArtinianTipMaps` and `ArtinianTipHomotopy`
  replace each nonclosed point by a copy of a finite space.
  `ArtinianTipMotion`, `ArtinianTipSections`, `ArtinianTipStems`,
  `ArtinianTipOverlap`, `ArtinianTipSplit` and `ArtinianTipTests`
  calculate the action. `ArtinianTipProperties`, `ArtinianTipCrowns`
  and `ArtinianTipModels` apply this to the paired extensions.
  `ArtinianFiniteUnitVaried` and `ArtinianFiniteUnitVariedFrames`
  distinguish three fibre sizes. `ArtinianFiniteUnitAnchor` protects
  a single closed point, and `ArtinianFiniteUnitPartitionContinuum`
  gives the continuum threshold for homogeneity of partition spaces
  with local injective paths and no isolated points.
  `ArtinianMarkedQuotients` separates summands using their Kolmogorov
  quotients. `ArtinianMarkedVertical` chooses singleton fibres by the
  action on a second factor. `ArtinianFiniteUnitPoleExceptional` doubles
  one distinguished point of a rigid space.
  `ArtinianFiniteUnitFrame` and `ArtinianFiniteUnitFrameModels` prescribe fibres
  over selected points of finite rigid quotients.
  `ArtinianFiniteUnitMotion` treats an action without fixed points on the
  marked subset of a finite quotient.
  `ArtinianMarkedMotion`, `ArtinianMarkedMotionProduct`,
  `ArtinianMarkedMotionControl`, `ArtinianMarkedMotionExtension`,
  `ArtinianMarkedMotionCap` and `ArtinianMarkedMotionModels` transport
  such actions to infinite quotients. `ArtinianMarkedMotionComponents`,
  `ArtinianMarkedSupport` and `ArtinianMarkedSupportDouble` control the
  fixed points in products and ordinal sums.
  `ArtinianMarkedMotionBranch`, `ArtinianMarkedMotionBranches`,
  `ArtinianMarkedMotionTerminal`, `ArtinianMarkedMotionFork` and
  `ArtinianMarkedMotionArms` extend the markings to branches and terminal arms.
  `ArtinianOrdinalFibres`, `ArtinianOrdinalFibresPoints` and `ArtinianOrdinalFibresSize`
  describe the hereditarily connected case by ordinals with indiscrete fibres.
  `ArtinianOrdinalFibresActions` and `ArtinianOrdinalFibresGroups` compute the
  automorphisms of these spaces. `ArtinianOrdinalFibresModels` gives existence for
  prescribed fibre cardinalities. `IndiscretePointActions` characterises commutativity
  for the indiscrete double and studies point stabilizers. `IndiscreteHomotopy`
  compares spaces with homeomorphic Kolmogorov quotients, and `IndiscretePowerBounds`
  treats cardinal bounds for products, sums and replacements of a point.
  `ArtinianOrdinalFibresExceptions` and `ArtinianOrdinalFibresFinite` give
  explicit size patterns. `ArtinianOrdinalFibresCardinals` treats Toronto spaces
  in cardinal intervals. `ArtinianOrdinalFibresStabilizers` and `ArtinianStabilizers`
  study the effect of exceptional indistinguishability classes on separation and
  dimension. `ArtinianDimensionRational` and `ArtinianUnitEuler`
  study rational acyclicity and the Euler characteristic. `ArtinianUnitFixed`
  constructs finite retracts in the compact coherent T₀ case.
  `ArtinianCompactControl` arranges agreement on pointed contractions and fixed
  points. `ArtinianFiniteUnitComponents` studies clopen components of spaces
  admitting a free orbit and a fixed-point-free homeomorphism.
  `Spaces/SingleBeat` gives an eight-point contractible space where one point
  cannot be fixed during a contraction. `Slices/FiniteT0/ArtinianFiniteUnitExtensions`
  refines the finite classification by cut points and actions of point stabilizers.
  In the same directory `ArtinianFiniteUnitDoubles`, `ArtinianFiniteUnitColumns`,
  `ArtinianFiniteUnitProducts` and `ArtinianFiniteUnitMarkers` extend the examples
  using doubles and products with finite orders.
  `ArtinianFiniteUnitCycle`, `ArtinianFiniteUnitLeaves`, `ArtinianFiniteUnitControl`,
  `ArtinianFiniteUnitPairs` and `ArtinianFiniteUnitSum` vary these actions on
  connected and disconnected spaces.
  `ArtinianFiniteUnitColours` and `ArtinianFiniteUnitDiagonal` implement prescribed
  actions, and `ArtinianFiniteUnitAsphericalSum` controls the Euler characteristic
  of sums of aspherical examples.
  `ArtinianFiniteUnitPointed`, `ArtinianFiniteUnitSeeds`, `ArtinianFiniteUnitRigidSeed`
  and `ArtinianFiniteUnitModels` vary pointed contractions independently of the action.
  `ArtinianFiniteUnitMaps`, `ArtinianFiniteUnitPunctures` and `ArtinianFiniteUnitCodes`
  verify explicit orders with prescribed group actions, cut points, the door
  property and the four-point bound alongside the 32 finite coordinates.
  `ArtinianFiniteUnitFrameProduct` gives rigid products with short branches
  for use as quotients.
  `ArtinianFiniteUnitFrameLower`, `ArtinianFiniteUnitFrameBranch`,
  `ArtinianFiniteUnitFrameSites`, `ArtinianFiniteUnitFrameExistence` and
  `ArtinianFiniteUnitFrameFinish` prepare such quotients with prescribed
  isolated and closed points for fibre markings.
  `ArtinianFiniteUnitMotionBase`, `ArtinianFiniteUnitMotionTests`,
  `ArtinianFiniteUnitMotionProduct` and `ArtinianFiniteUnitMotionLeaves`
  prepare finite quotients with moving marks. `ArtinianFiniteUnitMotionFork`,
  `ArtinianFiniteUnitMotionForkModels`, `ArtinianFiniteUnitMotionCanopy`,
  `ArtinianFiniteUnitMotionCanopyModels`, `ArtinianFiniteUnitMotionArms`,
  `ArtinianFiniteUnitMotionArmModels` and `ArtinianFiniteUnitMotionLinks`
  realise combinations of the
  cut point, stabilizer and separation conditions.
  `ArtinianFiniteUnitMaskActions`, `ArtinianFiniteUnitMaskTests` and
  `ArtinianFiniteUnitMasks` check explicit orders with marked subsets
  and actions for finite spaces that need not be T₀.
  `ArtinianFiniteUnitLargeMask` and `ArtinianFiniteUnitLargeMaskTests`
  test infinite fibres on these orders. `ArtinianFiniteUnitVariedLayout`,
  `ArtinianFiniteUnitVariedModels` and `ArtinianFiniteUnitVariedCertificates`
  adapt moving marks to a choice of three sizes.
  `ArtinianFiniteUnitAnchorSum`, `ArtinianFiniteUnitAnchorGeometry`
  and `ArtinianFiniteUnitAnchorCertificates` prepare the distinguished
  summand for disconnected spaces. `ArtinianTipSource` supplies the
  equators for thickening the paired extensions.
  `ArtinianFiniteUnitPoleEuler`, `ArtinianFiniteUnitPoleAcyclic`,
  `ArtinianFiniteUnitPoleRigid`, `ArtinianFiniteUnitPoleSource` and
  `ArtinianFiniteUnitPoleData` prepare rigid equators and two poles with
  prescribed homological invariants. `ArtinianFiniteUnitPoleMotion`,
  `ArtinianFiniteUnitPoleBody`, `ArtinianFiniteUnitPoleModels`,
  `ArtinianFiniteUnitPoleSums`, `ArtinianFiniteUnitPoleOmissions`,
  `ArtinianFiniteUnitPolePair` and `ArtinianFiniteUnitPoleFinish`
  use them with moving or distinguished fibres.
  `ArtinianContractions` and `ArtinianLongChains` give criteria for pointed contractions.
  `ArtinianFiniteUnit` proves the existence of homotopy units for contractible
  spaces with finitely many opens. `ArtinianFiniteUnitBeat` characterises pointed
  contractions by beat point deletions in finite T₀ spaces. `ArtinianUnit`
  shows that connected Artinian H-spaces are weakly contractible.
  `ArtinianQuotient` proves invariance results under the Kolmogorov quotient.
  `PseudonormalClosedPoints` and `ArtinianHSpace` use clopen neighbourhoods to obtain focal points and homotopy units.
  `Theorems/AlphaSelection` treats products, open extensions and two examples.
  `Theorems/CozeroProducts` and `Theorems/FiniteSumMarker` supply product laws for the
  finite-sum count.
  `Theorems/MarkedEuler` adjusts the Euler characteristic while preserving the
  fixed point property for homeomorphisms on a distinguished component.
  `Theorems/EulerSuppliers` computes the positive corrections for sums without
  isolated points and sums without an H-space structure.
  For the homeomorphism group study, see the independent modules
  `Theorems/ClopenCompression` (compact-open inversion),
  `Theorems/CountableActions`, `Theorems/LocalActions` and `Theorems/LocalActionsSwaps`
  (strong local homogeneity), `Theorems/RigidMetricBouquet` and `Spaces/RigidSquareBouquet`
  (a nonseparable rigid metric space), `Spaces/RefinedTreeApex` (a countable rigid
  non-Hausdorff space), and `Spaces/CountableActionsPlane` and
  `Spaces/CountableActionsCyclic` (two countably infinite group examples),
  `Theorems/RigidGapOrbit` and `Spaces/RigidGap{Arms,Compact,Uniform,Double}`
  (compact invariant sets and repeated rigid squares),
  `Theorems/RigidGapCentre`, `Spaces/RigidGapFinite{,Metric,Compact}` and
  `Spaces/RigidGapTorsion` (finite actions and metric examples),
  `Spaces/CayleyNetwork` through `Spaces/CayleyExamples` (metrizable and weak topologies on labelled networks),
  `Spaces/CayleyCompact*` (compact networks with prescribed countable action),
  `Spaces/CayleyProfinite*` (profinite actions on compact networks),
  `Spaces/ParallelSquares*` (independent finite permutations on metric networks),
  `Spaces/Layered*` (independent shifts and compact-open operations),
  `Spaces/CantorFan*` (cones and suspensions on large Cantor cubes),
  `Spaces/CirclePowerCylinder` (noncompact group examples),
  `Spaces/UpperRationalRay` (supported order automorphisms),
  `Spaces/CountableActionsTree*` (local actions and fixed points on branching rays),
  `Spaces/CofinalRows` (cofinal tails of discrete rows),
  `Spaces/UniformSpikes*` (metric hedgehogs, suspensions and their products),
  `Spaces/CountableActionsSpi*` (compact tests on a hedgehog),
  `Theorems/LocalActionsCharts` and `Spaces/SpherePowerProducts` (local motions on products),
  `Theorems/CountableActionsThick` and `Spaces/CayleyThickExamples`
  (large rigid attachments preserving the full action),
  `Theorems/LocalActionsGroup*` (compact separators and complete metrizability),
  `Spaces/CountableActionsConeTips` (fixed and interchangeable cone points),
  `Spaces/RisingTori`, `Theorems/LocalActions{Compact,Motion}Sums` (clopen orbit sums),
  `Theorems/CountableActions{Cofinite,Escape}` (iterated cofinite extensions),
  `Theorems/CountableActionsRigidProduct` and `Spaces/OppositeOrdinalProduct`
  (products preserving the action on one factor),
  `Spaces/CountableActionsShift` (the integer action on a chain of rigid squares),
  `Spaces/CountableActionsIntervals` (the induced rational order action),
  `Spaces/CountableActionsAffine` (a noncommutative regular action),
  `Theorems/CountableActionsProduct` (hyperconnected factors),
  `Theorems/CountableActionsReflection` (compact-open topology on factors),
  `Theorems/CountableActionsSplit` (splitting product homeomorphisms),
  `Theorems/CountableActionsNoetherian` (products with a Noetherian factor),
  `Theorems/CountableActionsSierpinski` (Sierpiński partitions and product actions),
  `Theorems/CountableActionsLines` (Noetherian planes and interchange of axes),
  `Theorems/CountableActionsPoint` (cofinite extensions),
  `Theorems/LocalActionsLongRay` and `Theorems/LocalActionsConnectedFibre`
  (long rational rays and the component action),
  `Theorems/LocalActionsPiWeight` (local motions in hyperconnected spaces),
  `Theorems/HomeomorphismQuestions` (two reductions for local homogeneity),
  `Theorems/LocalActions{Dense,Frontier}` and `Spaces/SaturatedRationalGrid`
  (compact-open control via connected sets),
  `Theorems/LocalActionsOrder` and `Theorems/LocalActionsMetric` (point swaps and cut points),
  `Theorems/InseparablePoint` and `Spaces/InseparablePointExamples` (constant Hausdorff images),
  `Theorems/ContinuumPowerCDH`, `Theorems/ProductOpenComponents`,
  `Spaces/LargeCirclePower` and `Spaces/RisingRealPowers` (large products and sums),
  `Operators/CofinitePointEscape` (failure of continuity of composition),
  `Spaces/CWStarShift` (an infinite cyclic action on the spokes),
  and `Theorems/DoubleReflections` (properties of a component of a product).
  Study coverage is computed externally from these and other checked claims.
- **`Slices/` (164 files, ~762k lines):** Machine-checked sparse classification certificates and
  complete decision procedures backing the *Topology by Example* monographs — Volume 1
  (*Separation, Connectedness, and Covering*: 30 properties, complete at 1,448 ZFC + 19
  conditional), Volume 2 (*Compact Hausdorff Spaces*: 28 properties under `CompactSpace` + `T2Space`,
  462/598 witnessed and conditional exclusions for the other 136 across the library), and the WIP monographs (*Non-Hausdorff
  Topology and Domain Theory*, *Polish Spaces*, *Homeomorphism Groups*, *Other Properties*),
  alongside the six foundational studies `S1`–`S6`.
- **`Forcing/` and `Axioms/`** The countable
  transitive model (CTM) forcing and combinatorial set-theory library backing
  Volume 5, *Set-Theoretic Universes for Topology*. See the
  [guide to the forcing library](TopologyByExample/Forcing/README.md). `Forcing/Cichon/` proves Cichoń's
  maximum without large cardinals (`Cichon.maximum_nine`). `Forcing/UniverseSpectrum/Rows/Table.lean` has the
  single list `profiles` of the 101 assignments to thirteen topological properties of a universe which occur, and
  the theorem `UniverseProfile.realised_iff`, that a profile is realised if and only if it is in the list. The
  combinations with further properties are counted outside Lean, by
  `uv run python -m topology_by_example.universes`. The [forcing experiments](../notes/forcing/topological-models/handoff.md)
  describe the shared ground, iteration and preservation interfaces used for the
  [101-profile matrix](../notes/forcing/topological-models/matrix.md). Constructs 15 flagship models of ZFC (including
  Gödel's $L \models \diamondsuit_{\mathrm{stat}}$, the Souslin-preserving $\sigma$-centred NSV
  model, the Laver model, and Baumgartner's full $\mathsf{PFA}$ model from a supercompact
  cardinal), proves syntactic ZFC independence for 19 core axioms, and certifies the
  joint-consistency regimes in `content/consistency.yaml`. The discovery tool extends the
  basic 257/330 matrix with the two-column principle in Model 2. It has 258/345
  verified entries across 23 columns.
- **`Cardinals/`** covers topological cardinal functions under
  the $\aleph_0$-floor convention, their ZFC Hasse web, the exponential inequalities of Pospíšil,
  Arhangel'skiĭ, and Hajnal–Juhász, tropical operator laws, and the Classic Six classification
  (174 ZFC witnesses, 677 gap witnesses under $\aleph_\omega \le \mathfrak{c}$, and 677 strict
  ZFC-independence pairs). `CompactNumbers` separates compact covers of points from
  cofinal families of compact sets. `CoverDegrees`, `CoverPowers`, `CoverDegreeProducts`
  and `MixedCoverProducts` relate the ω- and k-Lindelöf degrees to finite powers,
  sums, products and compact covers. `KNetworkWeight` and `KNetworkMaps` compare
  k-networks to networks and bases and give the corresponding map and product laws.
  `NetworkPowers` and `CoverRetractions` handle powers and coordinate projections.
  `DenseIsolatedPoints` bounds spread by extent and cellularity in nodec
  $T_D$ spaces, and π-weight and π-character when the isolated points are dense.
  `WeakCoverDegrees`, `LocallyFiniteDegrees`, `WeakCoverMaps` and
  `WeakCoverProducts` bound the weak and almost Lindelöf degrees via
  cellularity, paracompactness, bases and networks, and compute their
  behaviour under sums, projections and products with quasi-H-closed factors.
  `OpenSetCount`, `OpenAlgebras`, `CompactOpenCounts` and `RegularOpenMaps`
  count open, regular open and clopen sets. `TwoPowerBounds` relates
  these functions to density, network weight and the continuum.
- **`OpenProblems/` (669 files, ~183k lines):** Formalised Lean 4 statements for 4,830 open
  problems in pure topology across 10 domains, plus `OpenProblems/Resolved/` holding the
  kernel-verified resolutions (reusable results live in `Theorems/Consolidated/`) (discovered automatically via `lakefile.toml` globs).
- **Catalogue verification** uses [fixed readers of the compiled library](../docs/verification.md).
- **`lean/Textbooks/` (separate Lake package, `docs/textbook-imports.md`):** Consolidated
  zero-`sorry` formalisations of Engelking's *General Topology* (Chapters 1–8, 87 files, 8,636
  declarations) and Halbeisen's *Combinatorial Set Theory* (Chapters 1–29, 67 files, 3,318
  declarations).

### Earlier foundational studies (`S1`–`S6`)

The slice S1 (first countable, second countable, separable, Lindelöf, metrizable, Hausdorff) is
settled in Lean with no hypotheses, in `TopologyByExample/Slices/S1/Complete.lean`:

```lean
-- correctness of the decision algorithm on every row
theorem TopologyByExample.Slices.S1.solve_correct_library (r : Row 6) :
    (data.solve r).Correct data prop library.space r
-- completeness, in every universe
theorem TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent (r : Row 6) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 20 of the 64 rows are realised by a space
theorem TopologyByExample.Slices.S1.ncard_setOf_realisable :
    {r : Row 6 | ∃ X : TopCat.{u}, Realises X r}.ncard = 20
```

All three depend only on the axioms `propext`, `Classical.choice` and `Quot.sound`
(`#print axioms`; the catalogue checks this for the first two).

The second study (compact, σ-compact, Lindelöf, countably compact, sequentially compact, weakly
locally compact, Hausdorff; `content/slices/compactness.md`, Lean name `S2`) is settled in the
same way in `TopologyByExample/Slices/S2/Complete.lean`:

```lean
-- correctness of the decision algorithm on every row
theorem TopologyByExample.Slices.S2.solve_correct_library (r : Row 7) :
    (data.solve r).Correct data prop library.space r
-- completeness, in every universe
theorem TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent (r : Row 7) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 22 of the 128 rows are realised by a space
theorem TopologyByExample.Slices.S2.ncard_setOf_realisable :
    {r : Row 7 | ∃ X : TopCat.{u}, Realises X r}.ncard = 22
```

Again all three depend only on `propext`, `Classical.choice` and `Quot.sound`.

The merged study of all eleven properties (`content/slices/countability-and-compactness.md`, Lean
name `S3`) has two *open* rows, Nyikos's question (a first countable, separable, countably compact
Hausdorff space that is not compact). It is settled outside them in ZFC, and on every row under
`𝔱 = ℵ₁`, in `TopologyByExample/Slices/S3/Complete.lean` and `Slices/S3/Conditional.lean`:

```lean
-- correctness on every row: a violated clause, a realising sum of base spaces, or `open`
theorem TopologyByExample.Slices.S3.solve_correct_library (r : Row 11) :
    (data.solveExcept openRows r).Correct data openRows prop library.space r
-- completeness outside the two open rows, in every universe
theorem TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent {r : Row 11}
    (hr : r ∉ openRows) : (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- between 86 and 88 of the 2048 rows are realised
theorem TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 86 88
-- under 𝔱 = ℵ₁ (and so under CH, `..._of_ch`), complete on every row, and exactly 88
theorem TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
    (h : 𝔱 = Cardinal.aleph 1) (r : Row 11) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
theorem TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber
    (h : 𝔱 = Cardinal.aleph 1) : {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard = 88
```

All of them depend only on `propext`, `Classical.choice` and `Quot.sound`; the set-theoretic
hypotheses are explicit arguments.

The study of the separation axioms (T₀, T₁, T₂, T₂½, regular, completely regular, normal,
completely normal, perfectly normal, all unbundled as in Mathlib; Lean name `S4`; content record
`content/slices/separation.md`, published) is settled in ZFC in `TopologyByExample/Slices/S4/Complete.lean`, from ten
clauses and ten base spaces:

```lean
theorem TopologyByExample.Slices.S4.solve_correct_library (r : Row 9) :
    (data.solve r).Correct data prop library.space r
theorem TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent (r : Row 9) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 19 of the 512 rows are realised by a space
theorem TopologyByExample.Slices.S4.ncard_setOf_realisable :
    {r : Row 9 | ∃ X : TopCat.{u}, Realises X r}.ncard = 19
```

On the way it proves, among others, that `ω₁^ℕ` is normal but not completely normal
(`OmegaOnePower.instNormalSpace`, `OmegaOnePower.not_completelyNormalSpace`), that the
Franklin–Rajagopalan space is normal and not perfectly normal, and not completely normal when
`𝔠 < 2 ^ 𝔱` (`FranklinRajagopalan.instNormalSpace`, `not_perfectlyNormalSpace`,
`not_completelyNormalSpace_of_continuum_lt`), and that Mysior's space is regular but not completely
regular (`Mysior.instRegularSpace`, `Mysior.not_completelyRegularSpace`). Again everything depends
only on `propext`, `Classical.choice` and `Quot.sound`.

The study of metrizability, normality and compactness (Hausdorff, regular, normal, first and
second countable, separable, Lindelöf, compact, countably compact, metrizable, sequentially
compact; Lean name `S5`) has four open rows: the first countable, separable, countably compact
regular spaces that are not compact (Nyikos's question), split by normality and the Hausdorff
property. It is settled outside them in ZFC from twenty clauses and nineteen base spaces, among
them Vaughan's space, in `TopologyByExample/Slices/S5/Complete.lean`, and outside the two
non-normal open rows under `𝔱 = ℵ₁`, in `Slices/S5/Conditional.lean`:

```lean
theorem TopologyByExample.Slices.S5.solve_correct_library (r : Row 11) :
    (data.solveExcept openRows r).Correct data openRows prop library.space r
theorem TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent {r : Row 11}
    (hr : r ∉ openRows) : (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- between 118 and 122 of the 2048 rows are realised
theorem TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_library :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 118 122
-- under 𝔱 = ℵ₁ (and so under CH, `..._of_ch`): complete outside the two non-normal open rows
theorem TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber
    (h : 𝔱 = Cardinal.aleph 1) {r : Row 11} (hr : r ∉ nonNormalOpenRows) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
theorem TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber
    (h : 𝔱 = Cardinal.aleph 1) :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 120 122
```

The study of connectedness (connected, path connected, locally connected, locally path connected,
totally disconnected, totally separated, zero-dimensional, T₀, T₁, Hausdorff; Lean name `S6`) is
settled in ZFC from thirteen clauses and thirteen base spaces, in
`TopologyByExample/Slices/S6/Complete.lean`. No disjoint sum of two nonempty spaces is connected,
so its witnesses are *products* of base spaces: the same algorithm and witness trees, with the
node of a tree read as the binary product (`Expr.evalBy .prod`):

```lean
theorem TopologyByExample.Slices.S6.solve_correct_library (r : Row 10) :
    (data.solve r).CorrectBy .prod data prop library.space r
theorem TopologyByExample.Slices.S6.exists_topCat_realises_iff_consistent (r : Row 10) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 41 of the 1024 rows are realised by a space
theorem TopologyByExample.Slices.S6.ncard_setOf_realisable :
    {r : Row 10 | ∃ X : TopCat.{u}, Realises X r}.ncard = 41
```

On the way the library proves, among others: **Sierpiński's theorem** (a compact connected
Hausdorff space is not a countable union of two or more pairwise disjoint nonempty closed sets,
`IsPreconnected.subsingleton_setOf_inter_nonempty`), so that a countable T₁ space has only
constant paths and the cofinite topology on `ℕ` is connected but not path connected
(`CofiniteNat.not_forall_joined`); **Vaughan's space**, a ZFC first countable, countably compact
Hausdorff space that is not normal (`VaughanSpace.not_normalSpace`, `not_separableSpace`); the
**plank argument** for non-normality of products (`not_normalSpace_prod_of_forall_exists_tendsto`;
`ω₁ × (ω₁ + 1)` and `FR × FR⁺` are not normal); that **first countable, countably compact
Hausdorff spaces are regular** (`regularSpace_of_firstCountableTopology_of_countablyCompactSpace`);
Katětov's theorem on completely normal products (`not_completelyNormalSpace_prod`); and the
**product framework** of `Slices/Basic.lean` and `Slices/Horn.lean`, which proves the algorithm
correct and complete for witnesses combined by any `Combinator` (`solve_correct_by`,
`exists_realises_iff_consistent_by`), and in particular by products of nonempty spaces
(`solve_correct_prod`, `exists_realises_iff_consistent_prod`, `ncard_setOf_realises_prod`). All of
it depends only on `propext`, `Classical.choice` and `Quot.sound`.

## Forbidden triples

`Theorems/RothbergerCompact.lean` proves that compact subsets of a Rothberger space with
countable pseudocharacter are countable. It follows that every path in the space is constant.
`Theorems/PseudoradialCompact.lean` proves that every σ-compact pseudoradial space is
compactly coherent.
`Theorems/PseudoradialCompactTests.lean` gives a criterion for pseudoradiality of
compactly generated spaces using compactness and sequential compactness of subspaces.
`Theorems/StronglyKCSequential.lean` proves sequentiality for sequentially compact
strongly KC spaces. Under CH, `Theorems/StronglyKCContinuum.lean` extends this
conclusion to compactly coherent strongly KC spaces.

`Theorems/CompactNoSequences.lean` and `Theorems/SmallCompactTests.lean` give
three conditions under which every infinite compact subspace contains an
injective convergent sequence. They apply to spaces of cardinality ℵ₁, spaces
with a Gδ diagonal, and k₁-Hausdorff spaces with Gδ points.

The [ranked triples](../notes/triple-priorities/investigation.md) also use
`Theorems/PseudoradialGDelta.lean`, `Theorems/CompactTestsR1.lean` and
`Theorems/WellBasedPaths.lean` for exclusions. Witnesses use
`Theorems/CofiniteContractible.lean`, `Operators/SumCompactCovers.lean` and
the space modules `CountableFenceFan`, `MADRationalCylinder`, `CocountableHedgehog`,
`OddSupportBingH`, `RealUpperFaces` and `SierpinskiPowerGeneric`.
`Spaces/CocountableHedgehogContraction.lean` contracts the cocountable hedgehog and gives it an H-space structure.
`Operators/ClosedExtensionK.lean` transfers the k-Lindelöf property across a closed
extension. `Theorems/LocalCompactStars.lean` gives strong paracompactness from local
relative compactness and para-Lindelöfness.
`Theorems/LocallyLindelofGroups.lean` proves that locally Lindelöf topological groups are strongly paracompact.
`Theorems/AttachedLinesCovers.lean` shows that attaching a line at each point
preserves and reflects meta-Lindelöfness.
`Theorems/AttachedLineRetracts.lean` shows that closedness of all retracts passes back to the original space.
`Theorems/KThreeSequential.lean` and `Theorems/KThreeTight.lean` test closures on
compact Hausdorff subsets. `Theorems/KThreeSobriety.lean` proves that Noetherian
subspaces of k₃-spaces are finite and derives sobriety for hereditarily
paracompact k₃-spaces and for k₃-spaces that are W-spaces.
`Theorems/PointGameWeight.lean` bounds the weight of a W-space by its cardinality.
`Spaces/CornerCube.lean` modifies the cube topology
at one corner to separate local arc connectedness from arc connectedness.
`Spaces/CocompactOrdinal.lean` separates the compact map and compact subspace
tests in a space with unique sequential limits.
`Theorems/CutPointDensity.lean` bounds the size of a cut-point space using a dense set.
`Spaces/WeakCombCuts.lean` separates a comb of lines with the weak topology at each of its points.
`Theorems/CocountableArcs.lean` finds a Cantor set in every arc and shows that the global cocountable
coarsening preserves injective paths but contains no Cantor set.
`Theorems/SymmetrizableSize.lean` bounds the cardinality of symmetrizable spaces of weight at most ℵ₁.
`Spaces/TailFan.lean` describes a fan of weight greater than the continuum with a Gδ diagonal.
`Theorems/TailFanSelection.lean` uses the criterion of `Theorems/CountableExceptions.lean` to
make this fan ω-Rothberger under CH.
`Theorems/PCompactTests.lean` and `Theorems/PSpaceCovers.lean` analyse compact maps,
cover selection and Markov strategies for P-spaces.
`Theorems/ScottMinima.lean` partitions subparacompact Scott spaces and C-spaces into
compact clopen sets.
`Theorems/DiagonalExtent.lean` and `Theorems/ChoquetSobriety.lean` apply Gδ
hypotheses to cardinal bounds and generic points.
`Theorems/NetworkSize.lean` bounds density, cardinality and weight by counting the
neighbourhood filters determined by a σ-locally finite network.
`Theorems/CoherentKThree.lean` proves closedness of compact sets by testing
on compact Hausdorff subspaces.
`Theorems/LocalGDelta.lean` obtains countable pseudocharacter from Hausdorff charts.
`Theorems/NormalCovers.lean` treats collectionwise separation.
`Theorems/PPointStars.lean` and `Theorems/NetworkCoherence.lean` give criteria
for ultraparacompactness and coherence. `Theorems/FilteredOrbits.lean` uses
maximal points of the specialisation preorder in well-filtered spaces.
`Spaces/ParticularFour.lean` gives the four-point witness at rank 57.
`Theorems/LocalWeight.lean` bounds the size of a locally countable space from a basis.
`Theorems/CountableCozero.lean` proves basic disconnectedness for two classes of
locally countable spaces.
`Theorems/NetworkGDelta.lean` gives subparacompactness by intersecting network
closures with closed pieces of open sets.
`Theorems/HemicompactNetwork.lean` uses compact R₁ subspaces with a countable
network to obtain a countable k-network or a countable base.
`Theorems/NetworkProduct.lean` gives product rules for countable and
σ-locally finite k-networks when one factor is R₁ or has Hausdorff compact
subspaces. The latter condition also suffices in the hemicompact case.
`Theorems/CompactPieceSelection.lean` gives a strategy for the cross fan using
compact pieces with countably many exceptions. The homotopy lifts in
`Spaces/CofiniteDescendingCircles.lean` give a T₁ example separating the local
contraction properties. `Theorems/CrossFanStars.lean` gives a star-finite
refinement when the nonisolated points lie in a compact set.
`Theorems/DiscreteCompactTest.lean` extracts a compact Hausdorff test from
a convergent sequence in a well-filtered T₁ space.
`Theorems/SmallNetworkBases.lean` uses convergent sequences to turn finite
unions of k-network members into neighbourhoods in first countable spaces.
The resulting bases give bounds on weight, π-weight and cardinality.
`Spaces/FinitePuncture.lean` gives a sequentially discrete space failing
well-filteredness from an infinite compact sequentially discrete space.
The construction preserves countable tightness, hereditary separability
and the absence of a copy of βℕ.
`Theorems/CompactExtraction.lean` extracts an infinite compact sequentially
discrete subspace from an infinite compact set when no injective sequence
converges. This gives anticompactness criteria for scattered and Gδ spaces.
`Theorems/CechCompleteSelection.lean` obtains compact neighbourhoods from
Čech completeness and k-Menger selections.

`TopologyByExample.ForbiddenTriples.Generated.Sharpness` assembles a
[connected collection of signed triples](../notes/forbidden-triples/README.md).
For each identifier `Tnnn`, the namespace `TopologyByExample.ForbiddenTriples`
contains the exclusion `Tnnn`, the three pair witnesses `Tnnn_pairs`, and,
where the exclusion uses failure of CH, the bundle `TnnnSplit` relating both
directions to the checked CH models. Check their types with
`uv run notes/forbidden-triples/audit.py --lean` from the repository root.

`Spaces/OpenLongRayUpper.lean` treats the upper set topology on the open long ray.
`Spaces/SpecialLuzinMenger.lean` and `Theorems/SpecialLuzinProduct.lean` show
under CH that a metrizable Menger space can fail the ω-Menger property
and have a non-Menger square.

`Spaces/CoherentTraces.lean` topologises the countable ordinals using a coherent family
of finite-to-one functions, and proves that points are Gδ. `Spaces/CoherentTraceHausdorff.lean`
shows that its Hausdorff subspaces are countable, and `Spaces/CoherentTraceSelection.lean`
that it is ω-Rothberger. `Theorems/OmegaRothbergerProduct.lean` proves that the product of an
ω-Rothberger space with a countable space is ω-Rothberger.

## Files

- `TopologyByExample/Sanity.lean`: trivial instance-search facts that check the toolchain.
- `TopologyByExample/Crosswalk/AssertDecl.lean`: the `assert_decl` command, which checks a
  declaration's kind and defining module.
- `../tools/check_catalogue.lean` checks the original terms and declarations in the compiled library.
- `../tools/study_inputs.lean` reads the decision procedures for comparison in Python.
- `../tools/check_awards.lean` checks solution declarations against catalogue statements.
- [`Slices/Dispersion.lean`](TopologyByExample/Slices/Dispersion.lean) registers the
  dispersion constructions as nine profile families. `Pilot.Expanded.realize_row` gives
  witnesses for the two main families and `Pilot.Supplement.slice_card` proves a lower bound
  of 34,959 distinct assignments to sixteen properties. The
  [construction guide](../notes/dispersion-pilot/lean/README.md) gives the
  property order, catalogue queries and a recipe for each assignment.
- `TopologyByExample/Slices/FiniteT0/Profile.lean` defines the 32-coordinate profile
  for finite $T_0$ spaces. `Theorems/FiniteT0.lean` relates the specialization order
  to the topological properties. `Theorems/FinitePosetDimension.lean` gives the
  minimal-element formula for covering dimension, and `Slices/FiniteT0/Maps.lean`
  gives decidable order tests for fixed points and symmetry.
  `Theorems/FiniteKrullDimension.lean` relates Krull dimension to the specialization
  order and characterizes dimensions at most zero and at most one by singleton tests.
  `Theorems/FiniteProducts.lean`: every product of finite spaces is Baire and coherent.
- Homotopy groups in general and of finite spaces:
  - `Theorems/HomotopyGroupProduct.lean`: maps induced on `HomotopyGroup`, `π_n` of a product
    is the product, local images in products of Alexandrov-discrete spaces.
  - `Theorems/HomotopyGroupBasePoint.lean`: change of base point along a path.
  - `Theorems/HomotopyGroupInseparable.lean`: maps that are the identity up to inseparability,
    products with indiscrete spaces and the Kolmogorov quotient induce isomorphisms.
  - `Theorems/FundamentalGroupTransfer.lean`: homeomorphisms and binary products on `π₁`;
    regrouping countable products of groups.
  - `Slices/FiniteT0/PosetFundamentalGroupoid.lean`: the fundamental groupoid of a preorder with
    the upper set topology is its free groupoid; `PosetGroupPresented.lean`: its vertex groups
    are finitely presented for finite preorders; `PresentationModel.lean`: every finitely
    presented group is such a vertex group; `FundamentalGroup.lean`: so the fundamental groups
    of finite spaces are exactly the finitely presented groups; `HomotopyGroups.lean`: the
    homotopy groups of finite spaces are those of finite order complexes.
- `TopologyByExample/Slices/FiniteT0/` also holds the finite T₀ witness and bound programme
  over the 23 projected coordinates (those not about the fundamental group or homology):
  - `Constructions*.lean`: the non-Hausdorff suspension, disjoint unions and
    semiregularisation of finite posets and their effect on the study coordinates.
  - `BeatDefs.lean`, `Beat.lean`, `Stong.lean`: beat points, dismantling onto a core, and Stong's
    theorem (a self-map of a core homotopic to the identity is the identity), with the
    characterisations of contractible finite spaces and finite H-spaces.
  - `Euler.lean`, `EulerCode.lean`: the Euler characteristic of a finite T₀ space as the
    alternating count of nonempty chains of its specialization order.
  - `Code.lean`, `Decide*.lean`: kernel-checkable poset codes (`Code`, with `Code.Space`) and
    deciders for seventeen of the coordinates, proved correct against the topological properties.
  - `MapSearch*.lean`: search-tree certificates, replayed by `decide +kernel`, that every
    monotone self-map (or every order automorphism) of a poset code is one of a listed set of
    maps; they prove the fixed-point property, rigidity and commuting automorphisms for codes.
    The certificates come from `tools/finite_t0_certificates.py`.
  - `DismantleCode.lean`, `WitnessCode.lean`, `Witnesses.lean` and `Witnesses/` (generated by
    `tools/gen_finite_t0_witnesses.py`): a poset code for each of the 230 allowed projected rows
    with all 23 values proved, so at least 230 rows are realised.
  - `UpperBound*.lean` (`UpperBound.lean`, `UpperBoundClauses.lean` and `UpperBoundFinal.lean` generated by
    `tools/gen_finite_t0_upper_bound.py`): 52 clauses proved valid for all finite T₀ spaces and a
    decision-tree certificate that only 230 rows satisfy them;
    `FinitePoset.UpperBound.ncard_realisedProjections` proves that exactly 230 projected rows are
    realised.
  - `LefschetzHopf.lean`, `Lefschetz.lean`, `LefschetzSpace.lean`: the Hopf trace formula for
    exact complexes and the Lefschetz fixed-point theorem for finite partial orders (a monotone
    self-map of a finite poset with rationally acyclic order complex has a fixed point).
  - `HomologyChains.lean`, `HomologyCone.lean`, `HomologyGluing.lean`, `HomologyBridge.lean`: the
    comparison chain map from the order complex of a finite poset to its singular chains is a
    rational quasi-isomorphism, so a finite T₀ space is rationally acyclic exactly when the order
    complex of its specialization order is
    (`FiniteT0.rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`), and rationally
    acyclic finite T₀ spaces have the fixed-point property
    (`FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace`).
  - `Audit.lean` exports the proved exclusion rules over all 32 coordinates (the seventeen rules
    of `provedRules`, including the Lefschetz rule, and the 52 projected clauses) for
    `tools/export_finite_t0_exclusions.lean`.
- `TopologyByExample/Slices/Sparse.lean`: checked decision-tree certificates covering projected
  candidate rows under arbitrary signed clauses, without enumerating every full assignment.
  `Certificate.checkMask` (sound by `Certificate.coversMask`) keeps the partial assignment as two
  bit masks, which the kernel checks far faster than the list-based `Certificate.check`; the
  generated study cover uses it.
- `TopologyByExample/Slices/Basic.lean`, `Slices/Horn.lean`: the slice framework, independent of
  any particular slice. A slice is a family of properties `P : Fin n → SpaceProperty` and
  combinatorial data `SliceData n m` (Horn clauses in priority order, `m` base rows, a top base
  space). Rows are `Fin n → Bool` with pointwise `⊓`; witnesses are terms of `Expr (Fin m)`,
  binary trees over the base spaces (`Expr.base`, `Expr.node`), interpreted in `TopCat` with
  each node read as the disjoint sum (`Expr.eval`) or as any `Combinator`, the sum or the
  product (`Expr.evalBy`). `SliceData.solve` is the algorithm: the first violated clause, or the
  left-nested tree of the non-top base spaces above the row (the top space for the all-true
  row). Given that the clauses are theorems (`SliceData.Valid`), the properties are
  sum-conjunctive, a `Library` of base spaces realising the base rows, and the decidable fact
  `SliceData.Covers` (every consistent row is the meet of the base rows above it, by `decide`),
  it proves `not_realises_of_solve_eq_refuted`, `realises_of_solve_eq_witness`, `solve_correct`
  and `exists_realises_iff_consistent`; the same for witnesses read through a combinator
  (`Outcome.CorrectBy`, `solve_correct_by`, `exists_realises_iff_consistent_by`, given
  properties conjunctive for it and admissible base spaces), in particular for products of
  nonempty spaces and product-conjunctive properties (`SpaceProperty.ProdConjunctive`,
  `solve_correct_prod`, `exists_realises_iff_consistent_prod`). `realises_of_determines`
  completes a space's row from a few of its values; its side condition `SliceData.Determines`
  is decided by `decide +kernel` through `determinesB`. The boolean checks behind `Covers`,
  `Determines` and (in `Slices/Open.lean`) `CoversExcept` and `ConsistentExtensions` read the
  row `Row.ofNat n s` off the binary digits of `s` and hold a set of rows as a number of `2 ^ n`
  bits (`Row.bitsTrue`, `Clause.bits`, `SliceData.consistentBits`: every consistent row at
  once, in a few bitwise operations); witness expressions are checked on the numbers of the base
  rows (`SliceData.witnessCoversNat`). Counts of consistent rows are rewritten to
  `countBelowNat` over the same numbers (`SliceData.length_filter_consistent`), and the per-row
  table checks of `SliceCheck.lean` to numbers through `Row.all_eq_map_ofNat`. The kernel
  evaluates all of these in well under a second each.
- `TopologyByExample/Slices/S1.lean`: the slice S1. `S1.valid`, `S1.sumConjunctive`,
  `S1.covers` (by `decide`); `S1.not_realises_of_solve_eq_refuted` (unconditional, every
  universe); `S1.solve_correct` and `S1.exists_realises_iff_consistent` for any
  `S1.BaseSpaces`, whose one-point, Sierpiński and discrete-ℝ fields are filled in and whose
  other five fields come from the space files (via `S1.realises_kTopology` etc.).
- `TopologyByExample/Slices/S1/Complete.lean`: the base library `S1.baseSpaces` (noncomputable)
  built from the space files, and the unconditional results above: `S1.solve_correct_library`,
  `S1.exists_topCat_realises_iff_consistent`, `S1.ncard_setOf_realisable`, and a worked refuted
  row and witnessed row. `content/slices/s1.md` names all three in its `lean` field.
- `TopologyByExample/Slices/S2.lean`: the second study (compactness). `S2.valid`,
  `S2.sumConjunctive`, `S2.covers`; `S2.solve_correct` and `S2.exists_realises_iff_consistent`
  for any `S2.BaseSpaces`, whose one-point, Sierpiński, rationals, discrete-ℕ and Stone–Čech
  fields are filled in, and whose Sorgenfrey line, `ω₁` and `ω₁^ℕ` fields come from the space
  files (via `S2.realises_sorgenfreyLine`, `S2.realises_omegaOne`, `S2.realises_omegaOnePower`).
- `TopologyByExample/Slices/S2/Complete.lean`: the base library `S2.baseSpaces` and the
  unconditional results above: `S2.solve_correct_library`,
  `S2.exists_topCat_realises_iff_consistent`, `S2.ncard_setOf_realisable`, and a worked refuted
  row and witnessed row. `content/slices/compactness.md` names all three in its `lean` field.
- `TopologyByExample/Slices/Open.lean`: the framework for a study with *open* rows (rows an open
  problem asks about, set aside): `SliceData.solveExcept` (the algorithm, answering `open` on the
  set-aside rows), `OpenOutcome.Correct`, the decidable `SliceData.CoversExcept`,
  `solveExcept_correct`, completeness outside the open rows
  (`exists_realises_iff_consistent_of_not_mem`) and given spaces for them
  (`exists_realises_iff_consistent_of_open`), bounds on the number of realised rows, and the
  compact outcome codes (`OutcomeCode`, `OpenOutcome.code`) that the generated check compares with
  Python; and, for a study with no open rows, the number of realised rows read through a
  combinator (`ncard_setOf_realises_by`, `ncard_setOf_realises_prod`).
- `TopologyByExample/Slices/S3.lean`: the merged study of the eleven properties (Lean name `S3`),
  for any base library `S3.BaseSpaces` (18 base spaces): `S3.data` (17 clauses, two of them chains
  through secondary properties), `S3.valid`, `S3.sumConjunctive`, the two open rows `S3.openRows`
  (Nyikos's question, `S3.mem_openRows_iff`, `S3.exists_realises_open_iff_nyikos`),
  `S3.coversExcept`, `S3.solve_correct`, `S3.exists_realises_iff_consistent` (outside the open
  rows) and `S3.ncard_setOf_realisable_mem` (between 86 and 88 rows).
- `TopologyByExample/Slices/S3/Complete.lean`: the base library `S3.baseSpaces` (18 spaces from
  the space and operator files; the row lemmas `S3.realises_*` say which few values of each
  determine its row) and the unconditional results: `S3.solve_correct_library`,
  `S3.exists_topCat_realises_iff_consistent` (every row outside the two open ones, every
  universe), `S3.ncard_setOf_realisable_mem_library` (between 86 and 88 rows), and
  `S3.realises_pi_nat_rowA` / `S3.exists_realises_rowA_of_rowB` (the countable power of a space
  with the open row `rowB` has the open row `rowA`), with a worked refuted row and witnessed row.
  `content/slices/countability-and-compactness.md` names the first three in its `lean` field.
- `TopologyByExample/Slices/S3/Conditional.lean`: the merged study under `𝔱 = ℵ₁`
  (`towerNumber = Cardinal.aleph 1`) and under the continuum hypothesis
  (`Cardinal.continuum.{0} = Cardinal.aleph 1`), each an explicit hypothesis: the
  Franklin–Rajagopalan space and its countable power realise the two open rows
  (`S3.exists_realises_open_of_towerNumber`, `S3.exists_realises_open_of_ch`), the study is
  complete on every row (`S3.exists_topCat_realises_iff_consistent_of_towerNumber`, `..._of_ch`)
  and exactly 88 rows are realised (`S3.ncard_setOf_realisable_of_towerNumber`, `..._of_ch`).
  The study record's `conditional` field names the completeness and count theorems; the
  Nyikos problem record's `lean` list names the realisation lemmas.
- `TopologyByExample/Slices/S4.lean`: the study of the separation axioms (Lean name `S4`), for any
  base library `S4.BaseSpaces` (ten base spaces): `S4.data` (ten clauses), `S4.valid`,
  `S4.sumConjunctive`, `S4.covers`, `S4.card_consistent` (19 consistent rows of 512),
  `S4.solve_correct`, `S4.exists_realises_iff_consistent` and the row lemmas `S4.realises_*`.
- `TopologyByExample/Slices/S4/Complete.lean`: the base library `S4.baseSpaces` and the
  unconditional results `S4.solve_correct_library`, `S4.exists_topCat_realises_iff_consistent` and
  `S4.ncard_setOf_realisable` (19), with a worked refuted row and two witnessed rows.
- `TopologyByExample/Slices/S5.lean`: the study of metrizability, normality and compactness
  (Lean name `S5`), for any base library `S5.BaseSpaces` (19 base spaces): `S5.data` (20 clauses,
  four of them chains), `S5.valid`, `S5.sumConjunctive`, the four open rows `S5.openRows`
  (`S5.mem_openRows_iff`, `S5.exists_realises_open_iff_nyikos`), `S5.coversExcept`,
  `S5.card_consistent` (122), `S5.solve_correct`, `S5.exists_realises_iff_consistent` (outside
  the open rows) and `S5.ncard_setOf_realisable_mem` (between 118 and 122 rows).
- `TopologyByExample/Slices/S5/Complete.lean`: the row lemmas `S5.realises_*`, the base library
  `S5.baseSpaces` (19 spaces, Vaughan's space last) and the unconditional results
  `S5.solve_correct_library`, `S5.exists_topCat_realises_iff_consistent` and
  `S5.ncard_setOf_realisable_mem_library`; the open rows' reduction to the Hausdorff form of
  Nyikos's question (`S5.exists_realises_open_iff_nyikos_t2`).
- `TopologyByExample/Slices/S5/Conditional.lean`: under `𝔱 = ℵ₁` (and under CH) the
  Franklin–Rajagopalan space and its sum with the indiscrete pair realise the two normal open
  rows, so the study is complete outside the two non-normal open rows
  (`S5.exists_topCat_realises_iff_consistent_of_towerNumber`, `..._of_ch`) and between 120 and 122
  rows are realised (`S5.ncard_setOf_realisable_mem_of_towerNumber`). The two non-normal open rows
  reduce to the Hausdorff form of Vaughan's question (`S5.vaughan_separationQuotient`,
  `S5.exists_vaughan_iff_exists_vaughan_t2`, `S5.exists_realises_nonNormalOpenRows_iff_t2`).
- `TopologyByExample/Slices/S6.lean`: the connectedness study (Lean name `S6`), for any base
  library `S6.BaseSpaces` (13 nonempty base spaces): `S6.data` (13 clauses, three of them chains
  through discreteness and indiscreteness), `S6.valid`, `S6.prodConjunctive`, `S6.covers`,
  `S6.card_consistent` (41), `S6.solve_correct` (witnesses read as products) and
  `S6.exists_realises_iff_consistent`.
- `TopologyByExample/Slices/S6/Complete.lean`: the base library `S6.baseSpaces` and the
  unconditional results `S6.solve_correct_library`, `S6.exists_topCat_realises_iff_consistent`
  and `S6.ncard_setOf_realisable` (41), with worked refuted and witnessed rows.
- `TopologyByExample/Operators/CountablePower.lean`: countable powers `ℕ → X`: a weakly locally
  compact (or σ-compact) product of nonempty spaces has only finitely many non-compact factors,
  so `ℕ → X` is weakly locally compact (or σ-compact) iff `X` is compact; `ℕ → X` is first
  countable, second countable, metrizable or Hausdorff iff `X` is, separable or sequentially
  compact iff `X` is (for nonempty `X`), and `X` is Lindelöf or countably compact if `ℕ → X` is.
  Separation: `ℕ → X` is T₀, R₀, T₁, T₂½, regular or completely regular iff `X` is; normality,
  complete and perfect normality pass from `ℕ → X` to `X`. Connectedness: `ℕ → X` is connected,
  path connected, totally disconnected, totally separated or zero-dimensional iff `X` is, and
  locally (path) connected iff `X` is locally (path) connected and (path) connected. The further
  properties: `ℕ → X` is functionally Hausdorff, completely metrizable, hyperconnected,
  ultraconnected or strongly connected iff `X` is; scattered, discrete or totally path disconnected
  iff `X` has at most one point; semiregular if `X` is; and `X` is pseudocompact, of second category
  or satisfies the countable chain condition if `ℕ → X` does.
- `TopologyByExample/Operators/Product.lean`: separation axioms of binary products: T₀, R₀, T₁,
  T₂, T₂½, regularity, complete regularity and metrizability of `X × Y` (nonempty factors) iff of
  both factors
  (with the T₂½ instances for `X × Y` and `∀ i, Z i`, which Mathlib lacks); normality, complete
  and perfect normality pass from the product to the factors. Connectedness: for nonempty factors,
  `X × Y` is connected, path connected, locally (path) connected, totally disconnected, totally
  separated, zero-dimensional or discrete iff both factors are (with the instances Mathlib lacks
  for path connectedness, total separatedness and zero-dimensionality of `X × Y` and `∀ i, Z i`).
  The further properties, for nonempty factors: functionally Hausdorff, semiregular, locally
  relatively compact, completely metrizable, hyperconnected, ultraconnected, strongly connected,
  scattered or totally path disconnected iff both factors are (with instances for `X × Y` and,
  where they hold, `∀ i, Z i`); pseudocompactness, second category and the countable chain
  condition pass from the product to the factors.
- `TopologyByExample/Operators/ClosedExtension.lean`: the closed extension `ClosedExtension X` (`X` with
  one new point, contained in every nonempty open set): it is first or second countable,
  Lindelöf, compact, σ-compact, countably, sequentially or weakly locally compact exactly when `X`
  is, always separable, and not Hausdorff when `X` is nonempty. Separation: T₀ iff `X` is; not R₀
  (so not T₁, regular or perfectly normal) when `X` is nonempty; normal iff `X` has no two disjoint
  nonempty closed sets, so not normal when `X` is a T₁ space with two points. Connectedness: path
  connected and locally path connected; for nonempty `X`, not totally disconnected, totally
  separated or zero-dimensional. The further properties: always hyperconnected, with an isolated
  point and of second category; ultraconnected or scattered iff `X` is; hereditarily connected iff `X` is.
- `TopologyByExample/Operators/OnePoint.lean`: the one-point compactification `OnePoint X` is
  Hausdorff iff `X` is Hausdorff and weakly locally compact, separable iff `X` is, and first or
  second countable only if `X` is. Separation: T₀ and T₁ iff `X` is; T₂½ iff `X` is Hausdorff
  and weakly locally compact (and, for T₁ `X`, the same for regularity, complete regularity and
  normality); not completely normal when `X` is not normal. Sequentially compact if `X` is; `X`
  σ-compact if `X` is T₁ and `∞` has a countable neighbourhood base. Connectedness: local (path)
  connectedness, total disconnectedness, total separatedness and zero-dimensionality pass to `X`;
  zero-dimensional if `X` is zero-dimensional and weakly locally compact; locally connected if
  `X` is and `∞` has a base of preconnected neighbourhoods. Scattered, and satisfies the
  countable chain condition, iff `X` does. Countable iff `X` is; extremal disconnectedness and
  total path disconnectedness pass to `X`; if `X` is connected, `X` is compact or `OnePoint X` is
  connected.
- `TopologyByExample/Operators/OpenExtension.lean`: the open extension `OpenExtension X`
  (`X` with a new point whose only neighbourhood is the whole space; the book's *open
  extension*): its open and closed sets, closures, specialisation order and convergence; it is
  compact and ultraconnected, T₀ or Alexandrov exactly when `X` is, and not T₁ when `X` is
  nonempty. Transfers: always sequentially and limit point compact, paracompact and normal; first
  or second countable, separable, ccc, locally (path) connected, hyperconnected, scattered,
  completely normal or hereditarily connected iff `X` is; extremally disconnected iff `X` is
  hyperconnected; for nonempty `X` not R₀, totally disconnected or indiscrete, of second category
  iff `X` is; when it is semiregular.
- `TopologyByExample/Operators/ProductTransfers.lean`: products with an indiscrete factor (their
  open sets are the `U ×ˢ univ`; limit point compact when the factor has two points; Lindelöf,
  extremally disconnected, countably paracompact or of second category iff the other factor is,
  through invariance along surjective inducing maps; normal, completely or perfectly normal iff
  the other factor is), products with a discrete factor (normal, completely or perfectly normal,
  semiregular, extremally disconnected, paracompact or countably paracompact iff the other factor
  is, through `(Σ _ : D, X) ≃ₜ D × X`), the factors of a separable, first countable, second
  countable or discrete product, homeomorphisms from induced topologies onto products with an
  indiscrete factor, and products of upper set topologies.
- `TopologyByExample/Operators/Sum.lean`: sums `Σ i, X i` of families (normal, completely or
  perfectly normal, semiregular, paracompact or countably paracompact when every summand is);
  first countability and metrizability of `X ⊕ Y`, and
  "`X ⊕ Y` has P iff `X` and `Y` do" for the six S1 properties and for T₀, R₀, T₁, T₂½,
  regularity, complete regularity, normality, complete and perfect normality. Connectedness: a sum
  of two nonempty spaces is not connected or path connected; local (path) connectedness, total
  disconnectedness, total separatedness and zero-dimensionality hold of `X ⊕ Y` iff of both. The
  further properties: functionally Hausdorff, semiregular, limit point compact, pseudocompact,
  locally relatively compact, completely metrizable, scattered, discrete, extremally
  disconnected, totally path disconnected, paracompact, countably paracompact and the countable
  chain condition hold of `X ⊕ Y` iff of both; it is of second category iff a summand is; a sum of
  two nonempty spaces is not hyperconnected, ultraconnected or strongly connected.
- `TopologyByExample/Spaces/FinitePresentation22851dff.lean` gives the exact 93-point finite
  poset, its integral acyclicity, and a checked identification of its fundamental group with
  a two-generator, two-relator perfect group.
- `TopologyByExample/Spaces/FiniteSupportSequences.lean`: eventually-zero real sequences in the
  product topology: metrizability, local and global arcs, σ-compactness and meagreness.
- `TopologyByExample/Spaces/Sierpinski.lean`: the Sierpiński space `Prop` is T₀, not T₁, not
  Hausdorff, path connected and locally path connected.
- `TopologyByExample/Spaces/DiscreteNat.lean`: the discrete space `ℕ` is not connected and not
  countably compact.
- `TopologyByExample/Spaces/IndiscretePair.lean`: the two-point indiscrete space
  `WithTopology Bool ⊤`: not T₀, perfectly normal, connected.
- `TopologyByExample/Spaces/CofiniteNat.lean`: the cofinite topology on `ℕ`
  (`CofiniteTopology ℕ`): countable, second countable, compact, T₁, not Hausdorff, connected and
  locally connected but not path connected (its path components are points, by Sierpiński's
  theorem).
- `TopologyByExample/Spaces/CofiniteReal.lean`: the cofinite topology on `ℝ`: compact, T₁, not
  Hausdorff, not first countable, separable, sequentially compact, path connected and locally
  path connected.
- `TopologyByExample/Spaces/TwoLimitSequence.lean`: a convergent sequence with two limits
  `TopologyByExample.TwoLimitSequence`: compact, second countable, T₁, totally disconnected, not
  Hausdorff.
- `TopologyByExample/Spaces/UnitInterval.lean`: the unit interval: compact, metrizable, path
  connected, locally path connected, not totally disconnected; its open intervals are
  uncountable.
- `TopologyByExample/Spaces/CombSpace.lean`: the comb space `TopologyByExample.CombSpace`:
  compact, metrizable, path connected (indeed contractible), not locally connected; and the
  deleted comb, connected but not path connected.
- `Spaces/SquareFlaps` constructs a contractible compact space with an open
  projection onto the interval. Every fibre is an arc and every point lies
  on a continuous section. `SquareFlapsCuts` proves that deleting any
  proper subset of a fibre leaves a path connected space.
  `SquareFlapsProfile` gives the dimension and dispersion bounds.
- `TopologyByExample/Spaces/ConeLexicographicSquare.lean`: the cone over the lexicographic square
  (the one-point compactification of `L × [0, 1)`): compact, first countable, Hausdorff, path
  connected, locally connected, not locally path connected, not separable, not completely
  normal.
- `TopologyByExample/Spaces/ConeDihedral/`: the cone-dihedral space `ℤ × D∞`, whose closed subbase
  is built from cone-compact sets of integers and a gadget in the infinite dihedral group:
  `Group.lean` (the group and the gadget), `Space.lean` (compact, T₁, not Hausdorff, not
  discrete), `Rigid.lean` (every autohomeomorphism is a left translation) and `CompactOpen.lean`
  (inversion in the homeomorphism group is discontinuous in the compact-open topology).
- `TopologyByExample/Spaces/LeftRay.lean`: the left ray topology on `ω₁`
  (`TopologyByExample.LeftRay`): T₀, not T₁, completely normal, first countable, separable,
  sequentially compact, weakly locally compact, not Lindelöf, path and locally path connected.
- `TopologyByExample/Spaces/NonUrysohn.lean`: a countable Hausdorff space
  `TopologyByExample.NonUrysohn` that is not Urysohn (T₂½) and not countably compact; totally
  disconnected.
- `TopologyByExample/Spaces/NonUrysohnMinimal.lean`: every Hausdorff topology coarser than
  the topology of `NonUrysohn` equals it, by separation from the poles and compactness of
  finite unions of columns.
- `TopologyByExample/Spaces/MinimalHausdorffIdentification.lean`: the independent presentation
  by ordered columns of type `ω + 1 + ω*`, with two added poles, and its explicit homeomorphism
  to `NonUrysohn`.
- `TopologyByExample/Spaces/Mysior.lean`: Mysior's space `TopologyByExample.Mysior`: regular, not
  completely regular (every continuous real function is constant on co-countably many points of
  the base line and the point at infinity), totally separated; not first countable, separable,
  Lindelöf, countably compact or weakly locally compact.
- `TopologyByExample/Spaces/DiscreteReals.lean`: `WithDiscreteTopology ℝ` is not Lindelöf and
  not connected.
- `TopologyByExample/Spaces/KTopology.lean`: the K-topology `TopologyByExample.KTopology` (ℝₖ):
  second countable, σ-compact, Hausdorff, Urysohn (T₂½), not regular, not metrizable, not normal;
  connected, but not path connected and not locally connected.
- `TopologyByExample/Spaces/SorgenfreyLine.lean`: the Sorgenfrey line
  `TopologyByExample.SorgenfreyLine` (ℝₗ): first countable, separable, Lindelöf, completely
  normal, Hausdorff, not second countable, not metrizable, not σ-compact (its compact subsets are
  countable, `SorgenfreyLine.countable_of_isCompact`); hereditarily Lindelöf and perfectly
  normal. Adapted from Mathlib's
  `Counterexamples/SorgenfreyLine.lean` (see `../LICENSING.md`).
- `TopologyByExample/Spaces/SouslinBranchSpace.lean`: the branch space `BinarySouslinTree.Branch` of a
  binary Souslin tree (maximal chains, with the cones `{b | t ∈ b}` as base): regular, `T₁`,
  hereditarily Lindelöf, not separable, with a point-countable base.
- `TopologyByExample/Spaces/SorgenfreyPlane.lean`: the Sorgenfrey plane, the product type
  `SorgenfreyLine × SorgenfreyLine`: its antidiagonals are closed, discrete and of cardinality
  continuum, so it is neither Lindelöf (`SorgenfreyLine.not_lindelofSpace_prod`) nor normal. Also
  adapted from Mathlib's Counterexamples.
- `TopologyByExample/Spaces/LexicographicHilbertCube.lean`: natural-number sequences
  in the unit interval with lexicographic order topology; compactness, connectedness,
  local connectedness, first countability, constant paths and continuum cardinality.
- `TopologyByExample/Spaces/LexicographicSquare.lean`: the lexicographically ordered unit square
  `TopologyByExample.LexicographicSquare` (`unitInterval ×ₗ unitInterval` with the order
  topology): first countable, compact (so Lindelöf), connected, Hausdorff, not separable, not
  second countable, not metrizable, not perfectly normal; locally connected, connected but not
  path connected (two points are joined by a path iff they lie in the same vertical fibre), not
  locally path connected; the general facts come from `Theorems/ProdLex.lean`.
- `TopologyByExample/Spaces/ArensFort.lean`: the Arens–Fort space `TopologyByExample.ArensFort`:
  countable (so separable and Lindelöf), Hausdorff, regular, normal, not weakly locally compact
  (so not compact), not sequential, not first countable; perfectly normal; its compact sets are
  finite.
- `TopologyByExample/Spaces/BranchRows.lean` and `ArensFortTree` give isolated rows indexed
  by finite binary words and one tip on each branch. `ArensFortBranch` identifies the
  open Arens–Fort subspaces. `BranchSeparation`, `BranchColors` and `BranchRowsProfile`
  treat their clopen neighbourhoods, failure of normality and covering properties.
- `TopologyByExample/Spaces/Rationals.lean`: the rationals `ℚ` are not weakly locally compact.
- `TopologyByExample/Spaces/RationalTree.lean` defines a countable homogeneous contractible
  space with no connected neighbourhood basis.
- `TopologyByExample/Spaces/StoneCechNaturals.lean`: the Stone–Čech compactification of `ℕ`,
  `Ultrafilter ℕ`: separable, not sequentially compact (the principal ultrafilters have no
  convergent subsequence); a discrete subspace of cardinality `𝔠`, so not completely normal.
- `TopologyByExample/Spaces/OmegaOne.lean`: the first uncountable ordinal
  `TopologyByExample.OmegaOne`, the type `(ω₁ : Ordinal.{0}).ToType` with its order topology:
  linearly orderable, first countable, ω-bounded (so countably and sequentially compact), weakly
  locally compact, Hausdorff, not compact, not Lindelöf, not separable, not perfectly normal;
  totally separated and zero-dimensional; `ω₁ × (ω₁ + 1)` is not normal. Also a coherent sequence
  of finite-to-one functions on `ω₁` (`OmegaOne.coherentSeq`), used for Vaughan's space.
- [OmegaOneFiniteAvoidance](TopologyByExample/Theorems/LeafBundle021.lean)
  gives a uniform tail bound for avoiding finite sets along an unbounded subset
  of the countable ordinals, including the case of marked finite-to-one rows.
- [SmallDiagonal](TopologyByExample/Theorems/SparseTwin013.lean) defines Hušek's
  small diagonal. [SmallDiagonalReflection](TopologyByExample/Theorems/SmallDiagonalReflection.lean)
  proves metrizability criteria using closed families and continuous maps,
  the reduction to separable closures, and uniform splitting of nonmetrizable
  compact subspaces. The reduction uses
  [ConvergentFreeSequence](TopologyByExample/Theorems/ConvergentFreeSequence.lean).
- `TopologyByExample/Spaces/DoubleArrow.lean`: Alexandroff's double arrow space
  `TopologyByExample.DoubleArrow` (a closed interval of `unitInterval ×ₗ Bool` with the order
  topology): a complete linear order, so compact and Hausdorff; first countable, separable,
  hereditarily Lindelöf and totally separated, perfectly normal; not second countable, not
  metrizable.
- `TopologyByExample/Spaces/RationalSequence.lean`: the rational sequence topology
  `TopologyByExample.RationalSequence` on `ℝ`: Hausdorff, first countable, separable, locally
  compact, with an uncountable closed discrete set of irrationals (so neither Lindelöf, compact,
  countably compact nor normal); compact subsets lie in finitely many basic neighbourhoods.
- `TopologyByExample/Spaces/RationalSequenceCompactification.lean`: its one-point
  compactification `OnePoint RationalSequence`: sequentially compact, not first countable.
- `TopologyByExample/Spaces/RationalSequenceBridges.lean`: a connected locally compact submetrizable
  space that is not separable, joining a sheet over the rational sequence topology to a plane.
- `TopologyByExample/Spaces/OmegaOnePower.lean`: its countable power `ℕ → OmegaOne`: ω-bounded,
  countably and sequentially compact, first countable, Hausdorff, not compact, not weakly
  locally compact, not Lindelöf, not separable; normal but not completely normal.
- `TopologyByExample/Spaces/CofiniteCube.lean` uses the paths in
  `Theorems/CofinitePathTests.lean` to give a locally arc connected compact space of
  uncountable tightness.
- `TopologyByExample/Spaces/BabelCube.lean`: the Babel cube, the product of one copy of every
  nonempty finite space, and the connected Babel cube, the product of the connected ones.
  Companion files: `BabelCubeSelfSimilar.lean` (normal forms; `B ≃ₜ B^ℕ`, absorption of countable
  products of finite spaces, open and compact open copies), `BabelCubeCantor.lean`
  (`B ≃ₜ (ℕ → Bool) × C`, components), `BabelCubePeano.lean` (a continuous surjection from the
  interval onto `C`), `BabelCubeUniversal.lean` (every second-countable space of size at most
  `𝔠` embeds in `C`), `BabelCubeHomotopy.lean` (the fundamental group of a product; images of
  local fundamental groups), `BabelCubeHomotopyGroups.lean` (`π_n` of `C` as the product of
  those of its factors; the factor groups: every finitely presented group as `π₁`, every
  connected finite order complex for `π_{n+1}`, each infinitely often) and
  `BabelCubeProperties.lean` (coherent, Baire, not semiregular, not
  extremally disconnected, no countable dispersion set; `C` arc connected and locally arc
  connected).
- `TopologyByExample/Spaces/BaireSpace.lean`: the Baire space `ℕ → ℕ`: second countable and
  metrizable (instances), not σ-compact, not weakly locally compact.
- `TopologyByExample/Spaces/BellLadderBoundedSpace.lean`: the bounded part of Bell's ladder space
  `TopologyByExample.BellLadder.BoundedSpace` (adapted from Left to Solve; see `LICENSING.md`):
  normal, Hausdorff, zero-dimensional, first countable, countably compact, ccc, not compact and
  not separable, in ZFC (MathOverflow question 124458).
- `TopologyByExample/Spaces/FranklinRajagopalan.lean`: the Franklin–Rajagopalan space
  `TopologyByExample.FranklinRajagopalan` (`ℕ ⊕ towerLength.ToType`, from a tower of length 𝔱):
  Hausdorff, separable, locally compact, totally separated, sequentially (so countably) compact,
  not compact; first countable if `𝔱 = ℵ₁` and not first countable otherwise
  (`firstCountableTopology_of_towerNumber_eq`, `not_firstCountableTopology_of_towerNumber_ne`);
  normal, not perfectly normal, not completely normal when `𝔠 < 2 ^ 𝔱` (whether it is completely
  normal in ZFC is open here).
- `TopologyByExample/Spaces/FranklinRajagopalanPower.lean`: its countable power
  `ℕ → FranklinRajagopalan`: Hausdorff, separable, sequentially compact (instances), not compact,
  not weakly locally compact; first countable exactly when `𝔱 = ℵ₁` (both directions); completely
  regular, not completely normal, not perfectly normal.
- `TopologyByExample/Spaces/FranklinRajagopalanSums.lean`: the sums of the Franklin–Rajagopalan
  space and of its countable power with `OnePoint RationalSequence`: the first is normal, neither
  is completely or perfectly normal, and the second is normal iff the power is; and the sum
  `FR₁ ⊕ ℕ` of the first `ω₁` levels with the discrete naturals: normal, first countable,
  separable, not Lindelöf and not countably compact in ZFC. It also shows that the
  Franklin–Rajagopalan space is neither paracompact nor Lindelöf and that the initial space is
  not paracompact.
- `TopologyByExample/Spaces/FranklinRajagopalanPowerNormal.lean`: the countable power
  `ℕ → FranklinRajagopalan` is normal in ZFC (`FranklinRajagopalanPower.instNormalSpace`), and so
  is its sum with `OnePoint RationalSequence`: disjoint closed sets have disjoint closures in the
  power of the one-point compactification, by pressing down on stationary sets of indices and a
  compactness lemma from the tower.
- `TopologyByExample/Spaces/FranklinRajagopalanInitial.lean`: the first `ω₁` levels `FR₁` of the
  Franklin–Rajagopalan space, in ZFC a separable, first countable, normal, zero-dimensional space
  that is not Lindelöf; countably (and sequentially) compact iff `𝔱 = ℵ₁`; not completely normal
  when `𝔠 < 2 ^ ℵ₁`. Its sum with `ℕ` is in `FranklinRajagopalanSums.lean`.
- `TopologyByExample/Spaces/PinchedCylinders.lean` joins successive marked lines
  of a cylinder at integer heights. It classifies the path components over a totally
  separated space and characterises normality of the quotient.
  `PinchedCylinderActions.lean` studies the action of height changes.
  `PinchedCylinderCuts.lean` and `PinchedCylinderComponents.lean` relate isolated
  points and unmarked lines to cut points, homogeneity and zeroth homology.
  `PinchedCylinderDimension.lean` bounds covering dimension using two closed pieces.
  `PinchedCylinderExamples.lean` applies the construction to the natural numbers,
  the rationals, the Cantor set and the first `ω₁` levels of the Franklin–Rajagopalan
  space. The last example gives the ZFC witness in
  `OpenProblems/Resolved/PinchedCylinderSolution.lean` for TBE-OP-11693.
- `TopologyByExample/Spaces/FranklinRajagopalanPoint.lean`: the Franklin–Rajagopalan space with a
  point at infinity on the integers: separable, sequentially compact, totally separated (so
  Urysohn), not regular, not compact, not first countable.
- `TopologyByExample/Spaces/FranklinRajagopalanPlank.lean`: `FR × FR⁺`, with `FR⁺` the one-point
  compactification: separable, sequentially compact, completely regular, Hausdorff, not normal (by
  the plank argument), not first countable (in ZFC).
- `TopologyByExample/Spaces/VaughanSpace.lean`: Vaughan's space `TopologyByExample.VaughanSpace`
  (Proc. AMS 1979), built in ZFC with an explicit coherent sequence: zero-dimensional, first
  countable, locally compact, ω-bounded (so countably compact and not separable), Hausdorff and
  not normal.
- `TopologyByExample/Spaces/RealLine.lean`: the real line `ℝ`: connected subsets are intervals,
  not a countable union of nowhere dense sets, contractible, and the other facts its page states.
- `TopologyByExample/Spaces/HalfOpenInterval.lean`: the interval `[0, 1)`
  (`Set.Ico (0 : ℝ) 1`): σ-compact, weakly locally compact, not compact, path connected and
  locally path connected; homeomorphic to `[0, ∞)`, with one-point compactification `[0, 1]`.
- `TopologyByExample/Spaces/Plane.lean`, `TopologyByExample/Spaces/ClosedHalfPlane.lean`: the
  plane `ℝ × ℝ` (minus a point it is path connected, so it is not homeomorphic to `ℝ`) and the
  closed half-plane `ℝ × [0, 1)`.
- `TopologyByExample/Spaces/Circle.lean`, `TopologyByExample/Spaces/Sphere.lean`,
  `TopologyByExample/Spaces/Torus.lean`: the circle `Circle` (locally path connected, the
  one-point compactification of `ℝ`, fundamental group `ℤ`), the sphere `S²` (path connected,
  locally path connected, the one-point compactification of the plane) and the torus
  `Circle × Circle`.
- `TopologyByExample/Spaces/CantorSet.lean`, `TopologyByExample/Spaces/HilbertCube.lean`,
  `TopologyByExample/Spaces/RealPower.lean`, `TopologyByExample/Spaces/RationalsPower.lean`,
  `TopologyByExample/Spaces/BaireMetricC.lean`: the countable powers `ℕ → Bool`,
  `ℕ → unitInterval`, `ℕ → ℝ`, `ℕ → ℚ` and `ℕ → WithDiscreteTopology ℝ`, with their own results
  (the Cantor set's universal properties, embeddings, the Baire metric).
- `TopologyByExample/Spaces/CocountableReals.lean`: the cocountable topology on `ℝ`.
- `TopologyByExample/Spaces/OddEven.lean`: the odd–even topology on `ℕ` is the product of the
  discrete `ℕ` with the two-point indiscrete space; the deleted integer topology on `ℝ \ ℤ` is the
  product of the discrete `ℤ` with the indiscrete `(0, 1)`.
- `TopologyByExample/Spaces/OpcRationals.lean`: the one-point compactification `OnePoint ℚ`:
  every neighbourhood of `∞` is dense, so it is strongly connected and not semiregular, and `∞`
  is a dispersion point.
- `TopologyByExample/Spaces/OmegaOnePlusOne.lean`: `[0, ω₁] = OnePoint OmegaOne`: the ordinal space
  `ω₁ + 1`, linearly orderable, not first countable; continuous maps on `ω₁` are eventually
  constant and extend to it, and it is the Stone–Čech compactification of `ω₁`.
- `TopologyByExample/Spaces/TychonoffPlank.lean`: the Tychonoff plank
  `OnePoint OmegaOne × Set.Iio (ω + 1)`: the deleted plank is an open subspace that is not
  normal, so the plank is not completely normal.
- `TopologyByExample/Spaces/OmegaOneTimesSuccessor.lean`: `ω₁ × [0, ω₁]` is not normal.
- `TopologyByExample/Spaces/AppertSpace.lean`: Appert space, `ℕ` with `0` the only non-isolated
  point, whose neighbourhoods are the sets of density one containing it.
- `TopologyByExample/Spaces/ArensSpace.lean`: Arens's space `S₂`.
- `TopologyByExample/Spaces/Brooms.lean`: the infinite broom and the closed infinite broom.
- `TopologyByExample/Spaces/CircleTwoOrigins.lean`: the circle with two origins, the one-point
  compactification of the line with two origins.
- `TopologyByExample/Spaces/CompactComplement.lean`: the compact complement topology on `ℝ`.
- `TopologyByExample/Spaces/DeletedTychonoffPlank.lean`: the deleted Tychonoff plank,
  pseudocompact and not countably compact.
- `TopologyByExample/Spaces/DivisorTopology.lean`: the divisor topology on `{2, 3, 4, …}`.
- `TopologyByExample/Spaces/Earring.lean`: the Hawaiian earring.
- `TopologyByExample/Spaces/EitherOr.lean`: the either–or topology on `[-1, 1]`, homeomorphic to
  the sum of the excluded point topology on `ℝ` and the two-point discrete space.
- `TopologyByExample/Spaces/FreeUltrafilterTopology.lean`: the ultrafilter topology on `ℕ` of a
  (free) ultrafilter.
- `TopologyByExample/Spaces/IndiscreteSums.lean`: the sums of a point and of two copies of the
  two-point indiscrete space.
- `TopologyByExample/Spaces/InterlockingInterval.lean`: the interlocking interval topology.
- `TopologyByExample/Spaces/BinaryPrefix.lean` gives the upper set topology on finite binary words.
- `TopologyByExample/CountableSpaces.lean` collects the constructions and criteria for the countable T₀ study in one import.
- `TopologyByExample/Spaces/RootedFork.lean` and `SharedUltrafilter.lean` give countable semiregular examples with shared isolated points.
- `TopologyByExample/Theorems/FiniteLocalCover.lean` gives a paracompactness criterion for Lindelöf spaces using finite covers of neighbourhood closures.
- `TopologyByExample/Spaces/SelectorLadder.lean` constructs a countable scattered Fréchet–Urysohn space with connected neighbourhoods but no path to its tip.
- `TopologyByExample/Spaces/CofiniteSpokes.lean` constructs a coherent T₁ space with compact open neighbourhoods and a point with no compact closed neighbourhood.
- `TopologyByExample/Spaces/KirchPrivateTree.lean` gives a coherent product using the Kirch space.
- `TopologyByExample/Spaces/UltrafilterBlockTree.lean` uses a free ultrafilter in place of the cofinite filter on each block.
- `TopologyByExample/Spaces/CompactChainFan.lean` with `CompactChainFanConnected`, `CompactChainFanCover` and `CompactChainFanLimits` studies fans of chains. `CompactChainFanCofinite` and `CompactChainFanRational` give two choices of block.
- `TopologyByExample/Spaces/DyadicBouquet.lean` joins countably many dyadic trees with a common neighbourhood condition.
- `TopologyByExample/Spaces/CompactLeafLimit.lean` adds a limit at infinity to the rational duplicate.
- `TopologyByExample/Theorems/DispersionCompact.lean` proves focal point criteria for countable biconnected spaces.
- `TopologyByExample/Theorems/DoubleLayer.lean`, `DoubleLayerCompact` and `DoubleLayerRegular` provide the two-sheet construction used in `DoubleLower`.
- `TopologyByExample/Spaces/OrdinalTipTree.lean` defines a binary tree with branches indexed by the countable ordinals and the order topology on its tips. In `OrdinalTipTree/`, `Closed` shows that the tips and the rays are closed, `Levels` that all lower levels are finite, and `Bounds` that the tree has a countable dispersion set and is not contractible. `Maps` and `Radial` contract all maps from first-countable locally connected spaces, and `Weak` deduces that the tree is weakly contractible.
- `TopologyByExample/Spaces/ShrinkingTreeWedge.lean` adds a convergent sequence to a union of trees of ultrafilter blocks.
- `TopologyByExample/Spaces/ParityTree.lean` defines the parity tree. `ParityTreeBasis`, `ParityTreeLocal`, `ParityTreeLimits`, `ParityPath` and `ParityTreePoints` prove the neighbourhood, compactness, connectedness, coherence and path results.
- `TopologyByExample/Spaces/RayTip.lean` adjoins a limit to the isolated vertices of a Khalimsky ray.
- `TopologyByExample/Spaces/GolombFanCells.lean` and `GolombFan.lean` build a fan over the Golomb plane.
- `TopologyByExample/Theorems/LeafLimit.lean` gives a topology with a limit of private leaves.
- `TopologyByExample/Theorems/FiniteLowerCovers.lean` treats point-finite refinements, countable bases and the closed singleton embedding.
- `TopologyByExample/Theorems/SequentialLower.lean` proves sequentiality of products with a countable locally compact sequential factor and of finite lower hyperspaces.
- `TopologyByExample/Spaces/MarkedRationals.lean` studies compact sets and convergence at a dispersion point.
- `TopologyByExample/Theorems/OnePointIsolated.lean` characterises isolated points in a one-point compactification.
- `TopologyByExample/Spaces/PuncturedRows.lean` constructs two spaces with dispersion points and compact neighbourhoods.
- `TopologyByExample/Theorems/UpperVietorisFiniteBasis.lean`, `UpperVietorisFiniteCompact.lean` and `UpperVietorisFiniteLocal.lean` treat the upper topology on nonempty finite sets.
- `TopologyByExample/Theorems/FiniteLower.lean` and `PrivateLimits.lean` give the lower construction and a criterion used in `Spaces/PrivateFiniteLower.lean`.
- `TopologyByExample/Theorems/KCAlexandrovProduct.lean` proves coherence for products of KC spaces with coherent Alexandrov spaces.
- `TopologyByExample/Spaces/DispersionWedges.lean` studies dispersion points and regular open neighbourhoods in two wedges.
- `TopologyByExample/Spaces/BranchTip.lean` studies the tree with a generic tip. Its private extension and convergence properties are treated in `BranchTipCoherence` and `BranchTipMore`.
- `TopologyByExample/Spaces/SplitSpokes.lean` studies row and colour limits of isolated points.
- `TopologyByExample/Theorems/PrivateKC.lean` treats compact sets in private extensions over KC spaces.
- `TopologyByExample/Theorems/CoherentAlexandrovProduct.lean` studies products via ultrafilter limits.
- `TopologyByExample/Theorems/CompactLeaves.lean` and `SequentialOnePoint.lean` give semiregularity and sequentiality criteria for one-point compactifications.
- `TopologyByExample/Theorems/SemiregularBaire.lean` proves density of isolated points for countable weakly locally compact semiregular T₁ spaces.
- `TopologyByExample/Spaces/UpperFaces.lean` studies the upper topology on nonempty finite subsets of the natural numbers.
- `TopologyByExample/Theorems/ExtremalCover.lean` gives a local path criterion for scattered extremally disconnected spaces.
- `TopologyByExample/Theorems/FiniteSupportLocal.lean` studies neighbourhoods of vertices in the finite support extension.
- `TopologyByExample/Theorems/SupportHomotopy.lean` proves weak contractibility of finite support
  extensions of zero-dimensional T₁ spaces and gives an obstruction to semilocal contractibility.
- `TopologyByExample/Spaces/CofiniteTree.lean` defines the tree of cofinite blocks. Its topology, compact sets, sequences and covering properties are treated in `CofiniteTreeBasis`, `CofiniteTreeCompact`, `CofiniteTreeSequences` and `CofiniteTreeCovers`. The module `ConeTree` studies the coarser topology based on full cones.
- `TopologyByExample/Spaces/DyadicTree.lean` defines the dyadic trees of integer lines. The modules `DyadicDispersion`, `DyadicRefinement`, `DyadicCover` and `DyadicRegular` treat their dispersion point, paracompactness and semiregularity. The modules `DyadicCompact`, `DyadicSequences`, `DyadicCofinite` and `DyadicDiagonal` study compact sets and sequences for the ultrafilter and cofinite cases.
- `TopologyByExample/Theorems/CompactComponents.lean` proves compactness of components in countable normal metacompact spaces.
- `TopologyByExample/Spaces/DescendingComb.lean` gives a semiregular completely normal descending chain with private leaves.
- `TopologyByExample/Spaces/DescendingTwoArms.lean` gives a σ-compact σ-discrete pseudonormal space that is not normal.
- `TopologyByExample/Spaces/ThickFan.lean`, `ThickLimits.lean` and `ThickSpines.lean` study pseudocompact fans with a filter on the row limits.
- `TopologyByExample/Spaces/BranchPair.lean`, `BranchCover.lean` and `BranchFacts.lean` give a non-Hausdorff Fréchet–Urysohn space with KC square.
- `TopologyByExample/Spaces/FanCover.lean` studies compact sets, covers and sequences in the Khalimsky fan.
  `KhalimskyFanFixedPoint.lean` proves the fixed-point property.
- `TopologyByExample/Spaces/SharedUnbounded.lean` constructs an unbounded continuous function on the shared ultrafilter space.
- `TopologyByExample/Theorems/CofiniteRow.lean` adds a common convergent sequence to a space.
- `TopologyByExample/Theorems/RightAttachment.lean` adds rational shadows and a tip, with transfers in `RightCompact`, `RightDispersion`, `RightRegular`, `RightSequence` and `RightSize`.
- `TopologyByExample/Theorems/FiniteLeafExtension.lean` attaches a sequence to each point, with transfers in `FiniteLeafCovers` and `FiniteLeafSequences`.
- `TopologyByExample/Theorems/PrivateExtension.lean` adjoins two isolated leaves over each point. The modules `PrivateConvergence`, `PrivatePaths`, `PrivateCovers`, `PrivateSeparation` and `PrivateCoherence` treat its transfer properties.
- `TopologyByExample/Theorems/PrivateStar.lean` adds a root to the private extension, with properties in `StarBasic`, `StarCovers`, `StarCoherent` and `StarTransfers`.
- `TopologyByExample/Theorems/OpenExtensionRegular.lean` characterises semiregularity of an open extension. `MoreCoherentProducts.lean` treats coherence in products, and `AlexandrovSequences.lean` treats sequentiality and the Fréchet–Urysohn property of products with an Alexandrov factor.
- `TopologyByExample/Theorems/CoherentSeparation.lean` proves Hausdorff separation for countable coherent semiregular locally compact T₁ spaces.
- `TopologyByExample/Theorems/ScatteredLocalPaths.lean` proves that local connectedness in a first-countable scattered space implies local path connectedness.
- `TopologyByExample/Theorems/WedgeRegular.lean` and `WedgeNonregular.lean` treat isolated points and regular open sets in closed-point wedges.
- `TopologyByExample/Theorems/SharedExtension.lean` defines the shared extension, with transfers in `SharedBase`, `SharedCompact`, `SharedNoncoherent`, `SharedLimits` and `SharedSequences`.
- `TopologyByExample/Theorems/SupportLocal.lean`, `SupportMore` and `SupportTrace` treat local properties, sequences and compact subsets of finite support extensions.
- `TopologyByExample/Spaces/BranchMAD.lean` constructs a countable sequential Noetherian T₁ space failing Fréchet–Urysohn, using the tree lemma in `TopologyByExample/Theorems/PrefixEscape.lean`.
- `TopologyByExample/Spaces/UltrafilterFaces.lean` separates local connectedness from local path connectedness on a countable semiregular scattered space.
- `TopologyByExample/Spaces/CountableSupports.lean` gives separation and size results for finite support extensions.
- `TopologyByExample/Theorems/CountableKernels.lean` constructs closed discrete kernels in countable submetacompact T₀ spaces.
- `TopologyByExample/Theorems/NormalLocalBase.lean` gives principal neighbourhoods and countable local bases under complete normality.
- `TopologyByExample/Theorems/CountableCompactScattered.lean` proves scatteredness for countable totally disconnected spaces with compact neighbourhoods.
- `TopologyByExample/Theorems/PointFiniteClopens.lean` proves that a compact space is scattered if a point-finite family of clopen sets separates its points.
- `TopologyByExample/Theorems/WedgeSequences.lean` transfers nontrivial convergent sequences from a summand to a wedge sum.
- `TopologyByExample/Theorems/LocalExtremal.lean` and `PseudoExtremal.lean` give two criteria for local connectedness of extremally disconnected spaces.
- `TopologyByExample/Spaces/KhalimskyLine.lean`: the Khalimsky (digital) line.
  `KhalimskyLineHomeomorphisms.lean` shows that its homeomorphisms are determined by the
  images of two neighbours.
- `TopologyByExample/Spaces/LongRay.lean`, `TopologyByExample/Spaces/LongLine.lean`: the long ray,
  the open long ray, the closed long ray (`OnePoint LongRay`) and the long line.
- `TopologyByExample/Spaces/MetricFan.lean`, `TopologyByExample/Spaces/SequentialFan.lean`,
  `TopologyByExample/Spaces/OpcSequentialFan.lean`: the metric fan, the sequential fan `S_ω`, and
  their common one-point compactification.
- `TopologyByExample/Theorems/SwapsAndSeparation.lean`: transpositions of isolated points as compact-open
  tests in KC spaces. `FanHomeomorphisms.lean` shows that composition is discontinuous on the
  homeomorphism group of the compactified sequential fan, although inversion is continuous.
- `TopologyByExample/Theorems/IsolatedFibres.lean` replaces isolated points by spaces, and
  `InvariantFibreTests.lean` treats homeomorphisms preserving the fibres.
  `Spaces/FanOfDistinctStars.lean` and `DistinctStarActions.lean` replace the isolated points of the
  compactified fan by stars of different sizes, which makes composition continuous.
- `TopologyByExample/Theorems/ScatteredCompactTests.lean`: the compact-open group theorem for scattered
  P-spaces.
- `TopologyByExample/Spaces/MichaelLine.lean`,
  `TopologyByExample/Spaces/MichaelLineTimesIrrationals.lean`: the Michael line, and its product
  with the irrationals (`ℕ → ℕ`), which is not countably paracompact.
- `TopologyByExample/Spaces/ModifiedFort.lean`: the modified Fort space.
- `TopologyByExample/Spaces/NestedInterval.lean`: the nested interval topology on `(0, 1)`,
  homeomorphic to the product of the right order topology on `ℕᵒᵈ` with an indiscrete space.
- `TopologyByExample/Spaces/NiemytzkiPlane.lean`: the Niemytzki (Moore) plane.
- `TopologyByExample/Spaces/OpcArensFort.lean`: the one-point compactification of the Arens–Fort
  space is not semiregular.
- `TopologyByExample/Spaces/OpcRationalsSquare.lean`: the square of `OnePoint ℚ` is not
  semiregular.
- `TopologyByExample/Spaces/OverlappingInterval.lean`: the overlapping interval topology on
  `[-1, 1]`.
- `TopologyByExample/Spaces/PosetTwoZeros.lean`: a poset with two zeros, with its upper set
  topology.
- `TopologyByExample/Spaces/PrimeIdealTopology.lean`: the prime ideal topology `PrimeSpectrum ℤ`.
- `TopologyByExample/Spaces/Pseudocircle.lean`: the pseudocircle.
- `TopologyByExample/Spaces/SimpleProducts.lean`: products of simple spaces: the Sierpiński square,
  the discrete `ℕ` times Sierpiński space (the Hjalmar Ekdal topology), and the right order
  topology on `ℝ` times the discrete `ℝ`.
- `TopologyByExample/Spaces/SineCurves.lean`: the topologist's sine curve, its closed and extended
  forms, and the Warsaw circle.
- `TopologyByExample/Spaces/SingleUltrafilter.lean`: the single ultrafilter space, `ℕ` with one
  point added whose neighbourhoods are given by an ultrafilter.
- Batch 3 of grid completion, `TopologyByExample/Spaces/`:
  - `AlexandroffPlank.lean`, `ThomasPlank.lean`, `DeletedDieudonnePlank.lean`, `DieudonnePlank.lean`:
    the Alexandroff, Thomas, deleted Dieudonné and Dieudonné planks (through
    `Theorems/DeletedProduct.lean`).
  - `AlexandroffSquare.lean`: the Alexandroff square. `AlexandroffDuplicate.lean`: the general Alexandroff duplicate
    `AlexandroffDuplicate Y`, its basic open blocks and compactness.
    `ConcentricCircles.lean`: concentric circles, the duplicate of the circle. `StrongParallelLine.lean`: the
    strong parallel line topology, with lemmas on the double arrow space.
  - `AlteredLongRay.lean`, `LongCircle.lean`: the altered long ray and the long circle (the
    one-point compactification of the long line). `OmegaOnePlusOnePlusReverseOmega.lean`: the
    ordered space `ω₁ + 1 + ω*`. `CofiniteLeftRayOmegaOne.lean`: the join of the cofinite and left
    ray topologies on `ω₁`. `OmegaOnePlusOneDoubledEndpoint.lean`: `[0, ω₁]` with its endpoint
    doubled.
  - `ArensPlane.lean` (the generic Arens plane topology), `ArensSquare.lean`,
    `ScottArensSquare.lean`, `SimplifiedArensSquare.lean`: the Arens squares.
    `IrregularLattice.lean`: the irregular lattice topology. `ArithmeticProgression.lean` (the
    arithmetic progression topologies), `GolombSpace.lean`, `KirchSpace.lean`: the Golomb and Kirch
    spaces. `IrrationalSlope.lean`: the irrational slope topology.
  - `ButterflySpace.lean`, `RationalTangentDisc.lean`: the butterfly space and the rational tangent
    disc topology. `DeletedDiscs.lean` (discs with part of a horizontal diameter deleted),
    `DeletedDiameter.lean`, `DeletedRadius.lean`: the deleted diameter and deleted radius
    topologies. `HalfDisc.lean`: the half-disc topology. `RadialPlane.lean`: the radial plane.
  - `RadialLayers.lean` embeds a zero-dimensional space in a countable-dimensional pseudoradial
    extension and applies the construction to the Stone–Čech compactification of the naturals.
    `OrdinalLayers.lean` uses ordinal intervals in the layers to obtain compact generation too.
    `UpperChain/OrdinalLayers.lean` removes isolated points by placing a Scott chain above them.
    `OrderedTags.lean` makes a space rigid with two discrete layers.
    `UpperChain/Tagged.lean` uses this construction below the chain for the compact-open group.
    `OrdinalTree/` separates the intervals by parent and uses clopen tests to obtain coherence.
    `UpperChain/Forest.lean` puts this extension below a Scott chain.
    `IncidenceTags.lean` uses finite incidences to preserve coherence while making the space rigid.
    `UpperChain/TaggedForest.lean` combines this with the compact-open group construction.
  - `SeparableExtension/` forces continuous real functions to be constant while preserving
    singular homology and fundamental groups. `PseudoRay.lean` applies this to the Higman ray.
  - `DyadicTelescope/` embeds the telescope of a degree-two map on the five-sphere in
    Euclidean space. Compact supports detect the strict growth of integral homology.
  - `RealExtensions.lean`: extensions of the real line (indiscrete, pointed and discrete, by the
    rationals or the irrationals) and the rational extension of the plane.
    `CountableComplementExtension.lean`, `DeletedSequenceOfIntervals.lean`,
    `RealsCocountablePoint.lean`: the countable complement extension topology, the deleted sequence
    of intervals topology and the real line with a cocountable point.
  - `ConvergingSequenceNonHausdorff.lean`, `FortissimoSierpinski.lean`, `TwoLimitLattice.lean`:
    a convergent sequence of non-Hausdorff compact spaces, the fortissimo space glued to the
    Sierpiński space, and a lattice with two limit points.
  - `Telophase.lean`, `ModifiedTelophase.lean`, `EverywhereDoubledLine.lean`,
    `DoubleOriginPlane.lean`: the telophase and modified telophase spaces, the everywhere doubled
    line and the double origin plane (through `Theorems/TwinPoints.lean`).
  - `KnasterKuratowskiFan.lean`: the Knaster–Kuratowski fan and the punctured fan.
    `NestedRectangles.lean`, `NestedAngles.lean`, `InfiniteCage.lean`, `WheelDetachedSpokes.lean`,
    `IntegerBroom.lean`: nested rectangles, nested angles, the infinite cage, the wheel with
    detached spokes and the integer broom.
  - `PostOfficeMetric.lean`, `RadialMetric.lean`, `RadialInterval.lean`,
    `CountableBouquetOfCircles.lean`: the post office and radial metrics, the radial interval
    topology and the countable bouquet of circles. `RealProjectivePlane.lean`: the real projective
    plane.
  - `StrongUltrafilter.lean`, `KatetovSubspace.lean`: the strong ultrafilter topology and Katětov's
    subspace of `βℕ`.
- `TopologyByExample/Theorems/Compactness.lean`: compactness, σ-compactness, countable and
  sequential compactness and weak local compactness of `X ⊕ Y` (iff both summands); countable
  spaces are σ-compact; Lindelöf weakly locally compact spaces are σ-compact; countably compact
  spaces are limit point compact; separable ω-bounded spaces are compact; compactness,
  σ-compactness and weak local compactness of binary products of nonempty spaces, and
  compactness of `ℕ → X`; a union of two sequentially compact sets is sequentially compact; a
  countable compact space is sequentially compact.
- `TopologyByExample/Theorems/ConeIntegers.lean`: the cone topology on `ℤ` (basic open sets
  `j + 2 ^ m ℕ`): Hausdorff, with jointly continuous addition; its compact sets are bounded below
  and closed under finite unions, intersections and translation.
- `TopologyByExample/Theorems/Connectedness.lean`: path connectedness without nonemptiness
  (`PathPreconnectedSpace`) and the implications between the connectedness properties that
  Mathlib lacks: totally disconnected ⇒ T₁; preconnected (or locally connected) and totally
  disconnected ⇒ discrete; preconnected and zero-dimensional ⇒ indiscrete; locally connected and
  zero-dimensional ⇒ Alexandrov-discrete ⇒ locally path connected; preconnected and locally path
  connected ⇒ path connected; a point whose closure is everything gives path and local path
  connectedness; transfers along maps; preirreducible ⇒ locally connected; densely ordered
  conditionally complete orders are locally connected, well orders totally separated; connected
  (path connected) linearly orderable spaces are locally connected (locally path connected).
- The [crossing theorems](TopologyByExample/Theorems/Crossing/) include a compact lift lemma
  in ZFC. Under OCA, a locally connected perfectly normal compact Hausdorff space is locally
  path connected iff any two nonempty open subsets of a connected open set can be met by
  one connected second-countable subspace of that set. This criterion also holds in
  each open subspace. Under OCA and MA(ℵ₁), a continuous map to a metrizable space
  suffices for local path connectedness if no fibre contains an uncountable family of
  pairwise disjoint nondegenerate subcontinua.
- `TopologyByExample/Theorems/CofiniteTopology.lean`: the cofinite topology on any type: maps with
  closed fibres into it are continuous; with at least continuum many points it is path connected
  and locally path connected; it is sequentially compact; on an infinite type separable and not
  Hausdorff, connected and locally connected; on an uncountable type not first countable; on a
  countable type first and second countable, with only constant paths. These are the values and
  results of the family of cofinite topologies in `../content/families/cofinite-topology/`. On an
  infinite type it is hyperconnected with no isolated point; on an uncountable one it is of second
  category.
- `TopologyByExample/Theorems/HomeomorphInvariance.lean`: every property of the content is invariant
  under homeomorphism, each as `TopologyByExample.Homeomorph.<name>_iff (e : X ≃ₜ Y) : P X ↔ P Y`
  (the properties' `lean_invariant`; orderability transfers the order along the homeomorphism); and a
  space with at most one point is homeomorphic to `Empty` or `Unit`
  (`nonempty_homeomorph_empty_or_unit_of_subsingleton`), including the properties of
  `Theorems/GridProperties.lean`.
- `TopologyByExample/Theorems/ExtensionBiconnected.lean`: a connected space is biconnected
  whenever its open extension is biconnected.
- `TopologyByExample/Theorems/CountablyCompactRegular.lean`: a first countable, countably compact
  Hausdorff space is regular (`regularSpace_of_firstCountableTopology_of_countablyCompactSpace`).
- `TopologyByExample/Theorems/KatetovSequence.lean`: the nondiscrete Fréchet–Urysohn
  and first-countable specializations of Katětov’s obstruction, in both factor orientations.
- `TopologyByExample/Theorems/Katetov.lean`: Katětov's theorem: if `X × Y` is completely normal
  and `Y` has a nontrivial convergent sequence, every closed set of `X` is a Gδ; so `X × Y` is not
  completely normal when `X` is not perfectly normal.
- `TopologyByExample/Theorems/LowerSetTopology.lean`: Mathlib's lower set topology: convergence,
  Lindelöf and compact iff a countable (finite) cofinal set, sequential compactness, normality
  (upward directed), T₀ and complete normality (partial and linear orders), separability.
- `TopologyByExample/Theorems/PlankNotNormal.lean`: the plank argument: the product of `X` with a
  Hausdorff `Y` is not normal when the graph of a map `X → Y` and a horizontal line cannot be
  separated by convergent sequences; so `W × (W + 1)` is not normal for a well order `W` with no
  maximum whose countable sets are bounded.
- [Boundary bumping](TopologyByExample/Theorems/BoundaryBumping.lean). In a Hausdorff space,
  let a preconnected set `D` meet the complement of an open set `U`. If a compact set `K`
  contains `D ∩ U`, every component of `K` meeting `D` also meets the complement of `U`.
- [Sierpiński's theorem](TopologyByExample/Theorems/ForcingBaseTwin092.lean). A compact
  preconnected subset of a Hausdorff space covered by countably many pairwise disjoint
  closed sets meets at most one of them. Hence a countable T₁ space has only constant paths.
- `TopologyByExample/Theorems/CountableChainCondition.lean`: the countable chain condition;
  separable spaces satisfy it; continuous images and open subspaces inherit it.
- [Banach and Fréchet spaces](../notes/banach-spaces/library.md). In
  `TopologyByExample/Theorems/Banach/`, start with `Classification` for Banach spaces and
  `General/Classification` for Fréchet spaces of arbitrary density. `General/Powers` classifies
  Cartesian powers and `General/PowerMaps` compares embeddings, retracts and product absorption.
  `CompactConvex`, `AndersonKadec` and `FrechetSpace` are the separable route through the Hilbert cube.
  The [guide](../notes/banach-spaces/library.md) also covers closed embeddings, extension,
  sequence spaces, weak compactness, duality, selections and group representations.
- In `TopologyByExample/Theorems/BanachCK/`, `GeneralClassification` and `VectorClassification`
  compare the homeomorphism types of supremum-norm function spaces. `BanachStone` treats linear
  isometries and `PsiPowerTypes` compares linear, bi-Lipschitz and dual types of finite powers.
  Miljutin's theorem gives `C(K, ℝ) ≃L C(ℕ → Bool, ℝ)` for every
  uncountable compact metrizable `K` (`Miljutin.lean`), an elementary write-up of the classical
  argument: complemented embeddings and the Pełczyński decomposition method (`Complemented.lean`,
  `Decomposition.lean`), the `c₀` calculus (`C0Sum.lean`, `OnePointProduct.lean`), functoriality
  of `C(K)` (`ContinuousFunctions.lean`), a Dugundji-type extension operator
  (`ExtensionOperator.lean`) and Miljutin's averaging operator built from redundant binary
  expansions with digits `{0, 1, 2}` (`MilutinDigits.lean`, `MilutinStages.lean`,
  `MilutinAveraging.lean`). `Theorems/CountableMetrizableTotallyDisconnected.lean` shows countable
  metrizable spaces are totally disconnected.
- `TopologyByExample/Theorems/GridProperties.lean`: the definitions of the grid's later properties
  that Mathlib lacks (functionally Hausdorff, semiregular, pseudocompact, locally relatively
  compact, countably paracompact, ultraconnected, strongly connected, totally path disconnected,
  scattered; secondary: has an isolated point, sequentially discrete), regular open sets, the values
  on spaces with at most one point and on indiscrete spaces, and the tactic `subsingleton_space`.
- `TopologyByExample/Theorems/SeparationVariants.lean`: functional Hausdorffness and
  semiregularity among the separation axioms (completely regular T₀ ⇒ functionally Hausdorff ⇒ T₂½;
  regular ⇒ semiregular; hyperconnected semiregular spaces are indiscrete) and under the separation
  quotient.
- `TopologyByExample/Theorems/CompactnessVariants.lean`: limit point compactness,
  pseudocompactness, local relative compactness and σ-local compactness: countably compact ⇒
  pseudocompact; T₁ limit point compact ⇒ countably compact; normal pseudocompact ⇒ limit point
  compact; an infinite closed set of isolated points prevents pseudocompactness; local relative
  compactness against weak local compactness (equal under R₁).
- `TopologyByExample/Theorems/Paracompactness.lean`: paracompactness and countable
  paracompactness: compact and metrizable spaces are paracompact; regular Lindelöf ⇒ paracompact;
  Lindelöf countably paracompact ⇒ paracompact; paracompact countably compact ⇒ compact;
  paracompact ccc ⇒ Lindelöf; one direction of Ishikawa's characterisation; Jones's lemma for
  countable paracompactness; a countably compact closed set with isolated points elsewhere gives
  countable paracompactness; closed subspaces.
- `TopologyByExample/Theorems/Category.lean`: complete metrizability, Baire spaces and second
  category: weakly locally compact metrizable ⇒ completely metrizable; countably compact regular
  ⇒ Baire; Baire spaces from finer topologies, from dense open Baire subspaces and from a point
  whose closure is everything; an isolated point gives second category; a countable
  T₁ space of second category has an isolated point; the empty space is meagre in itself, the
  one-point space is not.
- `TopologyByExample/Theorems/ConnectednessExtremes.lean`: hyperconnected, ultraconnected and
  strongly connected spaces: hyperconnected or ultraconnected ⇒ strongly connected ⇒ connected and
  pseudocompact; hyperconnected ⇒ ccc and extremally disconnected; ultraconnected ⇒ path connected,
  normal and limit point compact; normal strongly connected ⇒ ultraconnected; the separation axioms
  collapse them to indiscreteness or at most one point.
- `TopologyByExample/Theorems/Disconnectedness.lean`: discrete, scattered, extremally disconnected
  and totally path disconnected spaces: scattered ⇒ T₀; scattered T₁ ⇒ totally disconnected;
  hereditarily Lindelöf scattered ⇒ countable; totally disconnected ⇒ totally path disconnected ⇒
  T₁; extremally disconnected Hausdorff spaces have no nontrivial convergent sequences.
- `TopologyByExample/Theorems/CountableExtent.lean`: countable extent (every uncountable set has
  an accumulation point; equivalently, closed discrete sets are countable); Lindelöf spaces have
  it; a discrete space with countable extent is countable.
- `TopologyByExample/Theorems/Indiscrete.lean`: indiscrete spaces are perfectly normal and
  preconnected, and not T₀ with two points; their open sets, and every map into one is continuous
  and every filter converges to every point.
- `TopologyByExample/Theorems/NyikosPower.lean`: the countable power of a first countable,
  separable, countably compact, noncompact Hausdorff space is again one, and is not weakly
  locally compact.
- `TopologyByExample/Theorems/OmegaBounded.lean`: ω-bounded spaces (stated as
  `∀ s : Set X, s.Countable → IsCompact (closure s)`) are countably compact; products of
  ω-bounded spaces are ω-bounded; a linear order with a least element, closed rays and compact
  closed intervals whose countable sets are bounded above is ω-bounded.
- `TopologyByExample/Theorems/OrdConnectedCofinal.lean`: first countability of order-connected
  subsets of linear orders with countable cofinal and coinitial sets.
- `TopologyByExample/Theorems/OrderEndpoints.lean`: in a separable densely ordered space only
  countably many points outside a set are one-sided endpoints of intervals inside it.
- `TopologyByExample/Theorems/OrderJumps.lean`: the two sides of a jump `c ⋖ d` are clopen in
  the order topology, so a linear order with jumps between any two points is totally separated.
- `TopologyByExample/Theorems/OrderTopology.lean`: linearly orderable and completely linearly
  orderable spaces; first countability criteria for order topologies (including
  `firstCountableTopology_of_countable_Iio`, for orders with successors and countable initial
  segments, such as `ω₁`); countable covers by half-open intervals.
- `TopologyByExample/Theorems/ProdLex.lean`: lexicographic products `α ×ₗ β` of linear orders:
  every subset of a product of complete linear orders has a least upper bound and a greatest
  lower bound (`ProdLex.exists_isLUB_and_exists_isGLB`), so the product is a complete linear
  order; first countability of the order topology; failure of the countable chain condition and
  of separability when `α` is uncountable.
- `TopologyByExample/Theorems/SecondCountable.lean`: the topology generated by two second
  countable topologies on the same type is second countable.
- `TopologyByExample/Theorems/SeparationQuotient.lean`: the separation (T₀) quotient inherits
  first countability, separability and countable compactness; a space is compact, or normal, if
  and only if its separation quotient is (`SeparationQuotient.compactSpace_iff`,
  `SeparationQuotient.normalSpace_iff`); a regular space that is not normal is not compact
  (`TopologyByExample.not_compactSpace_of_not_normalSpace`).
- `TopologyByExample/Theorems/Separation.lean`: implications between the separation axioms that
  Mathlib proves only anonymously or through chains (T₁, regular, perfectly normal ⇒ R₀; T₀ ∧
  regular ⇒ T₂½; totally separated ⇒ T₂½; Urysohn's lemma in unbundled forms); regular hereditarily Lindelöf ⇒ perfectly
  normal; Lindelöf perfectly normal ⇒ hereditarily Lindelöf ⇒ ccc; countable normal T₁ ⇒
  perfectly normal; regular weakly locally compact ⇒ completely regular; perfectly normal with a
  countably compact or weakly locally compact neighbourhood of each point ⇒ first countable;
  normality from a continuous map into a normal space (so retracts of normal spaces are normal);
  Jones's lemma for completely normal separable spaces.
- `TopologyByExample/Theorems/SeqCompactProduct.lean`: countable products of sequentially
  compact spaces are sequentially compact (the diagonal argument); binary products too.
- `TopologyByExample/Theorems/Towers.lean`: almost inclusion `s ⊆* t` and towers on `ℕ`
  (`IsTower`): the diagonal lemma (countable directed almost decreasing families have infinite
  pseudo-intersections), countable sets of indices of a tower are bounded, restriction along
  cofinal maps.
- `TopologyByExample/Theorems/WellOrder.lean`: in a well order every nonempty bounded-above set
  has a least upper bound and every nonempty set a greatest lower bound; successors are isolated;
  a well order without maximum whose countable sets are bounded is not perfectly normal.
- `TopologyByExample/Theorems/WithTopology.lean`: `Countable` and `Nontrivial` instances for
  Mathlib's `WithTopology X t`.
- `TopologyByExample/Theorems/SmallClasses.lean`: almost discrete, hereditarily connected and
  anticompact spaces (with Mathlib's Alexandrov spaces): their implications (among them: first
  countable almost discrete T₁ ⇒ completely metrizable; almost discrete and not semiregular ⇒
  extremally disconnected; completely normal hyperconnected ⇒ hereditarily connected), invariance
  under homeomorphism, and the tactics `nonempty_of_literal` and `nontrivial_of_literal` used by the
  side conditions.
- `TopologyByExample/Theorems/OnePointCompactification.lean`: points all of whose neighbourhoods
  are dense (continuous maps to Hausdorff spaces are constant; not semiregular); when the
  one-point compactification is connected; the one-point compactification of a first countable
  space is sequentially compact.
- `TopologyByExample/Theorems/OnePointWithTop.lean`: the one-point compactification of a well
  order `W`, or of a conditionally complete linear order with a least element, is `WithTop W`.
- `TopologyByExample/Theorems/AlexandrovSpaces.lean`: Alexandrov spaces and upper and lower set
  topologies: scatteredness, T₀, finiteness of compact sets; a topology generated by a point-finite
  family is Alexandrov; a second countable Alexandrov T₀ space is countable.
- `TopologyByExample/Theorems/OrderIntervals.lean`: a closed interval of a conditionally complete
  linear order with a countable order-dense subset is order-isomorphic and homeomorphic to
  `[0, 1]`; path connectedness and first countability from such sets; conditionally complete
  linear orders from least upper bounds; further facts about order topologies.
- `TopologyByExample/Theorems/LexicographicSum.lean`: least upper bounds and countable order-dense
  sets in lexicographic sums `α ⊕ₗ β`.
- `TopologyByExample/Theorems/LinesWithOrigins.lean`: `WithOrigins X p I`, `X` with the point `p`
  replaced by one origin for each `i : I`, and the family of lines with several origins
  (`LineWithOrigins I`).
- `TopologyByExample/Theorems/CocountableTopology.lean`: the cocountable topology
  `CocountableTopology X` on any type, and its theory on an uncountable set.
- `TopologyByExample/Theorems/ParticularPointTopologies.lean`,
  `TopologyByExample/Theorems/ExcludedPointTopologies.lean`,
  `TopologyByExample/Theorems/FortSpaces.lean`,
  `TopologyByExample/Theorems/FortissimoSpaces.lean`,
  `TopologyByExample/Theorems/CountableOrdinalSpaces.lean`,
  `TopologyByExample/Theorems/RightOrderTopologies.lean`: the theory of the families of particular
  point topologies (`ClosedExtension X` for discrete `X`), excluded point topologies
  (`OpenExtension X`), Fort spaces (`OnePoint X`, with the countable one homeomorphic to
  `ω + 1`), Fortissimo spaces, ordinal spaces `Set.Iio α` and right order topologies
  (`Topology.WithUpper X`).
- `TopologyByExample/Theorems/RightOrderLeftRay.lean`: the left ray topology on `ω₁` is the right
  order topology of `ω₁` reversed.
- `TopologyByExample/Axioms/TowerNumber.lean`: the tower number `𝔱` (`towerNumber`, with the
  ordinal `towerLength`): `ℵ₁ ≤ 𝔱 ≤ 𝔠`, `𝔱` is regular, and the continuum hypothesis implies
  `𝔱 = ℵ₁`. The axiom `𝔱 = ℵ₁` is stated as `towerNumber = Cardinal.aleph 1`.
- `TopologyByExample/Theorems/SubmetrizableMaps.lean` and
  `TopologyByExample/Theorems/SeparableCompressionMaps.lean` show that submetrizability and
  the existence of a separable metrizable compression pull back along continuous injections
  and pass to countable products of arbitrary families. The second file also treats binary
  products. Restricting functions to a countable dense subset gives the corresponding results
  for spaces of pointwise convergence in `CpExtraCompression.lean`.
- `TopologyByExample/Theorems/SeparableCompressionSum.lean`: a submetrizable space has a separable
  metrizable compression if it has density at most continuum, or if it has no closed discrete subset
  of size continuum. A disjoint sum has one exactly when both summands do.
  `TopologyByExample/Theorems/WeaklyLindelofCompression.lean` proves the same for weakly Lindelöf and
  for pseudocompact submetrizable spaces.
- Batch 3 of grid completion, `TopologyByExample/Theorems/`: `Submetrizable.lean` (submetrizable
  spaces are functionally Hausdorff), `ClosedDiscreteContinuum.lean` (Jones's lemma for a closed
  discrete set of cardinality `𝔠`), `Dowker.lean` (Ishikawa's characterisation; perfectly normal
  spaces are countably paracompact), `OrderSeqCompact.lean` (countably compact linearly ordered
  spaces are sequentially compact), `CompletelyMetrizableUnion.lean` (completely metrizable
  subspaces and unions), `ClosuresMeet.lean` (closures of nonempty open sets meet),
  `DeletedProduct.lean` (the planks are neither normal nor countably paracompact),
  `CollapseQuotient.lean` (collapsing a closed set to a point), `SeparatedSets.lean` (uniformly
  separated sets in metric spaces), `TwinPoints.lean` (points no regular open set tells apart),
  `PlaneBaire.lean` (topologies on the plane between the Euclidean and the cross topology are
  Baire), `ExtremallyDisconnectedDense.lean` (dense subspaces of extremally disconnected spaces),
  `OnePointCompletelyNormal.lean` (complete normality of a one-point compactification),
  `ClosedRayTopologies.lean` (the family of closed-ray topologies). `Operators/OpenExtension.lean`
  gained `OpenExtension.not_isMeagre_univ`, `Operators/ProductTransfers.lean` Lindelöf times compact
  and the Lindelöf and extremally disconnected factors of a product, and `Theorems/Category.lean`
  `baireSpace_of_dense`.
- `TopologyByExample/Wip/`: a holding directory for files of a study
  still being written. They are not imported by the library root, so `lake build` does not build
  them, and the site does not present them among the library's pages. A file leaves `Wip/` (by
  `git mv`) when its study is integrated, and the directory is removed when empty. At present it
  holds ongoing proofs outside the published library.

- `TopologyByExample/Theorems/ChartCardinality.lean`: the three additional book-chart
  cardinality predicates, basic implications and homeomorphism invariance.

- `TopologyByExample/Theorems/ArcConnectedness.lean`: arc connectedness and local arc
  connectedness without separation assumptions, invariance and basic implications.

- `TopologyByExample/Theorems/ArcIndiscreteProduct.lean`: injective paths in products
  of path-connected spaces with indiscrete spaces of cardinality at least continuum.

- `TopologyByExample/Theorems/UltraconnectedArcProduct.lean`: arc connectedness of
  products with a nontrivial arc-connected and an ultraconnected factor.

- `TopologyByExample/Theorems/ClosedExtensionObstructions.lean`: arc and local arc
  obstructions for closed extensions, and biconnectedness reflection.

- `TopologyByExample/Theorems/OpenExtensionArcs.lean`: preservation of arc
  connectedness by open extensions and the local arc-connectedness criterion.

- `TopologyByExample/Theorems/DispersionPoint.lean`: biconnectedness, dispersion
  points, homeomorphism invariance and elementary implications.

- `TopologyByExample/Theorems/IndiscreteCardinality.lean`: countability and cardinality
  of the indiscrete source representatives.

- `TopologyByExample/Theorems/ArcConnectedExamples.lean`: convex sets are arc
  connected, normed spaces are locally arc connected, and countability obstructs arcs.

- `TopologyByExample/Theorems/SigmaLocallyFiniteBase.lean`: sigma-locally finite
  bases, subspace inheritance, invariance and countability implications.

- `TopologyByExample/Theorems/CardinalitySpaceCoverage.lean`: countability and
  uncountability proofs for further source-space witnesses.

- `TopologyByExample/Theorems/Metacompactness.lean`: point-finite covering properties,
  inheritance and compactness/Lindelöf criteria.
- `TopologyByExample/Theorems/FullNormality.lean`: open point-star refinements,
  normal paracompact sufficient condition and fully normal conjunction.

- `TopologyByExample/Theorems/RightOrderSourceRepresentatives.lean`: distinct
  real, rational and concatenated-order witnesses for the source right-order spaces.

- `TopologyByExample/Theorems/CardinalityBounds.lean`: cardinal bounds for
  second-countable T0 and separable Hausdorff spaces.

- `TopologyByExample/Spaces/NestedIntervalContinuum.lean`: the classical interval
  presentation, its product homeomorphism, and continuum cardinality.

- `TopologyByExample/Spaces/DeletedIntegerContinuum.lean`: the deleted-integer
  presentation, product homeomorphism and continuum cardinality.

- `TopologyByExample/Theorems/CardinalityTransfers.lean`: cardinal upper bounds
  for standard constructions and the first uncountable ordinal.
- `TopologyByExample/Theorems/DispersionExamples.lean`: dispersion points and
  biconnectedness obstructions for finite spaces, ordered spaces and the fan.

- `TopologyByExample/Theorems/MetricSigmaBasis.lean`: sigma-locally finite bases
  for metrizable spaces via locally finite refinements of small balls.
- `TopologyByExample/Spaces/DiscreteSourceCardinalities.lean`: discrete power sets
  and successors of countable limit ordinals, with their precise cardinalities.

- `TopologyByExample/Theorems/ArcTransfers.lean`: products and countable powers
  preserve arc connectedness; binary products preserve local arc connectedness.

- `TopologyByExample/Theorems/DensePointMetacompact.lean`: a common point in
  nonempty open sets forces a metacompact space to be compact; particular-point consequences.

## Licence

Apache-2.0; see [`../LICENSING.md`](../LICENSING.md) and [`../LICENSE`](../LICENSE).

- `TopologyByExample/Theorems/RealCardinalities.lean`: continuum cardinality of real
  lines and planes with different topologies, and finite point adjunctions.

- `TopologyByExample/Spaces/WheelWithoutHub.lean`: the punctured wheel topology,
  a closed complete-metric model, local path connectedness and its closed discrete circles.

- `TopologyByExample/Theorems/CccSigmaLocallyFiniteBase.lean`: a sigma-locally finite
  basis is countable under the countable chain condition or countable compactness.
- `TopologyByExample/Theorems/CountableT1Metacompact.lean`: countable T₁ spaces
  are metacompact, by finite deletion from a chosen open cover.

- `TopologyByExample/Theorems/UpperMetacompactness.lean`: point-finite covers
  in linear upper topologies have finite subcovers, obstructing countable metacompactness.
- `TopologyByExample/Theorems/ChainFullNormality.lean`: a hereditarily connected
  fully T₄ space is compact.
- `TopologyByExample/Spaces/LongSpaceCardinalities.lean`: continuum cardinalities
  of the long ray, open long ray, long line and their point adjunctions.

- `TopologyByExample/Spaces/FortissimoCardinalities.lean`: separate aleph-one
  and aleph-two fortissimo representatives and their cardinal comparisons.

- `TopologyByExample/Theorems/CountablyCompactFullNormality.lean`: countably
  compact fully T₄ spaces are compact, using point-star refinements and cluster points.
- `TopologyByExample/Spaces/PowerCardinalities.lean`: continuum cardinalities
  for countable powers of infinite sets of size at most continuum and the double arrow.

- `TopologyByExample/Theorems/ArcPathTools.lean`: circle arcs, injective path
  concatenation and arc-connected section/fibre constructions.
- `TopologyByExample/Spaces/WheelAdditionalProperties.lean`: arc and local arc
  connectedness of the wheel, and its failure of biconnectedness.
- `TopologyByExample/Theorems/LocalArcCardinality.lean`: locally arc-connected
  spaces smaller than continuum are discrete.

- `TopologyByExample/Spaces/MysiorPlane.lean`: the displaced-spoke topology of the
  Mysior plane, including zero dimensionality and its covering and local properties.
- `TopologyByExample/Spaces/MysiorPlaneCovering.lean`: closures of neighbourhoods
  of dense axis subsets, nonnormality and failure of countable paracompactness.

- `TopologyByExample/Theorems/FullNormalityTransfers.lean`: fully T₄ inheritance
  under closed embeddings and retracts, and obstructions on ordinal and divisor spaces.

- `TopologyByExample/Theorems/RegularSigmaBasis.lean`: regular spaces with a
  sigma-locally finite basis are countably paracompact.
- `TopologyByExample/Theorems/RetractMetacompactness.lean`: metacompactness and
  countable metacompactness pass to continuous retracts and nonempty product factors.

- `TopologyByExample/Spaces/DivisorMetacompactness.lean`: the divisor topology
  fails countable metacompactness by finite incidence at the point 2.

- `TopologyByExample/Theorems/ConvexLocalArcs.lean`: local arc connectedness of
  convex subspaces and products, with interval instances.
- `TopologyByExample/Theorems/ArcExampleCoverage.lean`: arcs in cofinite spaces
  of at least continuum cardinality, the circle, indiscrete reals and plane topologies.

- `TopologyByExample/Theorems/PerfectlyNormalSigmaBasis.lean`: regular normal
  spaces with sigma-locally finite bases are perfectly normal.
- `TopologyByExample/Theorems/SigmaBasisProduct.lean`: binary products preserve
  sigma-locally finite bases.
- `TopologyByExample/Spaces/OpenLongRaySigmaBasis.lean`: closed tails of the
  open long ray have no sigma-locally finite base.

- `TopologyByExample/Theorems/DispersionCriteria.lean`: a T₁ space with a
  dispersion point is totally path disconnected.
- `TopologyByExample/Theorems/ExtensionDispersion.lean`: open and closed
  extensions have dispersion points precisely when the ordinary space is totally disconnected.

- `TopologyByExample/Theorems/BiconnectedObstructions.lean`: disjoint connected
  subsets, injective paths and locally connected maps in biconnected spaces.

- `TopologyByExample/Theorems/HereditarilyConnectedDispersion.lean`: exact finite
  cardinality criteria for biconnectedness and dispersion points in hereditarily connected spaces.
- `TopologyByExample/Theorems/BiconnectedProducts.lean`: a biconnected product has a subsingleton factor.
- `TopologyByExample/Theorems/ComplementTopologyDispersion.lean`: connected partitions
  for cofinite, cocountable and free-ultrafilter topologies.
- `TopologyByExample/Theorems/OnePointDispersion.lean`: dispersion at infinity in a
  connected one-point compactification of a totally disconnected space.
- `TopologyByExample/Theorems/CardinalityBoundCoverage.lean`: cardinal bounds for
  retopologized real and ordinal carriers and exact cardinalities of two squares.
- `TopologyByExample/Theorems/DenseTraceBiconnected.lean`: connected open intervals
  in dense-trace refinements of the real line, obstructing biconnectedness.
- `TopologyByExample/Spaces/Ellentuck.lean`: infinite subsets of the natural numbers,
  with equivalent finite-stem and initial-segment bases, first countability, a clopen
  base, no isolated points and continuum cardinality.
- `TopologyByExample/Spaces/EllentuckAlmostDisjoint.lean`: binary branches give a
  disjoint uncountable family of open sets.
- `TopologyByExample/Spaces/EllentuckCompactness.lean`: compactness obstructions
  and the unbounded continuous minimum function.
- `TopologyByExample/Spaces/EllentuckNormality.lean`: a closed separable subspace
  with continuum closed discrete subset excludes normality and countable paracompactness.
- `TopologyByExample/Spaces/EllentuckBaire.lean`: increasing finite stems and
  decreasing infinite reservoirs prove the Baire property by fusion.
- `TopologyByExample/Spaces/LexicographicIntegerOmegaOne.lean`: integer functions
  on the countable ordinals with lexicographic order topology; clopen cylinders,
  paracompactness, Baire fusion, anticompactness and cardinality two to aleph-one.
- `TopologyByExample/Theorems/MultipleOriginArcs.lean` and `DoubledCircleArcs.lean`:
  local arcs under multiplying a point, the line obstruction and the doubled-circle arc.
- `TopologyByExample/Spaces/LeftRayOmegaPlusOne.lean`: the infinite ordinal witness
  distinct from the three-point right-order example.
- `TopologyByExample/Theorems/RealLineBiconnectedObstruction.lean` and
  `SpecializationPairs.lean`: obstructions from real-line injections and comparable pairs.
- `TopologyByExample/Theorems/OverlappingIntervalArcs.lean`: global and local arcs.
- `TopologyByExample/Theorems/CountableComplementExtensionBiconnected.lean`,
  `IrrationalSlopeBiconnected.lean`, `PrimeIdealBiconnected.lean` and
  `ArithmeticProgressionBiconnected.lean`: the remaining connected-partition obstructions.
- `TopologyByExample/Theorems/SigmaCompactMetacompact.lean` and
  `HyperconnectedMetacompact.lean`: countable closed compact covers and
  nonmeagre hyperconnected spaces supply covering criteria.
- `TopologyByExample/Theorems/PerfectMetacompact.lean`,
  `ClosedDiscreteMetacompactExamples.lean`, `LocallyCompactRemainderMetacompact.lean`
  and `UpperPlaneMetacompactExamples.lean`: countable metacompactness from closed
  G-delta sets and closed discrete remainders, with applications.
- `TopologyByExample/Theorems/OpenLongRayMetacompact.lean`: a closed tail obstructs
  metacompactness of the open long ray.

`Theorems/ArcScattered.lean` proves that arc-connected scattered spaces have at most one point,
and that locally arc-connected scattered spaces are discrete.

`Theorems/LocalArcBasics.lean` proves inheritance of local arc connectedness
along open embeddings, its equivalence on a sum with the two summands, and
arc connectedness of indiscrete locally arc-connected spaces.
- `TopologyByExample/Theorems/ConnectedCardinality.lean`: connected spaces smaller
  than continuum have only constant continuous real-valued functions.
- `TopologyByExample/Theorems/ExactCardinalityTransfers.lean`: exact-continuum and
  smaller-than-continuum cardinalities under finite sums, products and extensions.
- `TopologyByExample/Spaces/DieudonnePlankCardinality.lean`: the exact aleph-one
  source representative, its non-complete-normality and CH cardinality cases.
- `TopologyByExample/Theorems/OrdinalCardinalities.lean`: exact aleph-one sizes
  and CH comparisons for ordinal representatives and deleted planks.
- `TopologyByExample/Theorems/CardinalArithmeticCases.lean`: cardinal-comparison
  hypotheses for the ordinal integer power and aleph-two Fortissimo witness,
  including their relations to CH; no additional Lean axioms are declared.
- `TopologyByExample/Theorems/CountablyMetacompactDecreasing.lean`,
  `PointedIrrationalMetacompact.lean` and `EverywhereDoubledMetacompact.lean`:
  decreasing closed sets and Baire arguments obstruct countable metacompactness.
- `TopologyByExample/Theorems/OriginsMetacompact.lean` and
  `InterlockingMetacompact.lean`: countable metacompactness with arbitrary origins
  and a fixed point-finite refinement in the interlocking interval topology.
- `TopologyByExample/Theorems/ArcJoining.lean` and `CombBroomArcs.lean`: joining
  arcs in Hausdorff spaces, local-to-global arc connectedness, star-convex sets,
  the comb and closed broom.
- `TopologyByExample/Theorems/ArcSubspaceTools.lean`, `DoubleOriginPlaneArcs.lean`,
  `DeletedDiscArcs.lean`, `HalfDiscArcs.lean` and `ButterflyArcs.lean`: local arcs
  in open charts and the modified plane topologies.
- `TopologyByExample/Theorems/CoordinateCardinalities.lean`: continuum-sized
  carriers with real coordinates, quotients and multiple origins.
- `TopologyByExample/Theorems/OrdinalCardinalityRemainder.lean`: four further
  aleph-one computations and their CH comparisons.
- `TopologyByExample/Theorems/ResidualContinuumCardinalities.lean`: the bouquet,
  nested rectangles, the Franklin–Rajagopalan cardinality and its countable power.

`Theorems/RightRayArcs.lean` proves arc and local arc connectedness of the real-line representative with the right-ray topology.

`Theorems/BiconnectedT0.lean` proves that infinite biconnected spaces are T₀, using inseparable-point retractions and connected complements.

`Theorems/BiconnectedStrong.lean` proves that locally connected or path-connected biconnected spaces are strongly connected.
- `TopologyByExample/Theorems/LongOrderArcs.lean` and `ManifoldArcs.lean`: local
  arcs in long orders, the sphere and the real projective plane.
- `TopologyByExample/Theorems/ChartedParacompact.lean` proves hereditary paracompactness
  for σ-compact Hausdorff spaces with locally compact second-countable chart models.
- `TopologyByExample/Theorems/OrdinalRayArcs.lean` and `RealRayArcs.lean`: countable
  path images obstruct ordinal arcs; real intervals retain injective paths.
- `TopologyByExample/Theorems/TangentDiscArcs.lean`: local arcs in the Niemytzki
  and rational tangent-disc planes.
- `TopologyByExample/Theorems/FinalTopologyArcs.lean`, `EverywhereDoubledArcs.lean`
  and `IndiscreteFactorArcs.lean`: locally injective final topologies and the
  contrasting arc behaviour of two doubled real lines. The indiscrete-factor
  module also gives arc and local-arc product transfers in both factor orders,
  and shows that nonempty open sets in nontrivial arc-connected spaces have
  at least two points.
- `TopologyByExample/Theorems/SumLocalArcs.lean`, `RadialMetricArcs.lean` and
  `EarringArcs.lean`: local arcs in sums, the radial metric and Hawaiian earring.
- `TopologyByExample/Theorems/DeletedAlmostDiscreteMetacompact.lean`,
  `DeletedTychonoffMetacompact.lean`, `ThomasMetacompact.lean` and
  `AlexandroffMetacompact.lean`: point-finite refinements and closed ordinal
  obstructions in the plank examples.
- `TopologyByExample/Theorems/OpenPartMetacompact.lean` and
  `DeletedTychonoffCountablyMetacompact.lean`: countable metacompactness from an
  open part with countably compact complement, applied to the deleted plank.
- `TopologyByExample/Theorems/CountableComplementMetacompact.lean`: a Baire
  obstruction to countable metacompactness in the countable-complement extension.
- `TopologyByExample/Theorems/OpenPartCompactMetacompact.lean` and
  `CocountablePointMetacompact.lean`: metacompactness from an open part and compact
  complement, applied to the real line with a cocountable point.
- `TopologyByExample/Theorems/OpenFamilyMetacompact.lean` and
  `MetricOpenExtensionMetacompact.lean`: declaring one subset open preserves
  metacompactness of hereditarily metacompact spaces, with metric and double-arrow
  applications.

`Theorems/UltraconnectedDispersion.lean` proves compactness of ultraconnected spaces with a dispersion point.
- `TopologyByExample/Theorems/ArcObstructions.lean`: regular path-connected locally arc-connected spaces and ultraconnected locally arc-connected spaces are arc connected.
- `TopologyByExample/Theorems/UltraconnectedBiconnected.lean`: ultraconnected biconnected spaces without a dispersion point have at most three points and are therefore finite and completely normal.
- `TopologyByExample/Theorems/UniformConeTransfers.lean`: closed-base reflections, separation, unconditional arc connectedness, local path and arc connectedness, and non-biconnectedness for the uniform-height cone.
- `TopologyByExample/Theorems/PathlessConeTransfers.lean`: closed-base reflections, separation, local connectedness, and countable metacompactness for the uniform cone with lexicographic height.
- `TopologyByExample/Theorems/ProductTransfersExtra.lean`: symmetric compact-metric product normality and local arc connectedness of products of nontrivial connected T₁ locally arc-connected spaces with indiscrete spaces.
- `TopologyByExample/Theorems/SpecializingArcEndpoints.lean`: changing endpoints
  by specialization, applied to the interlocking and nested interval topologies.
- `TopologyByExample/Theorems/SimplifiedArensArcs.lean` and
  `CompactComplementLocalArcs.lean`: arc-connected neighbourhoods in the
  simplified Arens square and compact-complement real line.
- `TopologyByExample/Theorems/SquareConeArcs.lean` and `SineCurveArcs.lean`:
  global arcs in the two squares, extended sine curve and Warsaw circle.
- `TopologyByExample/Theorems/CwManifold.lean` supplies a fixed-dimensional
  manifold structure for compact homogeneous CW complexes. The companion
  modules ending in `Classes` and `Orientation` prove top homology nonvanishing
  modulo two and, when first integral homology vanishes, over every field.
  `CwManifoldMonodromy` supplies the section theorem for abelian coverings.
  `CwManifoldAcyclic` and `CwManifoldRational` give the acyclicity obstructions.
- `TopologyByExample/Theorems/CountableRemainderMetacompact.lean`,
  `DeletedRadiusMetacompact.lean` and `DeletedDiameterMetacompact.lean`: point-finite
  refinements with countable or closed discrete remainders in modified planes.
- `TopologyByExample/Theorems/AlexandroffCountablyMetacompact.lean`,
  `EllentuckMetacompact.lean` and `MysiorMetacompact.lean`: covering properties
  of the Alexandroff plank, Ellentuck topology and Mysior space.
- `TopologyByExample/Theorems/UltrafilterCardinalities.lean` and
  `FanCardinality.lean`: exact cardinalities of ultrafilter spaces and the
  punctured Knaster–Kuratowski fan.
- `TopologyByExample/Theorems/GraphApproxLimit.lean` and
  `GraphApproxTransfer.lean` give uniform approximation through late
  stages of inverse sequences and transfer fibre bounds to the limit.
  The companion modules culminating in `GraphApproxParity.lean` and
  `GraphApproxCollision.lean` pass from open star covers to marked walks,
  recover vertex marks and bound the fibres of maps from a four-od into a triod.
- `TopologyByExample/Theorems/TowerCardinalityCases.lean`: tower-sized spaces
  and conditional comparisons with the continuum.
- `TopologyByExample/Theorems/MarkovFree.lean` and its companions
  `MarkovFreeSeparation.lean` and `MarkovFreeGenerators.lean` prove the Markov
  universal properties on Tychonoff spaces, with closed generator embeddings
  and compact word stages for compact spaces.
- `TopologyByExample/Theorems/ManyOriginsCardinality.lean`: the line with
  a power set of real numbers indexing its origins.

`Theorems/PathDispersion.lean` proves the specialization dichotomy at a dispersion point in a path-connected space.
- `TopologyByExample/Theorems/OpenRefinementMetacompact.lean` and
  `MichaelProductMetacompact.lean`: refining an open metacompact part, with
  the Michael line times the Baire space as an application.
- `TopologyByExample/Theorems/KatetovMetacompact.lean`: countable
  metacompactness of the Katětov subspace for any free ultrafilter parameter.
- `TopologyByExample/Theorems/CountableExtentEmbeddings.lean` and
  `CountableExtentCover.lean`: closed subspaces and countable covers by countably
  compact sets, with negative cases for particular-point and Ellentuck spaces.
- `TopologyByExample/Theorems/DiscreteExtentExamples.lean`: uncountable closed
  discrete subsets of the Baire space of weight continuum and the product of
  the rationals with the discrete reals.

- `Theorems/SparseTwin044.lean`: countable metacompactness
  of a disjoint sum if and only if both summands are countably metacompact.
- `Theorems/SeparationSums.lean`, `Theorems/SymmetrizableSum.lean` and
  `Theorems/HereditarilyRealcompactSum.lean` give the sum rules for
  monotone normality, symmetrizability and hereditary
  realcompactness.

- `TopologyByExample/Theorems/NormalCountablyMetacompact.lean`: normal countably
  metacompact spaces are countably paracompact, by shrinking open supersets of
  decreasing closed sets.
- `TopologyByExample/Theorems/OrderCountablyMetacompact.lean`: a space in which
  increasing countable open covers shrink to closed covers is countably
  metacompact; linearly ordered spaces have such shrinkings, so they are
  countably metacompact and countably paracompact.
- `TopologyByExample/Theorems/CompletelyNormalCoherent.lean`: a space in which
  points without disjoint neighbourhoods are comparable in the specialisation
  preorder is coherent; in particular completely normal spaces (with no
  separation axiom) and R₁ spaces are coherent.
- `TopologyByExample/Theorems/SmallCardinalityLargeWeight.lean`: a space with fewer
  than continuum many points and no base of at most continuum many sets exists
  exactly when some cardinal `κ < 𝔠` has `𝔠 < 2 ^ κ`; the example is an independent
  family of `2 ^ κ` sets on `κ` points, taken as a subbase.
- `TopologyByExample/Theorems/CountableExtentRemainders.lean`,
  `CountableExtentSum.lean` and `PositiveExtentExamples.lean`: Lindelöf remainders,
  disjoint sums and positive extent results for long rays and planks.
- `TopologyByExample/Theorems/PlankDiscreteEdges.lean` and
  `MichaelProductDiscreteGraph.lean`: closed discrete edges and an injective
  binary Engel subgraph, completing the countable-extent obstructions.

- `TopologyByExample/Theorems/LocallyConnectedZeroDimensional.lean`: open sets
  are closed in locally connected zero-dimensional spaces, giving perfect normality.
- `TopologyByExample/Theorems/CWSubmetrizable.lean`: every CW-complex is
  submetrizable, by a continuous injection into a normed space built by recursion
  on the dimension of the cells.
- Compact connected CW-complexes: general results.
  - `TopologyByExample/Theorems/OrderRealizationCW.lean`: the geometric realization of a finite
    poset (`McCord.Realization`) is a finite CW-complex, one cell per chain.
  - `Spaces/SeifertOrder/Manifold` exhibits a homogeneous aspherical three-manifold
    with an explicit fixed-point-free symmetry of order five. `FlagCone` and its
    companion modules give Euclidean charts by undoing edge subdivisions.
    `Theorems/OrderDuality` proves the asphericity criterion on a simply
    connected cover using local incidence and one end. `OrderHomologyFree`
    and `Spaces/SeifertOrder/Integral` identify the positive integral homology.
    See the [finite order calculation](../docs/finite-t0-catalogue.md#fundamental-group-of-the-80-point-order).
  - `Spaces/SeifertTorus/Bundle` constructs a six-torus bundle over the same
    three-manifold. Its first homology vanishes and its second has an element
    of order two. `Theorems/TwistedTorus` constructs the cells,
    `SignedLattice` gives a sign cocycle, and `SwappedPair` detects torsion.
  - `Theorems/AsphericalAmalgam` applies van Kampen to the overlap hypotheses
    in Whitehead's union theorem. `Theorems/Kunneth` gives a natural integral
    cross product and bases of products when the factors have free homology.
    Its chain maps and comparison homotopies use `CWHopfProducts` over
    commutative rings. `CWHopfProjection` and `CWHopfRetraction` split chains
    with projective homology and tensor the retractions.
  - `TopologyByExample/Theorems/OrderRealizationOrbits.lean`: such a realization has finitely
    many homeomorphism orbits, each point reached from one of finitely many representatives by
    an isotopy starting at the identity.
  - `Theorems/CWHomogeneousFixedPoints` excludes the fixed-point property for
    homogeneous CW-complexes of Euler characteristic zero. `ManifoldFixedPoints`
    characterises when the identity can be deformed to move every point.
    `LefschetzLocality` and `LefschetzComparison` compare contributions from
    matching germs, `FixedPointGraph` reads the degree of a radial germ, and
    `HopfDegree` and `FixedPointRemoval` extend the displacement across a chart.
    `FixedPointExterior` moves any proper compact set by an isotopy, while
    `FixedPointBoxes` confines the fixed set of a small isotopy to disjoint cubes.
    `FixedPointDense` moves any nowhere dense set by an arbitrarily small isotopy.
    `CWManifoldIsotopy` uses a C¹ atlas to turn small fixed-point-free maps into
    small isotopies moving every point at every positive time.
  - `Theorems/ManifoldIsotopyBound` characterises Euler characteristic zero
    by the existence of an isotopy from the identity to a fixed-point-free
    homeomorphism on nonempty compact connected CW manifolds of dimension
    other than three. `SurfaceCircleCover`, `SurfaceAnnulus` and
    `SurfaceIsotopy` construct a differentiable atlas on a compact surface.
    `ManifoldHighIsotopy` treats dimensions at least four. The proof uses
    `FixedPointMeagre` and `FixedPointPlacement` to locate the fixed set,
    `FixedPointCommonChart` for shared coordinates, `FixedPointSweep/Isolation`
    for finitely many affine germs and `FixedPointCancellation/Strip/Remove`
    to eliminate opposite charges. `ArcAvoidance/Disjoin` separates arcs
    even in dimension three. `DirectionalCancellation/Remove` treats a
    forward invariant arc in a chart.
  - [PL/Moise](TopologyByExample/Theorems/PL/Moise.lean) triangulates compact
    Hausdorff three-manifolds without boundary using
    [PL approximation](Moise/README.md). The [simplicial theory](TopologyByExample/Theorems/PL.lean)
    provides the matching of faces and two isotopies. Following the first
    by the inverse of the second gives the motion in
    [ClosedThree](TopologyByExample/Theorems/PL/ClosedThree.lean). It moves
    each point at every positive time and can be made arbitrarily small.
    [EulerCriterion](TopologyByExample/Theorems/PL/EulerCriterion.lean)
    gives the criterion in all dimensions and rules out the
    [homogeneous CW example](TopologyByExample/OpenProblems/Resolved/CWHomeomorphism.lean)
    of TBE-OP-11643. [ThreeHomology](TopologyByExample/Theorems/PL/ThreeHomology.lean)
    applies `ManifoldLowHomology` and `CWThreeManifoldHSpace` to closed
    three-manifolds using the CW structure supplied by triangulation.
    See the [guide to the proofs](../notes/algebraic-topology/pl-topology.md).
  - For a local approach in dimension three, `FixedPointCubical/DustAvoid` and
    `PlaneContacts/Dimension` supply the missing edge position for the
    cylinder argument. `TorusTrick/Extension` localises small changes in
    charts. `LocalIsolation` and `FiniteTracks/Stationary` yield the finite
    fixed set in `PairCancellation/Stationary`. `FixedPointPanelContact/Arc`
    permits motions of the image of a joining arc. `PlaneReturns/Sparse`
    limits returns to a planar disk. See `PairCancellation/Prepared`
    and `PreparedOrder` for the resulting disk and the order on it,
    `PreparedRemoval` for the conditional reduction and `Upright` for
    cancellation in the absence of upward returns on vertical segments.
  - `Theorems/CWHSpaceCover` passes the fixed-point property and vanishing Euler
    characteristic of a compact connected CW H-space to a member of a finite
    closed cover by path-connected CW pieces with finite intersections.
    `CWWedgeSummands`, `CWWedgeHSpace` and `WedgeHSpaceSummand` handle one-point unions.
    `CWFixedPoints/HSpace` proves that the fixed-point property on compact
    connected CW H-spaces is equivalent to contractibility.
  - `Spaces/SevenSphere/Products` gives the octonionic H-spaces and their circle
    products. `Theorems/CompactGroup` supplies faithful representations, lifting
    of group structures and a character splitting off a circle. `Theorems/SevenSphere`
    rules out group structures by the Lie algebra dimension.
    `Spaces/OctonionProducts/Products` handles the products built from four
    seven-spheres and the octonion automorphism group. The obstruction uses
    third homology of matrix groups (`Theorems/SpecialTwo` and
    `Theorems/MaltsevCompact/Lie/Detector`) and the dimension bound in
    `Theorems/RootCount/Dimension`.
  - `Spaces/SeifertOrder/Manifold` and `SeifertOrder/Integral` treat the
    order complex on eighty vertices. `SeifertTorus/Bundle` and
    `FiveLetters/Witness` use permuted coordinates to detect torsion
    via `Theorems/SwappedPair` and `SignedLattice`. `PolygonCover/Properties`
    gives the pentagon–heptagon small cover. `Octagon/Witness` glues
    products of pages around a common face, using `Theorems/AsphericalAmalgam`
    and the integral cross product bases in `Theorems/Kunneth`.
  - `Theorems/TriangleGroups` develops reflection tilings, rotation
    rigidity and central extensions. `Spaces/TrianglePair/Properties`
    gives a four-manifold with just two homotopy classes of self-maps.
    `PermutedPower/Properties` and `ReflectedPower/Witness` treat two
    72-manifolds with torsion in fifth homology. `MarkedTriangle/Witness`
    uses the trace formula in `Theorems/OrbitLefschetz` on a finite cover.
    `Trifold/Witness` gives a six-manifold separating the two fixed-point
    properties with vanishing first homology and torsion-free integral
    homology. The computation with surface coefficients is in
    `Theorems/TriangleGroups/Dual/Twisted`.
  - `TopologyByExample/Theorems/CWSphereGadgets.lean`: finite isotopy representatives,
    stabilizer orbits of products `B × M`, homology of products with spheres, and the profile
    of a space homotopy equivalent to a product.
  - `TopologyByExample/Theorems/CWAcyclicProducts.lean`: Mayer–Vietoris in degree one, the
    homology of `ℂP² × B` for acyclic `B`, the fixed-point property of `ℂP² × B` for rationally
    acyclic compact CW-complexes `B` (Lefschetz number `1 + d + d²`), and motions of `ℂP²`.
  - `TopologyByExample/Theorems/RationalProducts.lean`: rational acyclicity from Mayer–Vietoris
    covers; `ℝP² × Y` and `ΣX × Y` are rationally acyclic for rationally acyclic `Y`.
  - `TopologyByExample/Theorems/HSpaceTransfer.lean`: retractions onto a point, transfer of an
    H-space structure without homogeneity, and Euclidean charts at every point of `ΣℝP²`.
  - `TopologyByExample/Theorems/WedgeHomology.lean`: fundamental groups of retracts,
    Mayer–Vietoris for one-point unions (`WedgeAt`), arcs and stabilizer orbits at the joining
    point, torsion-free homology of a wedge, and the compact CW-complex `(K ∨ K) ∨ ΣℝP²`.
- Compact connected CW-complexes: spaces built from mapping cylinders, attached arcs and
  products with spheres over the bases above.
  - `TopologyByExample/Spaces/CWGadgetVariants.lean`: free motions of spheres and groups, and
    these constructions on ten products of graphs, surfaces, projective spaces and spheres.
  - `TopologyByExample/Spaces/CWComplexPlaneWitnesses.lean`: `ℂP²` with an attached arc and with
    an oscillating cylinder; the fixed-point property of the oscillating cylinder.
  - `TopologyByExample/Spaces/IcosahedralComplexCW.lean`: the acyclic binary icosahedral
    2-complex `K` and `K ∨ K` as compact CW-complexes, and the oscillating cylinder attached
    to the prisms `I × K` and `I × (K ∨ K)`.
  - `TopologyByExample/Spaces/IcosahedralSphereGadgets.lean`: `K × Sᵐ` and `(K ∨ K) × Sᵐ`.
  - `TopologyByExample/Spaces/SuspensionSphereGadgets.lean`: `ΣℝP² × S²`, `ΣℝP² × S³`,
    `S¹ × ΣℝP² × S²`, figure-eight `× ΣℝP² × S²` and `ℝP² × K × Sᵐ`.
  - `TopologyByExample/Spaces/AcyclicProductGadgets.lean`: `K × ℂP²`, `(K ∨ K) × ℂP²`,
    `ℝP² × ℂP²`, `ΣℝP² × ℂP²` and `K × ΣℝP² × Sᵐ`.
  - `TopologyByExample/Spaces/ProjectiveWedgeGadgets.lean` and `ProjectiveWedgeStick.lean`:
    `ℝP² ∨ ℝP²`.
  - `TopologyByExample/Spaces/RationalProductGadgets.lean`: `K × ℝP² × ℂP²` and
    `K × ΣℝP² × ℂP²`.
  - `TopologyByExample/Spaces/HigmanRealization.lean` transfers the homology and fundamental
    group of the 84-point acyclic order to its realisation. `CWProductAttachments.lean`
    treats arcs, prisms and single or paired oscillating cylinders. `HigmanProducts.lean`
    applies these constructions to nine products with the Higman and icosahedral complexes.
  - `TopologyByExample/Spaces/MoreCWSticks.lean` attaches arcs to `K × S¹` and products of
    `K ∨ K` with projective planes, suspensions and spheres.
  - `TopologyByExample/Spaces/AbelianOrderBases.lean` and `TorsionOrderBases.lean` give
    four complexes of Euler characteristic one with infinite fundamental groups.
    `InfiniteSphereProducts.lean` modifies their products with the two-sphere.
  - `TopologyByExample/Spaces/OrderOctahedron.lean`, `HigmanCocycle.lean` and
    `HigmanObstruction.lean` detect a lifted sphere in the universal cover of the
    84-vertex complex. `HigmanCylinder.lean` adds a prism and an oscillating cylinder.
  - The four-block construction in `TopologyByExample/Spaces/HigmanAspherical.lean`
    gives the aspherical 161-point model. `HigmanDismantling.lean` reduces the
    homology calculation to a 97-point core. `HigmanAsphericalRealization.lean` and
    `HigmanAsphericalCylinder.lean` realise the last two acyclic CW profiles.
  - `TopologyByExample/Spaces/KleinOrder.lean` and `KleinCircleOrder.lean` construct
    an aspherical complex with torsion in homology and Euler characteristic −1.
    `ThetaTwins.lean` and `KleinTheta.lean` use a theta graph symmetry on its product.
  - `TopologyByExample/Spaces/HSpaceTransferGadgets.lean`: `ΣℝP² × S³` and `S¹ × ΣℝP² × S²`.
  - `TopologyByExample/Spaces/SuspendedWedgeGadgets.lean`: `(K ∨ K) ∨ ΣℝP²`, alone and times
    `ℂP²`, `S²` and `S³`.
  - `TopologyByExample/Spaces/CircleWedgeGadgets.lean`: `S¹ ∨ K` and `(S¹ ∨ K) × S³`.

- `TopologyByExample/Theorems/DispersionT0.lean`: a homeomorphism of a T₀ space
  fixes every dispersion point.
- `TopologyByExample/Theorems/BiconnectedWellFiltered.lean`: every biconnected
  space is well-filtered, with no separation axiom assumed. A minimal closed set
  witnessing a failure would carry an ultrafilter of sets with nonempty relative
  interior, generated by a well-ordered decreasing family of compact sets, and no
  such family generates an ultrafilter.
- `TopologyByExample/Theorems/PerfectSecondCountableProduct.lean` and
  `SorgenfreyPerfectPlane.lean`: every closed subset of the Sorgenfrey plane
  is G-delta, hence the plane is countably metacompact.

- `TopologyByExample/Theorems/BiconnectedSmallNormal.lean`: spaces with at most
  two indistinguishability classes are completely normal. Together with the
  three-point bound in `BiconnectedT0.lean`, this settles non-T₀ biconnected spaces.
- `TopologyByExample/Theorems/ContinuousMapSecondCountable.lean` and
  `Spaces/ContinuumCube.lean`: the compact-open countability theorem and the
  continuum cube, with separability and sequential-compactness obstructions.
- `TopologyByExample/Spaces/ContinuumCubeProducts.lean`: closed ordinal embeddings
  and the two nonnormal, countably compact products with the cube.
- `TopologyByExample/Spaces/CofiniteRightRayOmegaOnePlusOne.lean` and
  `Spaces/Gustin.lean`: two additional source spaces and their properties.
- `TopologyByExample/Theorems/PlaneClosedCover.lean`, `DenseGeneralPosition.lean`
  and `RadialCountablyMetacompact.lean`: the radial plane fails countable metacompactness.
- `TopologyByExample/Theorems/EllentuckVanDouwen.lean`: closed embeddings in both
  directions identify the countable-metacompactness question with the one about Ω.

- `TopologyByExample/Spaces/NaturalsContinuumPower.lean`: the continuum power
  of the discrete naturals, its dense subset, Baire property and closed discrete set.
- `TopologyByExample/Theorems/FiniteSupportKernel.lean` and
  `NaturalsPowerMetacompact.lean`: finite-support combinatorics and the obstruction
  to countable metacompactness of uncountable powers of the naturals.
- `TopologyByExample/Spaces/RoyLattice.lean`: Roy's lattice and punctured lattice,
  with the source's positive-level convention, connectedness and separation proofs.
- `TopologyByExample/Spaces/DuncanSpace.lean`, `DuncanFiniteChanges.lean`,
  `DuncanSparse.lean`, `DuncanInsertions.lean`, `DuncanSourceMetric.lean`,
  `DuncanCategory.lean` and `DuncanProperties.lean`: density sequences with the
  exact source-metric neighbourhoods, cardinality and category properties
  (`DuncanFiniteChanges.lean` also holds counting and asymptotic density for sets).
- `TopologyByExample/Theorems/GreedyAverage.lean` and `Spaces/DuncanClopen.lean`:
  running averages of greedy zero-one sequences converge to the targets' limit; points
  of Duncan's space described by their sets of values, and every nonempty clopen set
  contains a point of density one, so the space is not zero-dimensional.
- `TopologyByExample/Spaces/FiniteSupportOrdinalPower.lean`: compact stages,
  ordinal retracts, category and aleph-one cardinality of the finite-support power.

- `TopologyByExample/Theorems/DiscreteNaturalsPower.lean` and
  `Spaces/NaturalsSupercontinuumPower.lean`: Baire and countable-chain-condition
  proofs for arbitrary discrete natural powers, with the power indexed by
  the power set of the continuum.
- `TopologyByExample/Spaces/HartModifiedCocountable.lean`, `HartModifiedSubspaces.lean`
  and `HartModifiedProperties.lean`: the modified cocountable topology, its two
  embedded parts, compact subsets and covering properties.
- `TopologyByExample/Spaces/Gao.lean`: admissible binary words, point closures,
  compact subsets, path obstructions and noncontractibility.

## P-spaces

`Theorems/PSpaces.lean` defines the unbundled P-space property and proves its subspace and quotient permanence, countable-subset and compactness results, zero-dimensionality under regularity, and constancy results for continuous maps.

`Theorems/PSpacesPermanence.lean` proves the neighbourhood-filter characterization, sum and finite-product permanence, the infinite-product obstruction, local-compactness collapse, and the closed-subset, separation and product theorems for Lindelöf P-spaces.

## Realcompactness and products

`Theorems/Realcompact.lean` defines realcompactness by the closed evaluation embedding, proves equivalence with closed embedding into a real power, and establishes closed-subspace and arbitrary-product permanence, compact Hausdorff realcompactness, and compactness of pseudocompact realcompact spaces.

`Theorems/PseudocompactProduct.lean` proves pseudocompactness of a product with a compact factor, in either order and without separation assumptions.

`Theorems/NonRealcompactMeasurable.lean` proves that a class of paracompact Hausdorff spaces containing every discrete space has a member that is not realcompact exactly when some set carries a countably complete ultrafilter that is not principal (a measurable cardinal exists), and applies this to metrizable spaces, completely metrizable spaces, fully normal `T₁` spaces and CW-complexes.

## Maximal almost-disjoint families and Ψ-spaces

`Theorems/AlmostDisjointFamily.lean` proves the Zorn extension theorem and existence of an infinite maximal almost-disjoint family on the naturals. `Spaces/PsiSpace.lean` defines the associated topology and proves its basis, separation, local compactness, countability and scatteredness properties. `Spaces/PsiPseudocompact.lean` proves pseudocompactness from maximality. `Spaces/MADPsiSpace.lean` selects a maximal extension of the binary-branch family, proves continuum cardinality and the countable-compactness, normality, realcompactness and countable-paracompactness obstructions, and supplies the database's chosen Ψ-space.

## Partitions, scales and closed discrete subspaces

`Spaces.PsiPartitions` and `Spaces.PsiBranches` give the normality and
pseudonormality tests for [Ψ-spaces](../content/families/psi-spaces/index.md).
`Spaces.PsiExtraction` and `Spaces.PsiSpectrum` relate the possible sizes
of closed discrete subspaces to λ-sets. The positive example uses
`Spaces.PsiScale`. The `Forcing.PsiCohen` files disprove recognition
of all countable sets by a matrix of size ℵ₂ in the Cohen extension.
`Axioms.Independence.PsiCohenIndependence` gives the two consistent cases
for the dominating number. `Spaces.PsiParacompact` and `Spaces.PsiDelta`
give the countable paracompactness tests, `Spaces.PsiFullTree` treats the
family of all branches, and `Spaces.PsiDevelopment` and `Spaces.PsiExamples`
supply the remaining values and the three example spaces.

## Michael modifications

`Spaces.MichaelModification` defines the [Michael topology](../content/families/michael-modifications/index.md)
on the union of two subsets of an ambient space. `MichaelCovers`
and `MichaelCompact` give criteria for the Lindelöf property and
the size of compact subsets. `MichaelProfiles` brings together the Bernstein and
Luzin examples and `MichaelProducts` treats the failure of the
Menger property in a product of ω-Rothberger modifications.

## Products of Menger spaces

Under CH, `Spaces/WidePackets`, `Spaces/WideVariations` and
`Spaces/WideMenger` construct a Menger space of weight greater than
the continuum, as a subspace of a Cantor cube. Permutations of columns allow
simultaneous finite changes to a row on a countable projection. These
changes give finite selections from a sequence of open covers which
miss only countably many rows.

`Theorems/MillerProductPrinciples` states three combinatorial hypotheses.
Reaping and grouping give a family of at most ℵ₁ pointwise bounds for
natural-valued sequences with open sublevel sets in each coordinate.
`Theorems/MillerProduct` combines this with simultaneous approximation
to prove that products of second countable regular Menger spaces are
Menger. The applications in `MillerConsequences`, `MillerConsequencesBorel`
and `MillerConsequencesFree` cover finite products, countable unions for
Borel ω-selection and transfer across free topological groups.

`Theorems/CountableCoversSize` gives three selection results below the
dominating number for countable covers with arbitrary member predicates.

The `Theorems/LuzinPair` modules construct two subsets of the integer
sequences with full sumset under CH. Each increasing tuple from either
sequence eventually belongs to any prescribed residual set. The
`LuzinBorel` modules turn this property into single selection for
countable Borel ω-covers. `LuzinSumObstruction` transfers the pair to
the real line and shows that the union fails even finite selection
from γ-covers to ω-covers. Under Menger productivity,
`MillerConsequencesGamma` gives countable additivity of this selection
principle for subspaces of separable metrizable spaces.

`Theorems/WeakGrouping.lean` selects large covers in Rothberger spaces
with countable ω-subcovers and groups large covers into finite intervals
using the selection principle U_fin(𝒪, Ω). Under CH the sum Luzin set then
satisfies S₁(Ω, 𝒪_{ω-gp}) but not S₁(Ω, Ω) (`OpenProblems/Resolved/WeaklyGroupableLuzin`).

## Forcing

The [guide to the forcing library](TopologyByExample/Forcing/README.md) describes its general theory: posets and their
extensions, iterations, Boolean completions, definability, the properties of a universe and Cichoń's maximum.
For the [density of finite-support iterations](TopologyByExample/Forcing/Iteration/FiniteSupport/Density.lean)
see the [successor and limit arguments](../notes/forcing/boolean/rodrigues.md#how-large-a-dense-presentation-is-needed).
The [bookkeeping arguments](../notes/forcing/boolean/rodrigues.md#passing-a-family-to-a-later-step)
distinguish a stage chosen after fixing the generic from a single slot for a family of names.
The [guide to shared proofs](../notes/forcing/library-follow-ups.md) covers the common forcing formula,
the random iteration, fusion at limits and countable closure.
The [constructor search](../notes/forcing/boolean/search.md) finds a path from specified ground hypotheses
to an exact or partial profile. Each path comes with a proof that the constructions compose.
In [the power gap](../notes/forcing/topological-models/covered-forests.md), the
[common forest](TopologyByExample/Forcing/TraceForest/Nodes.lean) preserves
[covered nodes](TopologyByExample/Forcing/ForestNodes/Successor.lean) in four iterations.
Two further [iterations with sorting](TopologyByExample/Forcing/TraceForest/Refined.lean)
give refined splitting without Souslin trees.

The [forest of Souslin trees](TopologyByExample/Forcing/ForestSystems/Forest.lean) uses
finite levels of antichains to destroy every ground-model Souslin tree while keeping the
nodes of a compact L-space tight. The [iteration](TopologyByExample/Forcing/ForestSystems/ForestMix.lean)
adds ladder uniformisation. It gives [models without a closed partition](TopologyByExample/Forcing/ForestSystems/NoPartition.lean)
and [models with one](TopologyByExample/Forcing/ForestSystems/PartitionRows.lean).
The [proof outline](../notes/forcing/universe-principles/l-fails-lean-plan.md#8-the-forest-iteration)
explains the proper isomorphism condition and the fusion argument.

[Another page](TopologyByExample/Forcing/MODELS.md) lists the models which are built with it, among them the Miller,
Laver, Cohen and random extensions, and the theorems of `Forcing/Universe` on the values of topological properties.

## Small closed partitions and the Baire property

`Axioms/Independence/ClosedPartition` constructs a model of ZFC with 𝔠 > ℵ₁ in which
the unit interval is a union of ℵ₁ disjoint nonempty closed sets. `Family` and
`Cover` build the partition, `Model` puts it in an extension, `Interval` passes from the
Cantor set to the interval, and `Consistency` gives the first-order sentence and the
certificates. `Theorems/SmallSpacePaths` proves that T₁ spaces of cardinality ℵ₁ have only
constant paths if there is no such partition, and that the same holds below 𝔠 under
Martin's axiom for σ-centred posets. `Spaces/CofiniteRowsOmegaOne` is a space that is
locally path connected exactly when the partition exists.

`Theorems/CoreCompactBaire` finds in each core-compact space that is not a Baire space an
injective sequence converging to all of its terms. `Theorems/FeeblyCompactBaire` treats
feebly compact quasi-regular spaces. `Theorems/UpperVietorisFiniteContractible` contains the
transfers of anticompactness, local contractibility and the Baire property for `FiniteUpper`.
`Theorems/CoreCompactKNetwork` derives countable bases from k-networks in core-compact spaces.
`Theorems/CoreCompactConnectedCharts` and `DiscreteConnectedCharts` use connected open pseudometrizable
neighbourhoods. They give local path connectedness in core-compact spaces and a partition topology in
σ-discrete spaces.
`Theorems/NetworkSubmetacompact` gives submetacompactness for countably paracompact spaces
with σ-locally finite networks. `Spaces/QSetCentreNetwork` describes the k-network of the
Q-set with a layer of centres and proves a countable metacompactness criterion using fibres.

The spaces that show the limits of these theorems are `Spaces/NovakLevels`, `NovakCones`,
`NovakSuffixLevels` and `NovakDenseTopology` (countably compact spaces built from Novák's
space), `CorkscrewSequences`, `ThomasCorkscrewSequences`, `SeparableCorkscrewSequences` and
`SecondCategoryStronglyConnected` (sequences in regular spaces on which continuous real
functions agree at two points), `CorkscrewWithLine` (a line attached to such a space), `CantorPairs`, `FamilyLimits`, `FilterTree`, `SigmaLevels`,
`HyperconnectedEuclideanUnion` and `UltrafilterFiniteSubsets`.

## Countable-deletion refinements

`Spaces.DeletionRefinements` collects the results on regular open sets,
semiregular subspaces, selection principles and covering properties of
`CountableDeletion X`. `Spaces.DeletionMooreProfile` treats Moore’s
$L$-space and `Spaces.DeletionLuzin` applies the same operation to a
condensed Luzin set.

## Refining the topology on βℕ by levels

`Spaces.LevelRefinement` defines a refinement by an ideal of small sets.
`LevelRefinementCovers` describes the finite part of an open cover and
`LevelRefinementGames` gives a Markov strategy. `Spaces.LevelRefinements`
collects [four examples](../content/families/level-refinements/index.md),
including two in which every compact set is finite.

## The Stone–Čech remainder

`Spaces/StoneCechRemainder.lean` defines the free-ultrafilter subspace of βℕ, proves its clopen classification and finite-difference inclusion criterion, compactness and separation properties, failure of ccc and extremal disconnectedness, absence of isolated points and nontrivial convergent sequences, exact cardinality, and a closed embedding of βℕ yielding failure of complete normality.

`Theorems/StoneCechClosedCopies.lean` proves that every infinite closed subset of βℕ contains a closed copy of βℕ, using disjoint supports and an ultrafilter-map left inverse. It also records the absence of convergent injective sequences and a closed subspace that is not extremally disconnected.

## Two-sided gaps

`Spaces.TwoSidedGap` defines [two ordinal sides over a common countable
set](../content/families/two-sided-gaps/index.md). `TwoSidedGapProperties`
proves nonnormality and shows that countable compactness, pseudocompactness
and capture coincide. `TwoSidedGapConstruction` partitions prescribed sets,
in particular the complements of a tower, into the layers of a gap.
`TwoSidedGapRemainder` characterises when the Stone–Čech remainder is a
singleton. `TwoSidedGapExamples` proves the remaining local properties and
the equivalences with 𝔱 = ℵ₁.

## Column limits of two-sided gaps

`Spaces.ColumnGap` adds [limits of columns](../content/families/column-gaps/index.md)
to a two-sided gap. `ColumnGapStructure` proves countable extent and the
failure of countable compactness and normality. `ColumnGapConstruction`
partitions the regions below the first ω₁ terms of a scale.
`ColumnGapCoverage` characterises pseudocompactness. `ColumnGapSeparation`
shows that pseudonormality and countable paracompactness are both equivalent
to a common cutoff. `ColumnGapExamples` relates these conditions to 𝔟 = ℵ₁,
and `OpenProblems/Resolved/ColumnGapSolution` applies them to TBE-OP-1690.

## Column sequence spaces

`Spaces.ColumnSequenceExamples` collects the [column sequence spaces](../content/families/column-sequences/index.md).
The columns are countable compact zero-dimensional spaces. A common
eventual bound on the heights characterizes pseudonormality and
metrizability. Avoidance of bands over finite selections instead
characterizes collectionwise Hausdorffness and property D.
`Spaces.ColumnSequenceNormalMoore` proves metrizability for normal
σ-discrete collectionwise Hausdorff Moore spaces.

## Labelled cylinders

`Spaces/LabelledCylinders` builds a space of infinite words and row limits.
`LabelledCylindersRows` and `LabelledCylindersFamily` reserve two classes
of rows before the maximal extension. The height function controls
separation and covering dimension. `LabelledCylindersProfile` collects
the properties preserved for arbitrarily large alphabets.
`LabelledCylindersObstructions` treats covering properties,
`LabelledCylindersGroups` uses the Corson compactification, and
`Theorems/LabelledCylindersOrder` supplies the local compactness test.

## Moore spaces from finite matrices

`Spaces.MooreGraphExamples` collects the spaces, their separation and
metrizability criteria, and applications to reflection. The examples
include ordinal walks, a bipartite graph on two copies of the first
uncountable ordinal and neighbourhood matrices on branches of a tree.
`OpenProblems.Resolved.MooreGraphSolution` gives the catalogue statements.

## Misra’s separation examples

`Spaces/MisraE0.lean` constructs the two-sheet Hausdorff semiregular P-space that is not Urysohn. `Spaces/MisraSubspace.lean` defines its closed deleted-sheet subspace, which is totally separated but not semiregular. `Spaces/MisraCardinality.lean` proves both carriers have cardinality aleph one. `Spaces/MisraCountableParacompactness.lean` proves their countable-paracompactness obstructions, and `Spaces/MisraProperties.lean` supplies scatteredness, metacompactness, isolated-point obstructions and the subspace’s failure of extremal disconnectedness.


## The all-pairs Misra limit

`Spaces/MisraAttachment.lean` defines the attachment quotient, proves the E₀ apex-identification lemma, and records an obstruction to the printed sparse attachment induction. `Spaces/MisraAttachmentTopology.lean` proves Hausdorffness, closed old-space embeddings and compatible open extensions. `Spaces/MisraAllPairs.lean` defines the explicitly different all-pairs iteration and its connected P-space limit. `Spaces/MisraLimitTopology.lean` proves Hausdorffness and finite-stage embeddings; `Spaces/MisraLimitCardinality.lean` gives cardinality aleph one; `Spaces/MisraLimitProperties.lean` supplies the Urysohn, countable compactness and ccc obstructions. `Spaces/MisraLimitClosedStages.lean` proves closed nowhere dense stages, meagreness and failure of countable paracompactness. `Spaces/MisraLimitColour.lean` constructs two nondegenerate connected colour classes. `Spaces/MisraLimitRegularOpen.lean` proves semiregularity, and `Spaces/MisraLimitLocalConnectedness.lean` refutes local connectedness. `Spaces/MisraPointFinite.lean` and `Spaces/MisraLimitMetacompactness.lean` construct point-finite refinements for arbitrary open covers.

`Spaces/MisraSparseLimit.lean` models the sparse successor/enumeration iteration separately. It extends a nonconstant continuous Boolean function through all finite stages and the quotient limit, proving failure of connectedness for the stated pattern. Its enumeration edges have the printed orientation; it does not identify this limit with the all-pairs alternative.

## The sparse Misra limit

`Spaces/MisraLimitEnumeration.lean` constructs the increasing enumeration of nonzero countable limit ordinals and checks the ordered enumeration pairs. `Spaces/MisraSparseTopology.lean` proves Hausdorffness and closed finite-stage embeddings; `Spaces/MisraSparseCardinality.lean` proves cardinality aleph one and the compactness and ccc obstructions. `Spaces/MisraSparseCategory.lean` proves nowhere dense stages and meagreness. `Spaces/MisraSparseMetacompactness.lean` constructs point-finite refinements.

`Spaces/MisraSparseMaps.lean` and `Spaces/MisraSparseStageMaps.lean` descend compatible continuous sections from the initial or any later stage. `Spaces/MisraSparseUnbounded.lean` constructs an unbounded continuous real function. `Spaces/MisraSparseLocalConnectedness.lean` refutes local connectedness. `Spaces/MisraSparseRegularOpen.lean` and `Spaces/MisraSparseRefinements.lean` prove semiregularity by clipped tail extensions. `Spaces/MisraSparseStageDisconnectedness.lean`, `Spaces/MisraInvariantNeighbourhoods.lean` and `Spaces/MisraSparseDisconnectedness.lean` prove total disconnectedness using invariant clopen patches and global Boolean separators. `Spaces/MisraEnumeratedLimit.lean` specializes the full profile to the concrete enumeration used by the database entry.

## Gillman–Jerison’s Λ

`Spaces/LambdaProfile.lean` collects the deleted-hull construction and complete profile. `Spaces/GillmanJerisonLambda.lean` defines Λ inside βℝ, its dense real subspace and closed discrete naturals. The `LambdaNaturalHull`, `LambdaCompactification`, `LambdaCompactHulls`, `LambdaPseudocompact` and `LambdaNaturalGDelta` modules prove the hull identification, compactification, pseudocompactness and extension/zero-set contrasts. `LambdaRemainder` and `LambdaRemainderDensity` prove local compactness and the remainder results. `LambdaLargeSubspace` embeds βℕ and proves the cardinality and first-countability obstructions. `LambdaConnectedness`, `LambdaConnectedIntervals`, `LambdaPaths` and `LambdaLocalConnectedness` prove the connectedness profile. `LambdaRemainderDiagonal` and `LambdaMetacompactness` give countable compactness of the retained remainder and countable metacompactness of Λ; `LambdaCovering` refutes countable paracompactness. General supporting results are in `Theorems/PseudocompactCovers.lean`, `Theorems/ClosedCountablyCompactCover.lean` and `Theorems/RealStoneCechSequences.lean`.

## Sums of lines with two cofinite points

`Operators.CofinitePointGames` gives a strategy for the ω-Rothberger
game on a cofinite-point extension. `Spaces.CofiniteLineSums`
uses two extensions of a sum of lines. `CofiniteLineHomology` and
`CofiniteLineLoops` compute consequences of the two open charts, using
`Theorems.TwoChartHolonomy` for the [countable group quotients](../content/families/cofinite-line-sums/results/countable-quotients.md).
`Operators.CofinitePointPaths` treats injective paths and arcs,
`CofinitePointCovers` countable networks and hereditary paracompactness,
and `CofinitePointNeighborhoods` the neighbourhood game.
`CofinitePointDouble` and `CofinitePointSymmetry` give the two open charts
and the exchange of the added points. The remaining `Spaces.CofiniteLine*`
modules prove the property values.

## Homogeneous Σ-products

`Spaces.HomogeneousSigma` takes countable changes of the first projection
on a product with an uncountable index set. `HomogeneousSigmaExamples`
collects the fixed-point, compactness, game and homotopy results and
the examples with interval, comb, complete Erdős dispersion and
Stone–Čech factors. `OpenProblems.Resolved.HomogeneousSigmaSolution`
applies the dispersion example to TBE-OP-11114.

## Complete Erdős space

`Spaces/CompleteErdos.lean` constructs the reciprocal-coordinate closed subspace of real ℓ² and proves completeness, total disconnectedness and separability. `ErdosClosure` identifies it with the original positive-reciprocal closure and proves absence of isolated points. `ErdosSquare` supplies the square homeomorphism through norm-bounded coordinate splitting and joining. `ErdosMonotone`, `ErdosBoundaryStep` and `ErdosBoundary` prove the recursive boundary obstruction to zero-dimensionality. `ErdosNormTopology` recovers norm convergence from coordinates and norms; `ErdosDimension` uses zero-dimensional spheres and ball frontiers to prove small inductive dimension one. `ErdosNonSigmaCompact` proves compact subsets have empty interior and rules out σ-compactness. `ErdosProfile` collects these modules, proves total separation and cardinality continuum, and supplies the complete property profile.

### Further source spaces and equivalent metrics

`Spaces/WeakHilbert.lean` treats the weak topology on real square-summable sequences.
`Spaces/Helly.lean` treats pointwise-convergent monotone interval functions.
`Spaces/CohenModifiedPlank.lean` treats Cohen’s modified ordinal plank.
`Spaces/HyperbolicRegion{,Properties}.lean` and
`Spaces/IrrationalCoordinate{Plane,Arcs,Category,Properties}.lean` treat both
subspaces in book Example 33. `Theorems/BoundedMetrics.lean` constructs the
fractional and truncated metrics and proves equality of their topologies.

`Spaces/Erdos{Space,Clopen,SigmaCompact,Cardinality,Properties}.lean` treats the
rational-coordinate norm subspace of real Hilbert space.
`Theorems/DoubleJones{,Properties}.lean` constructs the two-ended glued space;
`Spaces/TychonoffCorkscrew.lean` specialises it to deleted planks.
`Theorems/FrechetProductMetric.lean` and `CompressedRealMetric.lean` identify
the remaining displayed metrics in book Example 134 with their topologies.

`Spaces/DeletedTychonoffCorkscrew.lean` removes the lower ideal end, using
`Theorems/CountableClosedMetacompactCover.lean` for countable closed covers.
`Theorems/CauchySequenceCompletion.lean` identifies the exact sequence quotient
with the metric completion. `Theorems/BoundedClosedHausdorff.lean` constructs
the Hausdorff metric on all nonempty bounded closed subsets.

`Theorems/PartitionTopology.lean` identifies arbitrary partition topologies with
disjoint sums of indiscrete fibres. `Spaces/DoubledDiscreteReals.lean` handles
the book's continuum-sized sum of indiscrete pairs.
`Theorems/DoubleJonesMetacompact.lean` supplies point-finite neighbourhood
assignments for closed images; `Spaces/ThomasCorkscrew.lean` treats Thomas's
two-ended corkscrew. `Spaces/Hewitt{CondensedCorkscrew,Neighbourhoods,Bands,
CompactSets,OpenSets,Biconnected}.lean` constructs Hewitt's condensed corkscrew
and proves its chart properties.

`Theorems/Luzin{Sets,CH,Special,IntegerPower}.lean` proves the CH paired
avoidance construction in integer sequence space; `Spaces/SpecialLuzinSpace.lean`
uses its actual carrier and proves the conditional chart properties.
`Spaces/SpecialWalkTree/{Walk,Classes,Ladder,Special}.lean` (Lucas Wiman's
construction, moved from the TBE-OP-1713 solution) build a C-sequence on `ω₁`
whose walk tree is special; `Tree.lean` makes the walk tree a special Aronszajn
tree with the tree topology. `Theorems/FleissnerAronszajnNormal.lean` proves
Fleissner's theorem that under `MA(ℵ₁)` special Aronszajn trees are normal,
hence perfectly normal and countably paracompact.
`Theorems/SeparatedRealSubsets.lean`, `ReciprocalSubsets.lean`,
`AlternatingReciprocals.lean` and `TwoOmegaSum.lean` identify the real subspaces
and ordinal presentation in book Example 32. `Spaces/PuncturedInterval.lean`
and `IntervalTwoPoints.lean` identify the other displayed finite sums.

`Slices/NatTable.lean` checks the length and ordering of a balanced natural-number
lookup table in one traversal and proves that its lookup function is strictly increasing.
The large generated witness tables use this certificate instead of repeatedly looking up
adjacent entries. `Slices/SparseBounds.lean` bounds a set of rows using distinct witnesses and a
finite candidate cover, and proves injectivity of bounded binary row encodings.
These bounds do not enumerate the full Boolean cube.

`Slices/SparseDecision.lean` classifies a row by searching certified witness and
candidate families. Its soundness theorem distinguishes a missing listed
witness from a mathematical nonexistence result.

[Sparse studies](../docs/agents/sparse-studies.md) use external SAT projection and
recipe replay. `StudyCertificates/` contains the compact Hausdorff construction
lemmas with explicit premises.

`Theorems/PointAttachment.lean` attaches an open point specializing to a specified
point, with a continuous retraction to the original space. It preserves
connectedness and, for a T₁ base, the specified dispersion point.
`Spaces/AttachedDispersionFan.lean` applies this to the Knaster–Kuratowski fan,
giving a non-T₁ space with dispersion that is neither path connected nor strongly
connected. The full property grid is proved; the space is also completely normal,
paracompact, second countable and semiregular.

- `Spaces/Tangora.lean`, `Spaces/TangoraConnected.lean`, and `Spaces/TangoraProperties.lean`: the dyadic/rational/irrational refinement defining Tangora’s connected space, its connected open intervals and closed totally disconnected cover, and its covering, category, and path properties.

- `Spaces/BingExampleG.lean` and the accompanying `BingSeparation`, `BingCylinders`, `BingCoverObstructions`, `BingPositiveCovers`, `BingCardinality`, `BingBasicProperties`, `BingFinalProperties`, and `BingExtremal` modules: Bing’s full binary cube and Michael’s finite-support subspace, finite-coordinate compatibility, separation and covering properties, cardinalities, and parity-colour obstructions.

- `Theorems/ClosureComplementWords.lean` and `Spaces/ClosureComplementSubsets.lean`, `FourteenRealSubsets.lean`, `FiniteRealIntervalSums.lean`, `RealRaySums.lean`: the fourteen closure–complement words, the exact real-line example attaining fourteen, and identifications of its finite interval sums and open-ray sums.

- `Spaces/ClosedRealRaySums.lean` and `ClosedRealRayProperties.lean`: three complementary subsets from the fourteen-set example, identified with sums of closed rays, closed intervals and an isolated point, with their chart properties.

- `Spaces/ClosureComplementClosure.lean`: the compact closure of the fourteen-set example, its clopen convergent-sequence component, and its chart properties.

- `Spaces/ComplementClosureIntervals.lean`: the explicit disjoint open intervals complementary to the closure of the fourteen-set example, and their homeomorphism with the countable sum of real lines.

- `Spaces/ClosureComplementChart.lean`, `ClosureComplementOriginal.lean` and `ClosureComplementComplement.lean`: the original fourteen-set subset and its complement, including their category, sigma-compactness and local-connectedness obstructions.

### Unified construction and source-completion results

- `Theorems/PlaneChains`, `PlaneChainCharts`, `CrookedWalks`,
  `CrookedWalkRealization`, `RectangleChains`, `MetricCrookedChains` and
  `CrookedPlaneRefinement`: actual finite traversals, plane charts, quantitative
  closure refinements and hereditary-indecomposability criterion.
- `Spaces/PseudoArc`, `PseudoArcArcLike`, `PseudoArcProperties` and
  `PseudoArcEndpoints`: the compact connected nondegenerate plane limit, nested
  subcontinua, arbitrarily small-fiber interval maps and prescribed endpoints.
- `Theorems/CompactLimits`, `SequentialInverseLimit` and `NestedSubcontinua`:
  reusable compact connected intersections, dependent-product inverse limits
  with precise projection hypotheses, and generic continuum obstructions.

`Spaces/RationalErdosDimension.lean` proves dimension one for the ordinary
rational-coordinate Erdős space. `Spaces/RefinedErdosInfinity.lean` uses
`Theorems/DenseOpenRefinement.lean` and `RefinementSequence.lean` for its
complete property profile. Both complete Erdős coordinate presentations remain
available; the reader pages use their checked source identification.

`Theorems/CompactCountablyCompact.lean` treats proper preimages and products
with a compact factor. `Spaces/NovakProducts.lean` and `NovakPair.lean` give
non-pseudocompactness of the square and the exact involution pair.
`Theorems/StoneCech{Construction,Universal,RemainderInterface}.lean` provide
the evaluation closure, its universal comparison, and the remainder interface.
`Spaces/DeletedOrdinal{Square,Functions,Compactification,Properties}.lean`
construct the deleted closed ordinal square, prove its complete profile,
and identify the whole square as its Stone–Čech compactification.

`Theorems/Dowker{Product,Interval,CompactProduct}.lean` prove both directions
of Dowker's characterization. The positive product theorem works with any
compact regular second-countable second factor.

`Theorems/Selective{Ultrafilters,Diagonal,Points}.lean` distinguish function
selectivity, finite Ramsey properties and topological P-points.
`Theorems/DistanceRamsey.lean` proves that on free ultrafilters on ℕ, two-colour
tests on distances alone characterize selectivity and hence imply the P-point property.
It also proves selectivity on ℤ by passage to a half-line.
`Vendor/TallIdeal/Main.lean` gives Mira's obstruction to tall analytic Ramsey ideals.
`Theorems/SelectiveAvoidance.lean` applies it to nowhere dense families of selective points.
`Theorems/SpecialPoints.lean` treats P-points, weak P-points and punctures.
`Theorems/Mathias{Cones,Decision,Sigma,Envelope,Analytic}.lean` prove the
analytic/coanalytic partition theorem for free selective ultrafilters on
the actual Cantor-product space of infinite subsets.

`Theorems/ParameterizedHL.lean` proves [parametrised Halpern–Läuchli for
finite products](../notes/halpern-lauchli/README.md). Every infinite subset
of the chosen levels contains infinitely many monochromatic levels with
its own initial segment as parameter, all of one fixed colour.
`ParameterizedHL/Grid` and `Limits` give simultaneous decisions on products
of cylinders. `Ranks` and `Fusion` prove recurrence and perfectness.
`Diagonal`, `PositiveLevels` and `PrescribedHits` retain positivity for a
specified ideal and allow the successful indices to be prescribed exactly.
`TraceLevels`, `CompactEscape` and `MadLevels` treat compact traces, selective
ultrafilters and almost disjoint families. `BaireLevels` and `UniformLevels`
give uniform convergence on a perfect rectangle. `AnalyticTests` proves
simultaneous convergence for analytic families under a subsequence hypothesis.
`PsiHits`, `AnalyticPsi` and `CpMADPsi` apply these results to Mrówka spaces
and to the pointwise topology on their continuous functions. `Theorems/CpWeight`
bounds the weight of a pointwise function space.

`Theorems/IdealForcing/` develops the [ideal applications](../notes/halpern-lauchli/ideal-applications.md).
`SelectiveBorelTest` characterises selectivity using Borel families on
Cantor space and `NonselectivePPoint` constructs a separating example under CH.
`JoinRepresentation` represents Borel hulls of sums of ideals as joins of
restrictions under CH. `LuzinJoins` treats the case of dense positive
singletons. `CountableSectionProper` gives the fusion proof for the
atomless factors used in `CountableSectionJoin`. `CountableSectionTests`
uses the perfect rectangle theorem to decide a positive set of coordinates
on one compact condition.

`Theorems/RealIntervalOperations.lean`, `RealSubspaceEmbeddings.lean`,
`ReciprocalMetricExamples.lean`, `HarmonicSequenceIllustrations.lean`,
`BoundedMetricExamples.lean` and `CompressedMetricExamples.lean` complete
the finite real-line and metric illustrations. `RealLineIllustrations.lean`
collects their published statements. `OrderTopologyIllustrations.lean`
supplies convex components, connected-order necessary conditions and
punctured-order disconnection, reusing the existing order theory.

### Intervals with ultrafilter endpoints

* `Spaces.UltrafilterIntervals` augments the real line by two copies of the
  free ultrafilters at each point. `UltrafilterIntervalRegions` restricts
  the construction to [open sets](../content/families/ultrafilter-intervals/index.md).
  `UltrafilterIntervalExamples` compares intervals and disconnected sets,
  keeping a basis of compact open sets and unique sequential limits.

### The directional interval

`Spaces.DirectionalInterval` adds an ordinary label at each interior
level of the split interval. `Spaces.DirectionalIntervalExamples`
collects the results for the [powers of the directional interval](../content/families/directional-interval-powers/index.md).
Basic boxes are compact and weakly contractible. At least two factors
make them arc connected. The power is sequentially compact exactly
below the splitting number.

### Hausdorff paths and arcs

`Theorems/HausdorffPathImage.lean` proves compactness and metrizability of path
images. `PathLoopErasure.lean` constructs minimal closed domains;
`GapExtension.lean` extends constantly across their gaps. `PathParameter.lean`
constructs a real parameter using continuous running maxima, and `PathToArc.lean`
extracts injective paths and proves the global and local path-to-arc implications.

`Theorems/ScatteredMetricGDelta.lean` assigns well-founded isolating neighbourhoods
using Cantor–Bendixson derivatives, proves scattered metric subspaces are Gδ sets,
and deduces complete metrizability. `Theorems/ScatteredZeroDimensional.lean` proves
a countable closed discrete cover exists, constructs clopen separators in normal
spaces with such covers, and deduces zero-dimensionality for scattered metrizable spaces.

`Spaces/CompleteErdosSpace.lean` defines the dyadic-coordinate closed subspace of
real ℓ², proves completeness, total separation, second countability and cardinality
continuum. `CompleteErdosClopen.lean` proves that no clopen neighbourhood of zero
lies in its unit ball. `CompleteErdosProperties.lean` deduces failure of sigma-compactness
using `Theorems/SigmaCompactZeroDimensional.lean`, which constructs clopen separators
in normal Hausdorff sigma-compact totally disconnected spaces.
- `Spaces/BoxRealProperties.lean` and the `BoxReal` modules it imports: the countable real box product, its separation and covering obstructions, its Baire property, the eventual-equality quotient, and paracompactness under CH. `Theorems/LocallyCompactCompression.lean` and `CountableShrinkingRefinement.lean` supply the general compression and refinement lemmas.

`Theorems/FilterAttachment.lean` attaches filters to an isolated lower layer,
proves scatteredness and the eventual-domination obstruction to countable
metacompactness. `Spaces/CocountableFibreSpace.lean` selects uncountable fibres
of all natural-valued functions and attaches their cocountable filters. It proves
T₁ separation, anticompactness and the separation and covering obstructions.
`Spaces/CocountableFibreProperties.lean` chooses two copies of the reals as the
lower set, proves failure of extremal disconnectedness and computes cardinality
as two to continuum.

`Spaces/CompleteErdosBoundedClopen.lean` rules out bounded clopen neighbourhoods
of zero; `CompleteErdosTruncation.lean` uses finite-prefix replacement to extend
this to every nonempty clopen subset. `Theorems/NormInfinityEmbedding.lean`
constructs a normalized graph embedding and proves that adjoining the origin
to the image of a closed set gives a closed set. `Spaces/CompleteErdosInfinity.lean`
uses it to construct a complete metric connected space with a dispersion point,
proving second countability and cardinality continuum. `CompleteErdosInfinityProperties.lean`
proves failure of sigma-compactness using the punctured space's recovery map.

`Theorems/ProductRealBaire.lean` proves that arbitrary products of real lines are
Baire by nested cylinders with compact coordinate restrictions.
`Spaces/RealsContinuumPower.lean` proves separability of the continuum real power
by finite interpolation, embeds the natural-number power as a closed subspace,
and derives the separation, covering and local compactness obstructions. It
also computes the cardinality and proves failure of pseudocompactness.
- `Spaces/BernsteinPlane.lean` and `BernsteinConnectedSet.lean`: a specified first-category representative of Bernstein's paired-choice plane construction, with all chart properties and the two-sided continuum intersection proofs.
- `Theorems/BernsteinRecursion.lean` and `BernsteinMeagreReservoir.lean`: continuum-length fresh pairs and a meagre plane set meeting every nondegenerate continuum in continuum many points.
- `Theorems/PlaneSeparation.lean`, `RectangleIVT.lean` and `PlaneRectangle.lean`: compact totally disconnected separation, the rectangle intermediate value argument and compact continua outside disjoint plane opens.
- `Theorems/CompactAvoidance.lean` and `DenseCompleteGDelta.lean`: the compact totally disconnected cover obstruction and the G-delta property of dense completely metrizable subspaces.

`Theorems/CompleteLocallyConnected.lean` proves that completely metrizable
locally connected spaces are locally path connected. `LocallyConnectedPaths.lean`
constructs finite chains of small connected neighbourhoods;
`MetricBanachEmbedding.lean` gives a closed Banach embedding of a complete
metric space. `ConnectedPolygon.lean`, `ConnectedPolygonRefinement.lean` and
`ConnectedPolygonLimit.lean` implement polygonal paths, uniform refinement
bounds and the continuous limit in the closure of the original neighbourhood.

`Theorems/ClosedDiscreteSubset.lean` extracts a countably infinite closed discrete
subset containing a prescribed point from a noncompact Lindelöf T₁ space.
`Theorems/CollapseDispersion.lean` proves that the complement of a closed collapsed
set embeds openly in the quotient and that collapsing a set containing a dispersion
point preserves dispersion. `Spaces/CollapsedErdosInfinity.lean` constructs a
perfectly normal, paracompact, separable Baire dispersion-point space that is not
first countable or σ-compact and has cardinality continuum.

`Theorems/HilbertNormGraph.lean` proves that coordinates and the norm determine
Hilbert-space convergence and give a topological graph embedding.
`Theorems/FiniteFibreDisconnected.lean` proves total disconnectedness for a T₁
space with a continuous finite-fibre map into a totally disconnected space.
`Spaces/ErdosNormExtension.lean` adjoins a point to the dyadic Erdős norm graph,
producing a second-countable, completely metrizable, totally disconnected space
that is not totally separated and has cardinality continuum.
- `Spaces/NovakSpace.lean` and its `Novak` companion modules: the involution-based
  Novak construction, countable compactness and its failure in the square,
  finite compact subsets, the main properties, and nonnormality under CH
  (`NovakNormalCH.lean`); `NovakNotNormal.lean` proves nonnormality in ZFC
  (`NovakSpace.not_normalSpace`): the traces on the space of the closure of countably many
  selected points and of the ultrafilters with a prescribed image under the first unpairing
  coordinate are disjoint closed sets that no continuous function separates.
- `Theorems/NovakRecursion.lean`, `NovakUltrafilterEmbedding.lean` and
  `NovakDisjointSupports.lean`: cardinal-safe fresh selection, ultrafilter
  extensions and the cardinality of infinite closed subsets of beta N.
- `Theorems/StoneCechRemainder.lean`, `StoneCechButterflyStep.lean`,
  `StoneCechButterflyRecursion.lean`, `StoneCechButterflyCH.lean` and
  `ButterflyNonextension.lean`: countable support and separation arguments,
  the omega-one butterfly construction under CH, and its extension obstruction.

- `Theorems/SquareSequence/`: `Walk.lean` defines `SquareOmegaOne`, a closure-free variant of
  `□_{ω₁}` on `ω₂` (not claimed equivalent to it), with the walk step `nxt` and the step count
  `rho2`; `Coherence.lean` proves that `ρ₂` differs boundedly along any two ordinals (`d`, its
  subadditivity); `Unbounded.lean` proves, using Fodor's lemma on the points of cofinality `ω₁`,
  that `ρ₂` and `d` are unbounded on every unbounded set; `FanTightness.lean` defines the sequential
  fan `fanTopology I` and proves that `SquareOmegaOne` implies that the square of the fan with `ℵ₂`
  spines has tightness above `ℵ₁`.

- `Forcing/Square/` and `Axioms/Independence/SquareOmegaOne.lean`: the consistency of
  `SquareOmegaOne` with ZFC. `Sentence.lean` states the closure-free principle inside a transitive
  model and as a first-order sentence; `Poset.lean` defines the poset of initial segments of such a
  sequence on `ω₂`; `Closure.lean`, `Bound.lean` and `Chain.lean` prove its `σ`-closure through a
  canonical lower bound of a chain; `ChainStep.lean` and `OmegaOneChain.lean` build `ω₁`-chains by
  recursion inside the model; `Preservation.lean` shows that it adds no new functions from `ω₁` and
  preserves `ω₁` and `ω₂`; `Density.lean` and `Generic.lean` show that the generic union is a
  closure-free square sequence. `Axioms/Independence/SquareOmegaOne.lean` proves that the sentence
  is faithful to `SquareOmegaOne` in the ambient universe and assembles the certificate
  `squareOmegaOneConsistentWithZFC`.

`Theorems/IndependentLinkedMatrix.lean`, `LinkedRowFilter.lean`,
`IndependentLinkedFilters.lean`, `LinkedOKRefinement.lean`,
`LinkedSequenceRequirements.lean`, `LinkedFilterRecursion.lean`,
`OKUltrafilters.lean`, `OKPoints.lean` and `WeakPPoints.lean` construct a weak
P-point which is not a P-point in ZFC. `StoneCechRemainderCopies.lean` embeds the
remainder as a clopen subset of every puncture. `Spaces/WeakPPointDeletion.lean`
proves the puncture's local compactness, omega boundedness, failure of strong
omega boundedness and the remaining proved profile; normality is an explicit
researched question.

`Spaces/RudinDowker.lean` and its `Rudin` companion modules define the original
finite-uniform-cofinality space, prove collectionwise normality, failure of
countable paracompactness and hereditary normality, and compute the exact
cardinality aleph_omega^aleph_0. `RudinStatements.lean` collects the complete
profile and the closed-tail obstruction. `Theorems/DiscreteFamilies.lean` is
the reusable indexed-family interface; `FullNormalCountableParacompact.lean`
proves countable paracompactness from point-star refinements.

`Theorems/BardylaOsipov.lean` proves the uniform κ-bounded example theorem
and its converse for T₁ targets. `Spaces/BardylaOsipov.lean` gives the
construction for each cardinal, including the strongly connected
ω-bounded regular space. The plank, finite-list topology and Wallman
extension are separate modules under `Theorems/BardylaOsipov/`.

`Theorems/KojmanShelah/Scale` constructs a cofinal scale on an infinite
subproduct of the finite alephs using club guessing and exact upper bounds.
`Spaces/KojmanShelah.lean` uses it to construct a collectionwise normal
Dowker P-space of cardinality ℵ_(ω+1) in ZFC with character and tightness ℵ_ω.

`Spaces/SouslinDowker.lean` builds a first-countable locally compact Dowker
space of size ℵ₁ from a binary Souslin tree. It has a nonnormal square and
is collectionwise normal and hereditarily realcompact.

`Theorems/ProjectiveTree/` studies spaces indexed by a Souslin tree with a
continuous colour map. `Presentation` states the hypotheses, `Covers` proves
hereditary Lindelöfness, `Factor` and `Images` treat maps into second-countable
spaces, and `Clopen` treats connected colour spaces. `Schedule`, `Bits`, `Space`
and `Markers` construct such a space from a binary Souslin tree, and
`Realization` obtains every nonempty second-countable space of size at most ℵ₁
as an open image. `Diagonal`, `Products` and `Delta` refute the small diagonal
property, the Lindelöf property for products of distinct colour fibres, and
the Δ property. `LowCodes`, `SplitCube` and `DenseGdelta` restrict codes to a
countable level and obtain pairwise disjoint dense Gδ sets. `SplitOpen` puts
each point in the closures of two disjoint open sets. `RealBasis` and
`RealDimension` treat any space generated by its clopen sets and one real
function. It is a union of two zero-dimensional pieces, and if hereditarily
Lindelöf all its subspaces have covering dimension at most one. `MapCones`
sends high cones into cones under continuous injections, `HomeoColours`
recovers a connected second-countable T₀ colour space from the topology, and
`ColourOrbits` shows that open orbits make closed invariant sets of colours open.
`Spaces/ProjectiveTree/` takes the unit interval as the colour space under CH.
Its `ProductValues` treats the endpoint fibres, and `Weight` computes the
weight, character and π-character of the general construction.
`DimensionValues` shows that the covering dimension is exactly one, and
`OrbitValues` that homeomorphisms preserve the union of the endpoint fibres,
so the orbits are not all open.

`Spaces/TodorcevicPairs/` proves three ZFC existence theorems. A pair of
first-countable spaces has hereditarily separable and hereditarily Lindelöf
finite powers on each side but an uncountable closed discrete mixed diagonal.
The consecutive powers construction separates powers n and n + 1 at 𝔟.
`Threshold/Lower.lean` gives strict bounds on densities and subcovers
of subspaces of the lower power. `Threshold/Compact.lean` proves
countability of compact subsets, and `Threshold/Values.lean` specialises
the cardinal bounds to the three-sheet space. A tower gives a compact
ccc nonseparable space of size 𝔠.
`TowerInvariants.lean` computes its density, weight, character and
pseudocharacter, all equal to 𝔱.

`Theorems/IndecomposableInverseLimits.lean` provides compact projection and
indecomposability criteria. `IndecomposableContinua.lean` and `Composants.lean`
prove the general local-connectedness and path obstructions, while
`ContinuumArcs.lean` isolates the real-line injection criterion.
`Spaces/BucketHandle.lean` and `DyadicSolenoid.lean` use the actual tent and circle
squaring maps; their `Arcs` companion modules prove that every proper
nondegenerate subcontinuum is an arc. `IndecomposableExamples.lean` collects the
profiles and explicit arcs, with compact group structure and translation
homogeneity proved for the solenoid.

The realcompactification of Rudin's original space now has an explicit dense
inclusion, real-function extension and identification with the Hewitt
evaluation-closure model, together with disjoint open partition refinements.
The generic real-ultrafilter and ordinal-refinement arguments are separate from
the coordinate construction.

`Theorems/HereditaryUnicoherence.lean`, `HereditarilyUnicoherentSubcontinua.lean`,
`MonotoneMapsAndLimits.lean` and `MonotoneInverseLimits.lean` give connected
preimages, subcontinuum local connectedness and inverse-limit preservation,
including non-surjective bonds through their actual projection images.
`SimpleClosedCurves.lean`, `ArcCircleGluing.lean`, `UniqueArcs.lean` and
`Dendrites.lean` prove the standard no-circle characterization and the monotone
inverse-limit theorem for dendrites, including the one-point case.

`Theorems/UniformCone.lean` and its `Paths`, `LocalProperties`, `Product`, `Metacompact` and
`Category` companion modules construct the uniform-height cone and prove its
path, compact-factor, covering and category facts. The general countably
metacompact product theorem is in `CountablyMetacompactProducts.lean`.
`Spaces/UniformCorkscrewCone.lean` specializes the construction to the existing
Tychonoff corkscrew and proves its full profile.

`Theorems/PointedClopenExtension.lean`, `PointedClopenCorrespondence.lean`,
`PointedClopenBackAndForth.lean` and `PPointHomogeneity.lean` prove CH
homogeneity of P-points through a pointed version of the existing clopen
matching construction. `PContinuumPointHomogeneity.lean` shows that `P_κ`-points
(`κ > ℵ₀`) are P-points and transfers the CH theorem to the `P_𝔠`-points of the
free-ultrafilter remainder. Ordinary and pointed proofs share signature-preserving
homeomorphism reconstruction and relation insertion. `ClosedClopenSeparation.lean`
and `PPointClosedIntersection.lean` supply the closed-subspace separation and
one-point-intersection lemmas for the continuing puncture construction.
`FirstCountableLinearlyLindelofCh.lean` proves, by a closing-off argument of
length `ω₁`, that under CH every first-countable Hausdorff linearly Lindelöf
space is Lindelöf (the Arhangel'skii–Buzyakova cardinality bound in the form
needed under CH). `FirstCountableNormalCwh.lean` carries out Tall's induction on the
cardinality of closed discrete sets in first-countable normal `T₁` spaces: countable,
regular (Fleissner's diamond for stationary systems) and countable-cofinality steps, with the
singular step of uncountable cofinality as a hypothesis; point-separated sets are `G_δ`.
`FirstCountableNormalCwhSingular.lean` supplies that step under GCH (Tall's thin assignments,
with a greedy choice of distinct representatives), so under the diamond for stationary systems
and GCH such spaces are collectionwise Hausdorff.
`CountablyParacompactCwh.lean` runs the same diamond argument with countable paracompactness in
place of normality (Watson 1985): a locally finite expansion of countable discrete families of
closed sets (Watson's Lemma 3) replaces the normal separation. Under the diamond for stationary
systems, closed discrete sets of size `ℵ₁` in first-countable Hausdorff countably paracompact spaces
are separated, and a closed discrete set of regular size `κ` yields `κ` disjoint nonempty open sets
(so extent is at most cellularity).

`Theorems/MooreProductNotCountableUnionMetrizable.lean` proves that a countable product of developable
spaces is developable, and (van Douwen–Lutzer–Pelant–Reed, Example 2.1) that the countable power of a
separable first-countable space with an uncountable discrete subspace is not a countable union of
metrizable subspaces, by a Baire category argument in the power of the discrete copy; with the
Niemytzki plane this gives a Moore space that is not a union of fewer than `𝔠` metrizable subspaces
under the continuum hypothesis.

`Theorems/MartinAxiomCentredSubfamily.lean` shows that under `MA(ℵ₁)` every `ω₁`-indexed family in a
ccc poset has an uncountable centred subfamily, and `SzentmiklossyFirstCountableLSpace.lean` uses it
for Szentmiklóssy's theorem: under `MA(ℵ₁)` a regular hereditarily Lindelöf first-countable space
(in particular one with a point-countable base) is separable.

`Theorems/LocallyCountableClopens.lean` gives a clopen base in a regular
locally countable space. `Theorems/LocallyCountableCube.lean` maps an uncountable
locally countable zero-dimensional space into a Boolean cube so that adjoining
the origin yields a Lindelöf space with a non-Gδ point.

`Theorems/MrowkaBoundingNonEmbedding.lean` proves the Bardyla–Nyikos–Zdomskyy example: an almost disjoint
family on `ℕ` (the columns and the graphs of a prefix-coded unbounded family) whose Mrówka space has
weight at most `𝔟` and embeds in no Hausdorff first-countable countably compact space.

`Theorems/CollectionwiseNormal.lean`, `DiscreteOpenRefinements.lean` and
`Developments.lean` provide arbitrary-index expansions and discrete closed
refinements. `SigmaDiscreteBase.lean`, `SigmaLocallyFiniteNormal.lean`,
`LocallyFiniteMap.lean`, `NagataSmirnov.lean` and `BingMetrization.lean` construct
the metrics needed for both Bing criteria and Nagata–Smirnov sufficiency.
`Spaces/BingHBasic.lean`, `BingHSeparation.lean`, `BingHCovers.lean`,
`BingHProfile.lean`, `BingHObstructions.lean` and `BingExampleH.lean` give the
full natural-valued Example H with globally high parity neighbourhoods.
`RudinCollectionwiseExample.lean` reuses Rudin's space for the strict converse
to the full-T4 implication.

`Theorems/ArcLikeApproximation.lean`, `ArcLikeStages.lean`,
`InverseApproximationMaps.lean`, `InverseApproximationLimit.lean` and
`ArcLikeRepresentation.lean` construct interval inverse systems from fine
surjections. `InverseLimitConjugacy.lean`, `ArcLikeOntoRepresentation.lean` and
`ArcLikeCharacterization.lean` normalize the bonds to surjections and prove
the full characterization. `ArcLikePlaneCharts.lean`, `ArcLikePlaneStages.lean`
and `ArcLikePlanarity.lean` construct a closed planar embedding through a
uniform limit of ambient-chart approximations. These results use the
nondegenerate arc-like convention; the strict fibre-diameter condition is
proved equivalent to the pairwise-distance formulation.

`Theorems/NonPPointClopenSequence.lean`, `PPointClosedConstruction.lean`,
`PPointClosedUnion.lean`, `SeparatedSequenceClosure.lean`,
`SeparatedSequenceRemainder.lean`, `SeparatedFamilyRemainder.lean`,
`LocalParovicenko.lean`, `SeparatedFamilyLocal.lean`, `OrdinalFamilyInterior.lean`
and `ClosedPPointCopies.lean` construct a closed copy of the remainder making
any prescribed point a P-point under CH. Its actual carrier is the closure of
one point from each separated clopen piece, with the selected points removed.

`Theorems/LeafBundle033.lean` constructs a surjection to the closed ordinal square
with nowhere dense corner fibre, by clopen avoidance and a recursion on fibres. `WeightConstructions.lean`,
`OrdinalSquareCorner.lean` and `PSets.lean` establish its hypotheses.
`ClosedSetCollapse.lean`, `CollapseClopens.lean`, `CollapseParovicenko.lean`
and `CollapseOnePoint.lean` identify the actual one-point model with the
existing collapse and reconstruct the remainder. `ClosedImageNormality.lean`,
`PunctureTransfers.lean` and `CHPunctureNonnormal.lean` prove the full CH
nonnormality theorem for deletion of any point. The clopen avoidance step
shares its fibre-neighbourhood adjustment with `PointedClopenExtension.lean`.

`Theorems/StoneFiniteCode.lean`, `StoneCodeLimits.lean`, `StonePower.lean`,
`ClosedDiscreteNaturals.lean`, `StoneFactors.lean` and `StoneMetricProducts.lean`
prove arbitrary uncountable discrete-natural-power nonnormality, its normal
product factor obstruction and the exact metric-product criteria.
`PerfectCountableProducts.lean`, `SorgenfreyBoxes.lean`,
`SorgenfreyMixedInterior.lean`, `SorgenfreyResidual.lean` and
`SorgenfreyPerfectProducts.lean` prove G-delta closed sets for finite and
countable Sorgenfrey powers. The older plane and continuum-power endpoints
now specialize these general results without changing their public interfaces.

`Theorems/SineResolution.lean`, `SineResolutionAtomic.lean`,
`HereditarilyDecomposable.lean`, `ContinuumwiseDenseSets.lean` and
`SineResolutionCovers.lean` give actual radial insertion and its countable
selection and subcontinuum theory. `HereditarilyDecomposableInverseLimits.lean`
proves preservation under bonds monotone on every subcontinuum.
`SimultaneousSineResolution.lean`, `SimultaneousSineResolutionAtomic.lean`
and `SineResolutionSelectedSets.lean` resolve countably many distinct points
at once and construct the next selected set. `Spaces/ArclessDecomposableContinuum.lean`
and `ArclessDecomposableProperties.lean` construct the actual recursive
inverse limit and its complete profile, including hereditary decomposability
and singleton path components. No planar identification is asserted.

`Spaces/ArclessPol.lean` resolves a fan over Pol’s compactum to obtain a connected
compact metrizable space with singleton path components which is weakly infinite-dimensional
and fails countable dimension. `PolFan` and `PolLayers` supply the point-finite cover,
`SineGate` and `SineGateConnected` the interval resolution, and `Theorems/ArclessLiftDimension`
the dimension argument. `Spaces/PolPeano.lean` embeds any nonempty compact metrizable
space in a Peano continuum by extending a surjection from the Cantor set.
`Spaces/PeanoPol.lean` applies this to Pol’s compactum and proves the dimension properties.

`Spaces/BranchingPointed.lean` gives contractions fixing any chosen point of the complete
rationally branching tree. `Spaces/BranchingStabilizers.lean` gives nonidentity
homeomorphisms fixing such a point by permuting sibling subtrees.

### Order/cardinal bounds and van Douwen's space

`Theorems/LocalCharacter.lean` constructs minimum-attaining neighbourhood bases.
`OrderRefinement.lean` proves the principal-initial-set construction and its
character, regularity and zero-dimensionality preservation theorems.
`CoveringDegree.lean`, `ClosureCardinality.lean`, `SuccessorCardinalStages.lean`,
`CardinalClosingOff.lean` and `LindelofCharacterBound.lean` construct closure nets
and the closing-off recursion proving the full Hausdorff Lindelöf–character
cardinal bound. `CompactCharacter.lean`, `PerfectCardinality.lean`,
`GdeltaSplitting.lean`, `BinaryClosedTree.lean` and `CechPospisil.lean` construct
the countable and transfinite binary trees giving the full Čech–Pospíšil bound,
including singular infinite cardinals.

`Theorems/MADDiagonal.lean`, `MADPositive.lean`, `MADPCollection.lean`,
`MADRestriction.lean`, `MADSplitting.lean`, `MADSlicing.lean`, `MADPullback.lean`
and `MADLabelled.lean` construct an actual countably sliced labelled maximal
almost-disjoint family, reusing the existing ZFC MAD existence theorem.
`MADPartition.lean` constructs two complementary positive sets.
`Spaces/VanDouwenTopology.lean`, `VanDouwenCompact.lean`, `VanDouwenFrechet.lean`,
`VanDouwenSequences.lean` and `VanDouwenProperties.lean` build the basic ZFC
closed-subbasis space, prove compactness, the Fréchet property, unique sequential
limits and the full property profile. `Spaces/VaughanLocalCountability.lean`
enriches the existing Vaughan construction with countability of bounded-rank
parts and compact countable open neighbourhoods.


### Infinite-chain extensions

* `Spaces.InfiniteChainExtension` studies a compact hyperconnected space
  with an increasing chain above one point. `InfiniteChainProjection` shows
  that the projection is open with continuous sections.
  `InfiniteChainCompact` and `InfiniteChainPaths` detect compactness and path connectedness on the
  original space. `InfiniteChainCoSober` characterises co-sobriety and
  `InfiniteChainExamples` gives three [examples](../content/families/infinite-chain-extensions/index.md).

### Triple arrows and a dispersion point

* `Spaces.TripleArrow.Basic` describes the clopen subsets of the triple arrow,
  the lexicographic product of the unit interval with a three-point chain.
  `TripleArrow.Fibres` makes middle points of nearby copies converge to whole
  chains, so that a clopen set contains every fibre it meets, and
  `TripleArrow.LocalCompactness` finds compact neighbourhoods.
* `Spaces.DispersionExtension` adds a point with a prescribed smallest
  neighbourhood. `TripleArrow.Dispersion` combines the two in a locally compact
  space with a dispersion point and an unbounded continuous real function.

### Subspaces of van Douwen’s space

* `Spaces.VanDouwenSubspaces` proves the KC square property of every
  [proper subspace](../content/families/van-douwen-subspaces/index.md).
  `VanDouwenDensity` and `VanDouwenAlpha` study density and convergence,
  including the complement of a singleton.

### Todorčević's strong S-space

`Theorems/EventualBounds.lean` and `BoundingScale.lean` provide the shared
bounding-number and actual increasing unbounded-scale interfaces.
The `Theorems/TodorcevicStrongS*` modules construct coherent ordinal codes,
meeting relations, the recursive compact clopen neighborhoods and their
finite-power hereditary-separability and perfect-normality proofs.
`TodorcevicStrongSRealRefinement.lean` constructs a genuinely finer topology
on an arbitrary real subset of cardinality aleph one under the same hypothesis.
`Spaces/TodorcevicStrongS.lean` selects the actual space under b=aleph one;
`TodorcevicStrongSResults.lean` packages its published construction results.
`Theorems/FullNormalSeparable.lean` proves the shared implication from
separability and full normality to Lindelöfness without separation assumptions.


### The universal dendrite

`Theorems/DendriteArcs.lean`, `DendriteRetractions.lean`, `DendriteFiniteTrees.lean`
and `DendriteTreeRepresentation.lean` establish finite-tree approximations and
inverse-limit representations. The arc-attachment, marked-extension and prefix
modules construct compatible embeddings; `DendriteUniversality.lean` and
`DendritePlanarity.lean` prove the universal and planar embedding theorems.
`DendriteFiniteBoundaries.lean` and `InfiniteComponentBoundaryOrder.lean`
provide the finite-boundary basis and its unbounded finite lower bounds.
`Spaces/UniversalDendrite.lean` and its companion modules construct the actual
inverse limit, its retained stages, branch points, universality, boundary order
and complete property profile.

### Initial projections in products

[`Theorems/ProductStages.lean`](TopologyByExample/Theorems/ProductStages.lean)
expresses agreement below a stage by equality of restrictions. The fibres of
these projections are closed for T₁ factors. The lemmas on saturated sets
apply to any relation, including agreement on a fixed factor together with
the initial coordinates of a second factor. For a well-founded order,
`exists_extension_on` and `exists_extension` extend a given initial segment
by solving equations whose right-hand sides depend only on earlier coordinates.

[`Theorems/ProductSplits.lean`](TopologyByExample/Theorems/ProductSplits.lean)
treats the case where the new coordinate is free over one fibre. It proves that
the partial stages are closed if each rule is continuous off that fibre, and
that every earlier stage is the projection of each later stage.

[`Theorems/ProductBoxes.lean`](TopologyByExample/Theorems/ProductBoxes.lean)
shows that the projection to an initial segment is open. An open set saturated
at a stage therefore has a basis of boxes on finitely many earlier coordinates.
At a cover step in a linear order, a neighbourhood splits into a neighbourhood
in the earlier coordinates and a condition on the one new coordinate.

[`Theorems/ProductStageMetric.lean`](TopologyByExample/Theorems/ProductStageMetric.lean)
pulls a compatible metric on a countable initial product back to the full
product. Its zero sets are the fibres of the projection. For compact factors,
each open set containing a fibre contains a whole pseudometric ball around it.

### Interpolation over concentric annuli

[`Theorems/AnnulusMap.lean`](TopologyByExample/Theorems/AnnulusMap.lean)
defines a function of a radius with a prescribed value on each of a sequence of
shrinking closed annuli, using a given path across each gap between them. It is
continuous at every radius larger than some inner radius.

### A free Souslin tree from diamond

`Theorems/ProjectiveFree` builds a tree of integer sequences in which every
set of pairs of nodes reflects. `Recursion` is a well-founded recursion with
a local condition, `Rows` defines nodes and the tree, `Stage` and `Limit`
carry out successor and limit levels, and `Diamond` proves existence. The
proof is by Deklan Webster. Its declarations keep the namespace
`OpenProblems.Resolved`, where they were first proved.
`BinaryCodes`, `Normal`, `Reflection` and `Tree` map the integer letters to
two letters and obtain a normal binary Souslin tree reflecting pairs.
`ReflectingData` uses it in the marker construction of `ProjectiveTree`.
`PairControl` selects countable subfamilies on separated pairs, `PairCover`
and `OffDiagonal` characterize Lindelöf sets off the diagonal, and `Square`
shows that for T₁ colours the square is Lindelöf exactly for one colour.
`Movement` bounds the image of the moved points of a continuous map,
`Rigidity` and `Selfmaps` deduce rigidity, and `Interval` gives the example
with colours in the unit interval.

`Theorems/ProjectiveParity` adds two lemmas on the integer tree. `Labels`
prescribes finitely many letters above a node, and `Relations` reflects a
relation on pairs from two extension tests. `Spaces/ProjectiveParity` maps
the integer letters to three bits of even parity and takes the sum of the
three marker spaces. `Encoding` and `Family` give the construction, `Cones`,
`MixedControl` and `Mixed` prove that products of two different summands are
hereditarily Lindelöf, and `Square`, `Triple` and `Cube` show that every
subspace has a Lindelöf square while the cube is not Lindelöf. `MixedMaps`
and `Movement` treat continuous maps and rigidity, and `Basic`, `Category`,
`Size` and `Values` compute the remaining properties.

`Theorems/SouslinPowers` extends the reflection of pairs to relations on
finite tuples of nodes, allowing repeated branches. `Requirements`, `Tasks`,
`Limit`, `Bounds`, `Reflection` and `Diamond` adapt Deklan Webster's
construction. `Family` chooses finitely many binary projections whose only
missing joint word is zero, and `Space` forms the sum of their marker spaces.
`Cylinders`, `Attain`, `Selection`, `Strips` and `Positive` show that all
powers of subspaces below the number of summands are Lindelöf, and `Negative`
that the next power of the whole space is not. `FiniteProducts` proves that
Lindelöf subspaces of finite products of completely regular functionally
countable spaces are functionally countable. `Properties` and `Threshold`
deduce that under diamond any finite exponent at least two can be the first
non-Lindelöf power of a functionally countable weak P-space.

### Simultaneous diamond guesses

[`Theorems/DiamondArrays.lean`](TopologyByExample/Theorems/DiamondArrays.lean)
codes a countable family of arrays on `ω₁ × ω₁` by one set of ordinals.
In any prescribed club a diamond sequence guesses all their initial squares
correctly at a common limit stage. The corollaries for countable sets of rows
serve the zero-dimensional, connected and measure-carrying Fedorchuk constructions.

### Nyikos's diamond Dowker space

`Axioms/Diamond.lean`, `Theorems/DiamondLadders.lean` and
`DiamondEnumerations.lean` give the standard stationary guessing principle and
its ladder and enumeration consequences. The discrete compact extension,
compact open refinement, coherent open union and well-founded choice modules
supply the shared recursive topology machinery.
`CountableClopenSeparation.lean` and `CountableClopenEnvelopes.lean` contain
the countable separation and envelope lemmas independently of the construction.
The `Spaces/Nyikos*` modules perform the actual recursion on ordinal blocks,
prove the global and finite-height separation invariants, and construct the
locally compact, hereditarily normal, hereditarily separable scattered space.
`NyikosDowker.lean` selects the space under diamond;
`NyikosPublicationResults.lean` collects its construction, closure, normality
and ladder properties. Its failure of countable metacompactness proves that
it is a Dowker space. The separate alpha-one compactification refinement is
not asserted by these modules.


### Countability and bounded sets in free topological groups

`Theorems/FreeCountability.lean` uses word maps and real characters to
transfer countability, separability and countable networks. The modules
`FreeBounded`, `FreeBoundedCategory` and `FreeBoundedCriteria` treat words
as functionals on bounded continuous real functions. They give compact
bounds and criteria for first countability, local compactness and Baire
category. `FreeBoundedLength` identifies the norm with reduced length in
the abelian case. On the free group this controls length after abelianisation.

### Cover selections and cardinal characteristics

The covering games in Journal 71–74 use the two response sizes and
four information rules of `Theorems/CoverGames.lean`.
`FortissimoPowers`, `FortissimoLookups` and `FortissimoBounded` also
allow arbitrary prescribed sets of visible innings. `TargetFamilies`
gives the finite-to-single selection theorem for families of filters
and the Markov criterion for families of subsets. `ChoquetCharacterization`
uses an ordinal rank and induction on closed sets to construct
strategies. `CompactFilterGame` detects compact filter members on
$k$-Menger spaces. `PointwiseCountableType` applies this to neighbourhood
filters, including those of $W$-spaces and Čech-complete spaces.
`Theorems/LocalHausdorffRothberger.lean` uses adaptive selections to prove
that compact subspaces of a locally Hausdorff Rothberger space are scattered.
`Theorems/GroupableTupleSelections.lean` uses clopen partitions and groupable
ω-subcovers to obtain Rothberger selections for finite tuples.

`Theorems/TwoMarkovGrid/` rules out winning 2-Markov Menger strategies.
`GridCovers`, `GridChoice` and `GridGame` defeat such a strategy on an
uncountable grid of points with locally finite thinnings. `GridProducts`
applies this to products of uncountable weak P-spaces. `GridPSpace` and
`GridRank` show that a Hausdorff 2-Markov Menger P-space is submaximal
with empty second Cantor–Bendixson derivative.

`Theorems/OmegaLindelofPowers.lean` proves that a space is ω-Lindelöf exactly
when every finite power is Lindelöf. `Theorems/CpTightness.lean` applies this
criterion to countable tightness of spaces of continuous functions with
pointwise convergence. The forward transfer allows any metrizable target.
The converse uses a nonconstant path in a T₁ target and complete regularity
of the domain. `Theorems/CpOrdinalRestriction.lean` uses the real case to
distinguish the pointwise function spaces on the open and closed ordinal
intervals at ω₁, despite the continuous bijection given by restriction.

The clopen image in `Theorems/CpClopen.lean` identifies points on which
every clopen indicator agrees. `CpClopenDensity`, `CpClopenCountability`,
`CpClopenSeparable` and `CpClopenConnected` give interpolation, countability
and compactness tests, including the two constant Boolean functions on the
interval. `CpSigmaCompact` uses Baire category in the uniform norm to test
σ-compactness of real and interval-valued pointwise function spaces.

`OmegaSelectionPowers` gives the Menger and Rothberger versions of the
finite-power criterion. `FreeSelectionWords`, `FreeSelectionReflection`
and `FreeSelection` apply them to both Markov free groups. The `CpFan`
modules treat ordinary and strong countable fan tightness, including
their behaviour under constructions, the α₄ criterion for Fréchet–Urysohn
spaces and the compact cover application. `FreeCpSelection` identifies
the two selection principles on the groups with the corresponding fan
tightness properties of the space of continuous real functions.

`MengerProduct`, `MengerProductReal` and `MengerProductSize` study
productivity of Menger spaces under an explicit hypothesis. It suffices
to test pairs of subsets of the real line. The resulting finite-power
criterion gives countable unions of ω-Menger subspaces and Menger
subgroups generated by large sets. `MillerOmegaSelection` encodes open
covers by a closed relation to deduce ω-Menger selection for all
ω-Lindelöf Menger spaces under the Miller principles.

`Theorems/CpCountability.lean` and `CpSeparable.lean` treat countable
networks, local bases, separability, and pullback along injections and
quotient maps. `CpInterpolation.lean` prescribes values on a finite set.
`CpTransfers.lean` applies this to category and also treats pointwise group
operations, contractions and full products on discrete domains.
`CpOrdinalLinear.lean` proves linearity of pullback and shows that extension
to the terminal ordinal is discontinuous.

`BorelSelectionDelta`, `BorelSelectionBalls`, `BorelSelectionImages` and
`BorelSelection` give strong measure zero for metrizable images of
δ-spaces and Rothberger spaces. Under Borel's conjecture the images
are countable. `BorelAgreement` gives a sufficient condition on families
in Baire space. `Forcing/Principles/SparseAgreement` expresses this condition internally and verifies its
interpretation in the ambient universe.

`Theorems/GammaSelection.lean` gives the indexed selection theorem used by
`CpGamma.lean` in the Gerlits–Nagy characterisation. `GerlitsNagyDelta.lean`
proves that the liminf property passes to continuous images and implies
ω-Lindelöfness. It reduces the γ question to separable metrizable images
using a countable family of continuous functions. For compact Hausdorff
domains, `CpCompact.lean` characterises both sequentiality and the
Fréchet–Urysohn property by scatteredness. The proof uses scattered images
and countable joint evaluations in one direction, a dyadic system and the
outer measure of the image of a cozero set in the other.

`DeltaBlocks`, `DeltaTall`, `DeltaMatrix` and `DeltaReal` construct a δ-set
of reals without the γ property under CH. The `DeltaPytkeev` modules give
the Pytkeev property for pointwise convergence on a δ-space, the clopen
criterion on zero-dimensional spaces, and the transfers for the Pytkeev
property. `Spaces/DeltaSet.lean` supplies a named example and its real
function space, which is Pytkeev and fails to be Fréchet–Urysohn.
In the opposite direction, `PytkeevTests` and `PytkeevBorel` give strong
measure zero for every real image of a domain with Pytkeev real function
space. For Tychonoff domains, Borel’s conjecture then gives the
Fréchet–Urysohn property of the function space.

`Reznichenko`, `ReznichenkoBasic` and `ReznichenkoMaps` treat disjoint
finite selections at closure points. `OmegaGroupable`, `GroupableSubcovers`,
`SigmaCompactGroupable` and `ReznichenkoIndexed` treat groupings of open
ω-covers. `CpReznichenko` transfers the grouping condition to pointwise
convergence. The `ReznichenkoConverse` modules give the converse for
functional shrinkings, a clopen characterisation on zero-dimensional
T₁ domains, and a comparison with the Pytkeev property. `OmegaFiniteUnion`
and `ReznichenkoUltrafilter` distinguish two conditions on finite blocks.

`Theorems/SelectionCovers.lean`, `SelectionPrinciples.lean` and their companion
modules define family-based omega and gamma covers and single, finite and
finite-union selections. The continuous-image modules prove the Hurewicz and
Menger characterisations for zero-dimensional Lindelöf spaces. The critical
cardinal and selection diagram modules construct extremal real witnesses for
the eight minima determined by b and d. `SplittingNumber.lean` adds the actual
splitting-number minimum to the shared eventual-domination foundations.

The scale, compact-prefix and support-enumeration modules construct the
bounding-scale example with Hurewicz finite powers, and the exact-size-d
Menger non-Hurewicz example. `MengerNotHurewicz.lean` combines the b=d and b<d
cases without assuming regularity of d. `SelectionCardinalResults.lean`
collects the general statements used by the exposition.

`Theorems/LuzinGeneric.lean`, `LuzinGenericRecursion.lean` and
`LuzinRealSubsets.lean` provide the persistent-cover recursion and the general
real Luzin lemmas. `Spaces/GenericLuzinSpace.lean` constructs its CH example;
`GenericLuzinSelection.lean` passes from enumerated ambient covers to arbitrary
omega covers and proves Rothberger selection in every finite power.

`Spaces/LongLexicographicOrder.lean`, `LongLexicographicPaths.lean`,
`LongLexicographicOrdinals.lean` and `LongLexicographicProduct.lean` construct
the long sum of lexicographic Hilbert-cube blocks and its compact endpoint
extension. Their product is connected, locally connected, totally path
disconnected, countably compact and nonnormal. Closed block-minimum embeddings
reduce nonnormality to the ordinal product. The factor files also prove that
the long sum is weakly locally compact, countably and sequentially compact and
fails the countable chain condition (the intervals between consecutive block
minima), and that the extension is sequentially compact and not first countable
at its final point; the product file transfers these to the product, which is
ω-bounded, and computes that every one of these spaces has cardinality continuum.

`Theorems/PathlessCone.lean` and its `Regular`, `Connected` and `Dowker`
companions construct the uniform cone with lexicographic Hilbert cube height,
including the empty-base case. They prove separation, connectedness,
pathlessness and reflection of local connectedness and covering properties.
The `Local` companion proves that height fibres are closed copies of the base,
reflects first countability, pseudocompactness and (to compactness of the base)
weak local compactness, refutes the countable chain condition over a nonempty
base, proves second category over a base with an isolated point, and computes
the cardinality over a base of at least continuum size.
`Spaces/LexicographicDowkerCone.lean` specializes it to Rudin’s space.

`Spaces/SolomonTopology.lean` and its `Families`, `Maximality`, `ZeroDimension`
and `Covering` companions construct Solomon’s three-layer scattered space from
maximal almost-disjoint reflected sequence families. `SolomonScattered.lean`
collects its completely regular, totally separated, scattered profile and the
failures of zero-dimensionality, normality and countable metacompactness.
The dense-interior Baire obstruction is shared through
`Theorems/CountablyMetacompactDecreasing.lean`.

`Axioms/BinarySouslinTree.lean` states a purely combinatorial tree-existence
context. `Theorems/SuslinTreeOrder.lean` and `SuslinTreeCompletion.lean` construct
a complete nonseparable ccc line from it. `NowhereSeparable.lean`,
`SuslinCarrier.lean` and the `Ordered*` modules supply its local reduction,
covering, separation and path properties. `Spaces/SuslinProperties.lean` and
`SuslinLine.lean` collect the selected line and its profile. No formal implication
from diamond is claimed.

`Theorems/PerfectlyNormalCompact.lean` proves perfect normality for compact
products with a second-countable factor and for closed continuous images.
`CompactPathlessCone.lean` collapses the bottom fibre of a compact product;
`Spaces/SuslinCantorCone.lean` uses a bounded closed interval in the selected
Suslin line as its height. The resulting compact perfectly normal space is
connected and totally path disconnected, but not locally connected.

`Spaces/RudinDiagonal` compares two normal surfaces in ZFC.
Rudin's piecewise linear changes of height preclude even a small diagonal.
The second atlas uses translations in a fixed vertical coordinate, which
give a Gδ diagonal. Neither surface admits a coarser metrizable topology.
The proofs use the fibre tests in `Theorems/RudinDiagonal/Traces`.

`Axioms/ClubGuessingStar.lean` states Good's club-guessing principle using only
ordinal ladders and cofinal intersections. `Spaces/GoodDowker*` constructs the
ordinal Dowker example from it. `Spaces/GoodManifoldConstruction.lean` constructs
the actual manifold by coherent transfinite attachment of intervals to a long
strip. The topology on the origins is induced from the resulting surface;
its closed embedding transfers the covering and complete-normality obstructions.
The surface is normal, arc connected and locally arc connected. Six direct facts
in `GoodManifoldProperties.lean` determine its full 28-property study profile.

`Theorems/ChartDiagonal` gives a criterion for a coarser metrizable topology
using closures of diagonal sections. It also constructs line bundles over
surfaces with a prescribed closure test. Under CH, `Spaces/ChartDiagonal/Manifold`
uses one of these bundles to produce a perfectly normal, hereditarily separable
three-manifold with a Gδ diagonal and no coarser metrizable topology.
`Consequences` rules out a normal square and a regular Gδ diagonal.
`Construction` collects the chart, translation and projection theorems.

`Forcing/Ambient/`, `Forcing/Certificates/` and `Axioms/Independence/` connect the forcing library's internal axioms to the
Lean propositions used by the axiom records. `Forcing/Ambient/Ordinals.lean` and `Order.lean`
compute the library's relativised notions in the universe `Set.univ : Set ZFSet.{0}` and transfer
between `o.ToType` and von Neumann ordinals; `Forcing/Ambient/Tree.lean` translates `ZFSet` binary
sequences to integer codes; `Forcing/Ambient/Poset.lean` translates between the library's forcing
posets in the universe and Lean preorders; `Forcing/Certificates/Basic.lean` defines the certificates
`ConsistentWithZFC`, `IndependentOfZFC` and `SplitByConsistentHypotheses`. `Axioms/Independence/`
proves, for the continuum hypothesis and the five cardinal-arithmetic axioms (`CH.lean`), clubs
and stationary sets (`Club.lean`), diamond (`Diamond.lean`), club-guessing-star
(`ClubGuessingStar.lean`), normal binary Souslin trees (`BinarySouslinTree.lean`) and Martin's
axiom at `ℵ₁` (`MartinAxiomAleph1.lean`, using the reduction of Martin's axiom to small posets in
`Axioms/MartinsAxiomSmallPosets.lean`), that the library's sentence read in `ZFSet.{0}` is
equivalent to the Lean proposition, and packages the library's countable transitive models as
`IndependentOfZFC` certificates for those propositions; `Joint.lean` gives two joint
`ConsistentWithZFC` certificates, `BinarySouslinTree.lean` three more and
`MartinAxiomAleph1.lean` three more. `DiamondStatGch.lean` certifies diamond for stationary systems jointly with GCH (Model 1, `L`). `SmallPowerAboveContinuum.lean` gives an `IndependentOfZFC`
certificate for "some cardinal `κ < 𝔠` has `𝔠 < 2 ^ κ`", which fails under the continuum
hypothesis and holds when `ℵ₁ < 𝔠 < 2 ^ ℵ₁`. A certificate concerns the sentence only: a Lean proof of `H → P` is not a ZFC
derivation, and no topological statement is certified independent of ZFC.

`Axioms/PseudoIntersectionAlephOne.lean` proves that `MA(ℵ₁)` gives `ℵ₁ < 𝔭`.
`Theorems/WeissCountablyCompact.lean` proves Weiss's theorem in the form: if `ℵ₁ < 𝔭`, every
countably compact regular space whose closed sets are `G_δ` is Lindelöf, hence compact; no `T₁`
hypothesis is used, so it applies to Mathlib's `PerfectlyNormalSpace` under `MA(ℵ₁)`.
`Theorems/CompactPerfectlyNormalSeparable.lean` removes the Hausdorff hypothesis from "under
`MA(ℵ₁)` every compact perfectly normal space is hereditarily separable" through the separation
quotient. `OpenProblems/Conditional/` uses these for twelve perfectly normal frontier problems
(TBE-OP-4826 to 4829, 4862 to 4867, 4871 and 4872): each holds under `◊` (`UnderDiamond.lean`:
Ostaszewski's space, the uniform cone over it, or the compact Suslin interval), fails under
`MA(ℵ₁)` (`UnderMartinsAxiom.lean`), and gets a `SplitByConsistentHypotheses` certificate
(`Splits.lean`). A split is not a proof that the problem is independent of ZFC, nor that Lean
leaves it undecided. `MeasurableCardinal.lean` shows that four frontier problems asking for a space
that is not realcompact (TBE-OP-6657, 6721, 6722 and 6774: fully normal, completely metrizable,
metrizable, CW-complex) are each equivalent to the existence of a measurable cardinal, using
`Theorems/NonRealcompactMeasurable.lean`; it settles none of them and carries no certificate.

The shared `BrownMonotone*` theorems prove increasing open-plane exhaustion by
radial engulfing and stabilization. The generic `PrueferAttachment*` and
`PrueferCorridor*` modules construct compact fibre envelopes, supported motions
and controlled slit maps. `RelativeOpenEmbedding.lean`, `SlitCompletion.lean` and
`SlitCompletionContinuity.lean` give identity extension, the exact completed sum
carrier and continuity across its new fibre. The real-product normality theorem
uses the general locally finite closed-cover lemma in `NormalRealProduct.lean`.

`Theorems/UniformConeCompact` proves compactness and perfect normality of the
bounded uniform cone, and reflection of local connectedness and metrizability.
`Spaces/CompactSuslinInterval` supplies the compact nonseparable interval used
in five additional conditional study constructions.

`Theorems/ArcObstructions` and `Theorems/UltraconnectedBiconnected` prove ZFC
study obstructions for locally arc-connected regular or ultraconnected spaces
and for ultraconnected biconnected spaces without a dispersion point.
`Theorems/UniformConeTransfers`, `Theorems/PathlessConeTransfers`, and
`Theorems/ProductTransfersExtra` complete transfer rules on existing operators.
`Theorems/HasClosedPoint`, `Operators/WedgeAt`, `Operators/Wedge`, and
`Operators/PointBlowUp` supply the closed-point wedge sum and single-point
indiscrete tail and loop blow-ups with their transfer libraries.

`Theorems/ScatteredObstructions` proves that every path-connected scattered space
and every connected, locally connected, scattered space is strongly connected.
`Spaces/CofiniteWithDiscreteTail` builds a T₁, hyperconnected, arc-connected,
locally arc-connected, non-countably-metacompact space. `Theorems/DoubleJonesConnected`
and `Spaces/BernsteinNiemytzkiCorkscrew` build the full and deleted
Bernstein–Niemytzki corkscrews: regular, arc-connected, locally arc-connected,
countably metacompact, non-completely-regular spaces (non-functionally-Hausdorff
and functionally Hausdorff respectively).

`Theorems/CompleteArcSpace` builds the complete arc space $A(X)$ over any space
$X$, preserving Hausdorffness, normality, and complete normality while embedding
$X$ as a closed subspace and achieving arc connectedness and local arc
connectedness; `Spaces/RudinArcSpace` (ZFC) and `Spaces/NyikosArcSpace` ($\diamondsuit$)
instantiate it on Rudin's and Nyikos's Dowker spaces. `Spaces/ScatteredOmegaOneInterval`
(with `ScatteredOmegaOneDoubleTop`) and `Spaces/ScatteredDoubleInterval` provide
connected, scattered, non-strongly-connected ZFC examples (normal/countably compact,
non-normal/countably compact, and non-normal/non-countably-metacompact).
`Spaces/HewittCondensedBernsteinNiemytzki`, `Spaces/KModifiedHewittCorkscrew`, and
`Spaces/SplitOriginHewittCorkscrew` supply strongly connected, locally arc-connected,
countably metacompact examples that are regular, Urysohn non-regular, and Hausdorff
non-Urysohn respectively.

`Theorems/NormalArcObstruction` proves that every normal, connected, locally arc-connected
space is arc connected. `Theorems/DispersionLocallyConnectedObstructions` proves that every
locally connected space with a dispersion point is path connected, locally path connected,
and strongly connected, and when T₀ and normal is also completely normal, scattered, and
countably metacompact. `Theorems/HewittBaseCondensation` builds a generic Hewitt condensation
over any nonempty base space $B$ with a closed embedding of $B$ and open retractions reflecting
local connectedness and local path connectedness; `Spaces/HewittCondensedRudinArc`,
`Spaces/HewittCondensedComb`, and `Spaces/HewittCondensedBernsteinCone` instantiate it on
`RudinArcSpace`, `CombSpace`, and the uniform cone of the Bernstein plane.
`Spaces/ConnectedLongPlankCorkscrew` and `Spaces/HewittCondensedLongPlank` build a regular,
strongly connected, locally connected, non-path-connected, countably metacompact space.

`Theorems/T0BiconnectedNoDispersionObstructions` proves that every non-T₁, biconnected,
dispersion-free space that is locally connected or path connected is finite and completely normal.
`Theorems/KnasterDowkerBouquet` constructs a dispersion-point bouquet over any totally
disconnected base space, instantiated in `Spaces/KnasterRudinBouquet`,
`Spaces/KnasterNyikosBouquet` ($\diamondsuit$), `Spaces/KnasterOmegaOneBouquet`,
`Spaces/KnasterTychonoffPlankBouquet`, `Spaces/KnasterDeletedPlankBouquet`,
`Spaces/KnasterDeletedCorkscrewBouquet`, `Spaces/KnasterTychonoffCorkscrewBouquet`, and
`Spaces/KnasterNonUrysohnBouquet`. `Theorems/CompleteBernsteinSpace` constructs a connected,
locally connected, totally path-disconnected, non-strongly-connected space over any base space,
instantiated in `Spaces/RudinBernsteinSpace`, `Spaces/NyikosBernsteinSpace` ($\diamondsuit$),
`Spaces/ScottArensBernsteinSpace`, `Spaces/IrregularLatticeBernsteinSpace`,
`Spaces/TychonoffCorkscrewBernsteinSpace`, and `Spaces/DeletedCorkscrewBernsteinSpace`.
`Spaces/HewittStarDoubledCircle`, `Spaces/KhalimskyOmegaOne`, `Spaces/HewittTelophase`,
`Spaces/HewittStarIndiscreteLoop`, and `Spaces/HewittStarIndiscreteTail` supply non-Hausdorff
strongly connected examples. `Theorems/RayExtensions` builds the ray extension and reverse
natural-number extension, instantiated in `Spaces/RayExtensionComb`,
`Spaces/RayExtensionBernsteinCone`, `Spaces/RayExtensionRudinArc`,
`Spaces/ReverseNatExtensionCantor`, `Spaces/ReverseNatExtensionBernstein`, and
`Spaces/ReverseNatExtensionOmegaOne`. `Spaces/BernsteinTPDCorkscrew`,
`Spaces/HewittBernsteinTPD`, `Spaces/KModifiedHewittBernsteinTPD`, and
`Spaces/SplitOriginHewittBernsteinTPD` construct strongly connected, locally connected, totally
path-disconnected, countably metacompact regular, Urysohn non-regular, and Hausdorff non-Urysohn
examples.

`Theorems/ScatteredStudyObstructions` proves that every completely normal, locally connected,
scattered space is locally path connected, every biconnected scattered space is strongly connected,
and every dispersion-free biconnected scattered space is finite and locally connected.
`Theorems/OpenExtensionArcObstruction` proves that the open extension of a nonempty totally
path-disconnected space is not arc connected. `Theorems/OpenNatExtension` builds the open
natural-number extension on `B ⊕ ℕ`, paired with `Spaces/SierpinskiCircle` and eight
instantiations (`OpenNatSierpinskiCircle`, `OpenNatHewittStar`, `OpenNatIndiscreteLoopCircle`,
`OpenNatIndiscreteLoopCube`, `OpenNatKhalimskyOmegaOne`, `OpenNatTychonoffPlank`,
`OpenNatCantorIndiscrete`, and `OpenNatBernsteinIndiscrete`). `Theorems/HewittTPDCondensation`
and `Spaces/HewittTPDRudinBernstein` build a regular, strongly connected, locally connected,
totally path-disconnected, non-countably-metacompact space. `Theorems/DispersionTail` and
`Spaces/DispersionTailOnePointNat`, `Spaces/DispersionTailSolomonScattered`, and
`Spaces/DispersionTailRudinDowker` supply non-T₁, strongly connected, dispersion-point examples.

`Theorems/UniqueSequentialLimits` defines the separation properties `UniqueSequentialLimitsSpace`
(US) and `KCSpace` (KC), proves the chain `T₂ → KC → US → T₁`, and proves that every biconnected
US space is totally path disconnected. `Theorems/CantorBendixsonRank` defines the iterated
Cantor–Bendixson derived sets and `FiniteCantorBendixsonRankSpace`, proves that discrete spaces
and finite T₀ spaces have finite Cantor–Bendixson rank, that finite Cantor–Bendixson rank implies
scatteredness, and that every regular normal space of finite Cantor–Bendixson rank is zero
dimensional. `Theorems/AuxiliaryStudyTheorems` proves that every ultraconnected space with a
closed point is compact.

`Theorems/T1BiconnectedTPD` proves that every T₁ biconnected space is totally path disconnected,
and `Theorems/NotT1BiconnectedNoDispersion` proves that every non-T₁ biconnected space without a
dispersion point has exactly three points (hence is finite and completely normal).
`Theorems/CompactBiconnectedObstructions` proves that every compact Hausdorff, weakly locally
compact Hausdorff, or σ-compact normal Hausdorff biconnected space has at most one point.
`Theorems/BiconnectedFiniteRemoval` proves Miller's finite-removal theorem and
`Theorems/PolishBiconnectedSeparators` proves the Polish countable-separator obstruction.
`Theorems/CorkscrewDispersionTree`, `Spaces/CorkscrewDispersionTreeUnit`, and
`Spaces/CorkscrewDispersionTreeRudin` construct regular, strongly connected dispersion-point
spaces (both countably metacompact and non-countably-metacompact) in ZFC.
`Theorems/DiamondScatteredQuotient`, `Theorems/DiamondScatteredConstruction`,
`Theorems/DiamondScatteredProperties`, and `Spaces/DiamondScatteredInterval` construct
perfectly normal, Hausdorff, scattered, non-zero-dimensional spaces (both totally separated and
non-totally-separated) under $\diamondsuit$. `Theorems/Miller*` and `Spaces/MillerBiconnectedSet`
complete the CH construction of Miller's (1937) planar biconnected set without a dispersion point.

`Theorems/MarkerTree`, `MarkerRigidity`, `MarkerPiece`, `MarkerSpace`, `MarkerDim`,
`MarkerPieceDim`, `MarkerSpaceDim` and `MarkerSpaceFin` build rigid biconnected Polish spaces with a
dispersion point: a railway tree in `ℓ¹` of marked pieces (complete Erdős space wedged with a
bridge whose ends no clopen set splits) over a totally separated Polish base, its point at
infinity `H Z`, and its double `H₂ Z`, whose homeomorphism group is abelian and uncountable; the
dimension of the base passes to both. `Theorems/NormInfinityExtension` adds a point at infinity to
an embedded space and transfers connectedness, a dispersion point, rigidity and commutativity of
the homeomorphism group; `Theorems/PolishBaseEmbedding` embeds a Polish space in the unit ball of
`ℓ^∞` with `G_δ` range; `Theorems/ZeroDimensionalUnions` collects transfers of zero-dimensional
pieces for countable and doubled covers. `Spaces/MarkerRSW`, `MarkerNat`, `MarkerSum` and
`MarkerCut` instantiate the base as the Rubin–Schori–Walsh–Pol space, `ℕ`, the sum of its
finite-coordinate sections and its two-coordinate section. All eight spaces have the fixed-point
property: `Theorems/ErdosInfinityBranches` shows that continuous copies of the complete Erdős
dispersion space through a dispersion point, with dense union, force every self-map moving that
point to be constant.

`Theorems/CorkscrewDispersionTreeSeparation` extends `CorkscrewDispersionTree` to preserve `T₂`,
`Urysohn`, and dispersion-point status over any totally disconnected base, instantiated in
`Spaces/CorkscrewDispersionTreeTwoLimitRudin`, `Spaces/CorkscrewDispersionTreeNonUrysohn`,
`Spaces/CorkscrewDispersionTreeNonUrysohnRudin`, and
`Spaces/CorkscrewDispersionTreeIrregularLatticeRudin`.
`Theorems/CompletelyNormalConnectedScattered` proves that every completely normal, connected,
scattered space is strongly connected, while `Spaces/ScatteredOmegaOneNatTail` adds a normal,
non-completely-normal, connected, scattered, non-strongly-connected, non-countably-metacompact
example. `Theorems/MillerConeBlowUp`, `Theorems/MillerConeBlowUpBlocks`, and
`Spaces/MillerNyikosBlowUpSpaces` build the separable-fibre `MillerConeBlowUp` functor and eight
non-countably-metacompact dispersion-free biconnected spaces under $\diamondsuit$;
`Spaces/KModifiedMiller`, `Spaces/MillerAttachmentSpaces`, `Spaces/MillerCorkscrewAttachments`,
and `Spaces/MillerDiamondCompactAttachment` build the `K`-modified Miller space and eight
separable-fibre `MillerAttach` dispersion-free biconnected spaces across the countably
metacompact separation ladder.

## Conjecture 5 examples and working proofs

`Theorems/CountableDispersionSet` defines `HasCountableDispersionSet`, without
requiring the removed set to be closed or nonempty, and proves its basic
implications and homeomorphism invariance. `Theorems/PolishBiconnectedDispersion`
proves that every Polish biconnected space has this property.
`Theorems/GoSpaceDispersion` produces a countable dispersion set in
every separable generalized ordered space.
`Theorems/CdhInterpolation` moves countable sets into prescribed dense sets
in second-countable CDH spaces. It gives dispersion sets and, in the nontrivial
biconnected Polish case, closed separators inside every dense set. It also proves
a neighbourhood shrinking lemma for monotone closed-valued operators commuting
with homeomorphisms in second-countable Baire CDH spaces.
`Theorems/InfiniteRemoval` thins any prescribed infinite set to a countably
infinite deletion preserving preconnectedness under finite-deletion stability,
second countability and complete normality. For a nontrivial Polish biconnected
space without a dispersion point the remainder retains all these properties.
`Theorems/PolishGraph` proves a coordinatewise criterion for Polish graphs
and a transfer theorem for total disconnectedness on Gδ sets.

`Spaces/OscillatoryGraph` constructs the connected Polish punctiform graph of
an explicit sum of rational-pole sine functions. `Spaces/ClopenTransversalSeed`
constructs a totally disconnected Polish space with a proper compact Cantor
clopen transversal. `Spaces/DispersionDouble` constructs a Polish
dispersion-point double with a continuous circle map having no real lift.
The supporting graph lemmas are in `Theorems/OscillatoryGraph*`, and
`Theorems/ClopenPiBaseObstruction` also proves the clopen π-base obstruction
for complete Erdős space and the puncture of its dispersion-point extension.

`Spaces/ClopenDispersionTree` constructs the Polish dispersion-point space
whose puncture has no countable clopen algebra π-base but has a Polish binary
function group in the compact-open topology. `Theorems/ClopenDispersionTree*`
and `ClopenTransversalSeedPorts` build its complete metric seed tree;
`ClosedSetMetricCollapse` supplies the continuous metric identification and
puncture homeomorphism. `ClopenFunctionSpace*` proves the compact-reflection
and locally finite closed-cover theorems and applies them to the actual tree.

The CH example is canonical in `Spaces/CompleteMetricBiconnected`, with
construction modules under `Theorems/CompleteBiconnected*`.
`Spaces/CompleteMetricBiconnectedSeparable` proves that every separable
subspace is totally disconnected and that its countable core disperses it.
The superseded, identical working copies of the construction have been removed.

Completed auxiliary proofs are deliberately kept out of the library root and
the main site. Build their entry point separately:

```sh
lake build --wfail TopologyByExample.Wip.Conjecture5Research
```

The [formal proof index](../notes/connectedness-separation-study/working-notes/formal-proof-index.md)
and [research account](../notes/connectedness-separation-study/working-notes/research-account.md)
record the exact endpoints, informal arguments, corrected attempts, and
remaining separable question.

## Box products and Lawrence's theorem

- `Theorems/BoxProduct/Basic.lean`: the box topology `BoxProduct.boxTopology` (the same body as the
  copies in the problem statements), its basis and neighbourhoods, comparison with the product
  topology (`T₁`, `T₂`), criteria for continuity and for being inducing in terms of boxes, and
  closed embeddings of box products from coordinatewise closed embeddings and from extending a
  family along an injection of the index set by a constant.
- `Theorems/BoxProduct/OmegaPlusOne.lean`: `ℕ∞ ≃ₜ OnePoint ℕ`, the basic neighbourhoods `nbhd x k` in
  a box product of copies of `ℕ∞`, and closed embeddings of such box products (and of their
  countable-support `Σ`-subspaces) into box products of `OnePoint ℕ` along an injection of the index
  set.
- `Theorems/Lawrence/Regressive.lean`: pure ordinal combinatorics of gap-preserving regressive
  functions on the limits below a limit ordinal (finiteness of the finite-fibre data, the sequence
  `σ` and the set `τ`, the successor extension, and the structure of an "end" with an infinite fibre).
- `Theorems/Lawrence/PressingDown.lean`: a regressive function on the limits below `ω₁` has a
  fibre that is infinite below some limit (Fodor's lemma).
- `Theorems/Lawrence/Coding.lean`: the coding of neighbourhoods by uncountable (resp. countably
  infinite, under `2 ^ ℵ₁ = 𝔠`) subsets of `ω₁`, by fresh selection.
- `Theorems/Lawrence/Code.lean`: codes `(γ, r, u)`, their order and equivalence, the point `pt` of a
  code in the box product, chains of codes, least disagreement of incomparable codes, and the facts
  about points of successor codes.
- `Theorems/Lawrence/Closed.lean`: the open-closed sets `U(c)`, the sets `V(c)`, `D(c)`, `W(c)`, and the
  closedness of the set of points of nodes, together with open neighbourhoods of node points that
  miss the points of ends.
- `Theorems/Lawrence/Main.lean`: Lawrence's theorem (Trans. Amer. Math. Soc. 348 (1996) 187–203):
  `not_normalSpace_box_omegaPlusOne` (the box product of `ω₁` copies of `ω + 1` is not normal) and,
  under `2 ^ ℵ₁ = 𝔠`, `not_normalSpace_sigma_box_omegaPlusOne` for its `Σ`-subproduct. The proof is
  a reorganisation of Lawrence's argument.

## Lipham spaces: witnesses

Nondegenerate `T₁` biconnected spaces without a dispersion point realising rows of the
`lipham-spaces` study.

- `TopologyByExample/Theorems/LiphamGeneral.lean`: the core intersection property and the
  countable dispersion sets it gives, the failures implied by a failure of the Hausdorff axiom in
  a `T₁` space, homogeneity criteria from points not separated by disjoint neighbourhoods, a Baire
  criterion for spaces covered by open images of Baire spaces, and the failure of first
  countability at every point of an uncountable power of `ℕ`.
- `Theorems/HomogeneousDispersion.lean` and `Theorems/LiphamPerfectDispersion.lean`
  prove countable dispersion under CH for separable homogeneous Lindelöf biconnected
  T₁ spaces and for perfectly normal Lindelöf biconnected spaces that are separable
  or first countable and T₁.
- `Theorems/LiphamCdhDispersion.lean` uses point stabilisers to extend countable
  dispersion under CH to separable CDH biconnected T₁ spaces.
  `Theorems/LiphamCdhRegular.lean` proves regularity for first-countable
  separable Hausdorff CDH spaces. `Theorems/LiphamSigmaCompact.lean` gives a
  countability criterion for such spaces via compact covers.
- `Theorems/LiphamBaire.lean` rules out the locally connected Baire case
  below the first measurable cardinal.
- `Theorems/LiphamCompactSymmetry.lean` constructs disjoint dense sets in
  infinite compact and uncountable σ-compact homogeneous spaces, then applies
  these results to locally connected biconnected spaces.
  `Theorems/LiphamLindelofSymmetry.lean` extends the uncountable case to
  homogeneous Lindelöf spaces under GCH.
- `Theorems/LiphamPortProducts.lean` treats products of marked spaces with
  totally disconnected labels, with each marked fibre collapsed separately.
  A countable base at a mark forces countable compactness of the labels.
- `Theorems/LiphamCategoryCones.lean`, `Theorems/LiphamCompactCone.lean` and
  `Theorems/LiphamCompleteCone.lean` transfer Baire category, paracompactness
  for compact fibres and complete metrizability through cone blow-ups.
  `Spaces/LiphamRationalFibre.lean` supplies a second-countable nonregular fibre
  and `Theorems/CountablePowerLocalMetrizable.lean` detects nonmetrizability
  in every nonempty open set of a countable power.
  `Spaces/LiphamRationalSheets.lean`, `Spaces/LiphamPolishCone.lean` and
  `Spaces/LiphamCategoryModels.lean` give nonhomogeneous non-Baire and Polish
  examples under coanalytic induction and supply the two models for these cones.
- `TopologyByExample/Theorems/PortBouquetSeparation.lean` and `SharpBouquetSeparation.lean`: port
  bouquets and product-collar bouquets are Hausdorff, regular or completely regular when the base
  and the fibre are; over an infinite fibre the shared ports of a port bouquet are not first
  countable.
- `Theorems/CdhPairsStabilizers.lean` shows that each connected subset of the complement
  of a finite set lies in a single orbit of its pointwise stabiliser in a separable
  perfect T₁ countable dense homogeneous space. `Theorems/CdhPairs.lean` deduces
  transitivity on ordered pairs of distinct points in the compact connected separable
  and the connected locally connected Polish cases. `Theorems/CdhPairsComponents.lean`
  extends swaps across open components and is also used in `LeafBundle029.lean`.
- `TopologyByExample/Theorems/SeparableCdhOrbits.lean`: every homeomorphism orbit of a separable
  countable dense homogeneous space is open, so a preconnected one is homogeneous. The
  countable-tightness version in `TightCdhOrbits.lean` is now its corollary.
- `TopologyByExample/Theorems/ConeBlowUp.lean`: the cone blow-up of a metric space at a point
  with a separable fibre, generalising `MillerConeBlowUp.lean`, with the transfer and reflection
  of separation, countability, covering, metrizability, Baire and homogeneity properties.
- `TopologyByExample/Theorems/DoubleJonesLocal.lean`: the Jones argument localised at the upper end
  of a deleted double Jones space.
- `TopologyByExample/Theorems/IdempotentUltrafilter.lean`: a free idempotent ultrafilter on `ℤ`
  contains every subgroup `nℤ`, `n ≠ 0`.
- `TopologyByExample/Operators/SumReflection.lean`: a sum is not regular, completely regular, first
  or second countable or Lindelöf when a summand is not, and a point of a summand with no
  metrizable open neighbourhood has none in the sum.
- `TopologyByExample/Spaces/LiphamFibres.lean`: facts about the library spaces used as fibres (the
  Arens square, the deleted rational Bernstein–Niemytzki corkscrew, the Tychonoff corkscrew and
  plank, the Sorgenfrey line, `ℕ ^ 𝔠`, the double arrow square, the rational sequence topology and
  Pol's space, which is totally disconnected).
- `TopologyByExample/Spaces/LiphamSharpSymmetry.lean` proves nonhomogeneity of sharp
  bouquets and metrizability of sharp bridge bouquets over discrete spaces.
- `TopologyByExample/Spaces/LiphamSharpWitnesses.lean`, `LiphamAmalgamWitnesses.lean`,
  `LiphamPortWitnesses.lean`, `LiphamSeparationWitnesses.lean`,
  `LiphamUniformPortWitnesses.lean` and `LiphamPolWitnesses.lean`: product-collar and port bouquets
  over the metric bridge trees and the complete metric amalgam.
- `TopologyByExample/Spaces/LiphamDoubledWitnesses.lean`: doubling a point of a Lipham space keeps
  it a Lipham space; the planar Cantor tree set and the complete metric amalgam have countable
  dispersion sets.
- `TopologyByExample/Spaces/LiphamMultipliedWitnesses.lean`,
  `LiphamRefinedWitnesses.lean` and `LiphamGluedWitnesses.lean`: a point replaced by many copies,
  the topology refined at a point, and a point blown up into a fibre space, with their witnesses.
- `TopologyByExample/Spaces/LiphamThinProductWitnesses.lean`: witnesses over the thin bridge
  product over `σ(2 ^ ℝ)`.
- `TopologyByExample/Spaces/LiphamConeWitnesses.lean`, `LiphamConeSums.lean`,
  `LiphamConeFranklin.lean`, `LiphamConeDoubleArrow.lean` and `LiphamConeCorkscrew.lean`: cone
  blow-ups of the planar Cantor tree set and the complete metric amalgam.
- `TopologyByExample/Spaces/LiphamUltrafilter.lean`: copies of `ℤ` with the topology of a free
  idempotent ultrafilter, indexed by `ℕ ⊕ ℝ` and glued along a sum ultrafilter; a homogeneous,
  separable, locally connected Lipham space that is not countable dense homogeneous.

## Orbit repetition spaces

`Spaces.OrbitRepetitionExamples` collects the [orbit repetition spaces](../content/families/orbit-repetitions/index.md)
of three fans and a circle. The permutation argument in
`OrbitRepetitionActions` gives homogeneity. `OrbitRepetitionHomotopy`
reduces homotopy to the coordinate maps, and `OrbitRepetitionMenger` and
`OrbitRepetitionDichotomy` study selection and category. The fan examples
vary separability and tightness while remaining contractible.

## Homeomorphism groups: rigid slot sums, invariant summands and copies

- `Theorems/MovingCutReal.lean` constructs a continuous real function from a moved cut point
  when there are no isolated points and the homeomorphism group is abelian with finitely
  many orbits. Strong connectedness forces every cut point to be fixed.
  `Spaces/ReciprocalLine.lean` shows that without strong connectedness even a uniquely
  homogeneous Hausdorff space can have every point a cut point.
- `Spaces/RigidSlots.lean`: the sums `RigidSlots.Space m` of `m n` copies of the `2n`-th rigid
  dendrite; every homeomorphism permutes the slots of each type, so `Homeo` is the product of the
  symmetric groups (`eq_slotHomeo`); group properties, compact-open group, orbits, separability and
  metrizability read off from `m`. `Spaces/RigidSlots/Family.lean`: the family's conditions and
  member witnesses. `Spaces/RigidSlots/Compact.lean`: one-point compactifications, whose point at
  infinity every homeomorphism fixes.
- `Theorems/HomeomorphismGroupSums.lean`: a preconnected summand lacking a clopen-hereditary
  property of the other summand is invariant under every homeomorphism of the sum, so the group
  splits; `Theorems/HomeomorphismGroupSums/Records.lean` states the resulting transfers.
- `Theorems/PairOrbitActions.lean`: homeomorphisms commute when every orbit has at most two points.
  `Spaces/CrownWithLeaves.lean` and `Spaces/IsolatedAndIndiscretePairs.lean` apply this to spaces
  with six and four points, and `Spaces/PairOrbitCardinals.lean` computes their cardinal functions.
- `Theorems/DoubledLineReflections.lean` exchanges any two points of the everywhere doubled line.
  `Theorems/OrderedOpenOrbits.lean` shows that compact GO-spaces with open orbits are totally
  disconnected. `Theorems/HalfSpaceMotions.lean` moves a point of a Euclidean chart inside any
  neighbourhood, so a nondiscrete Hausdorff space with half-space charts has noncommuting
  homeomorphisms, and with three points it has nontrivial point stabilizers.
- `Theorems/BoundaryGerms/Corners.lean` multiplies Euclidean charts, with or without
  boundary. It straightens a corner by a homeomorphism from the closed quadrant to the
  closed half-plane.
- `Operators/CofinitePointTests.lean` and `Operators/CofinitePointDimension.lean`
  treat k₃, the Rothberger game and covering dimension in cofinite-point extensions.
  `Theorems/CofinitePointHomology.lean` detects nonzero first homology using an
  ordered chart. `Theorems/OpenSphere.lean` shows that a T₁ space containing
  an open sphere of dimension at least two cannot be aspherical.
- `Operators/CofinitePointHomeoTransfers.lean`: in the cofinite-point extension of an infinite
  Hausdorff space without isolated points, the added point is fixed, so the homeomorphism groups
  agree; `…/Records.lean` states the transfers.
- `Operators/DiscreteProductTransfers.lean`: the homeomorphisms of `D × X` with `D` discrete and `X`
  connected, decomposed into a permutation of `D` and slice homeomorphisms; `…/Records.lean` states
  the transfers.
- `Operators/DecoratedSuspensionCDH.lean`: decorated suspensions and two-pole extensions of nonempty
  separable spaces are not countable dense homogeneous; their unconditional `Nonempty` instances.
- `Theorems/HomeomorphismGroupNonHausdorff.lean`: a homogeneous, strongly locally homogeneous
  non-Hausdorff space is bihomogeneous, strongly 2-homogeneous when connected, and lacks the fixed
  point property when disconnected.
- `Theorems/InfinitePermutation.lean`: a permutation of infinite order on an infinite type.
- `Cardinals/FiniteProfileCopies.lean`: the finite cardinal profiles of two copies of the four-point
  crown and of the open extension of a point.
- `Theorems/CofiniteTopologyHomeomorphisms.lean`, `Spaces/FreeUltrafilterTopologyHomeomorphisms.lean`,
  `Theorems/PuncturedPlaneHomeomorphisms.lean`: homeomorphism-group values of the cofinite topology,
  the ultrafilter topology on `ℕ` and the integer-punctured plane.
- `Spaces/RigidContinuumCube/Connected.lean`: the rigid continuum cube is connected (powers of
  contractible spaces are contractible). `Spaces/RigidCubeQuotient/Nonempty.lean`: the large rigid
  dyadic continuum is nonempty.

## Spaces with prescribed homeomorphisms

Each of these directories ends in a named type, or a family of types, whose homeomorphisms are
known exactly.

- `Spaces/ContactRigid`: countable connected topologies whose homeomorphisms are the elements of a
  countable permutation group. `Realisation` is the general theorem, `MarkedSpace`,
  `EscapingSpace` and `FusedSpace` are the three families, and `Groups` holds the affine, projective
  and word actions.
- `Spaces/PeriodicMotion`: doubly transitive groups of finitary affine and projective motions, all
  of finite order. `Frame` proves the values common to the topologies and `Space` defines the family.
- `Spaces/AlmostDisjointMotion`: hyperconnected T₁ spaces built from an almost disjoint system of
  sets that a periodic group preserves. `Spaces` defines the family.
- `Spaces/PeriodicBooleanGroup`: a dense Boolean subgroup of a product in which every homeomorphism has
  finite order, its product with van Mill's group, and its punctured dense open topologies.
  `Spaces/DenseOpenTopology` and `Theorems/CubeRecursion` hold the general constructions.
- `Spaces/RadialTopology`: the radial topology on a Boolean direct sum and on its complement of a point.
- `Spaces/TamePieces`: a coarse topology on a punctured Cantor group, with its two copies and its square.
- `Spaces/SharpGraphs`: dense graphs of functions whose homeomorphisms are affine. `QuadraticGraphs` and
  `AdditiveGraphs` are the families, `GraphSums`, `JoinedGraph` and `OnePointGraph` the sums, the join
  and the one-point compactification, and `Moves` describes all homeomorphisms.
- `Spaces/RigidSplit`: a Cantor group with the points of a rigid subgroup doubled, the same space without
  a point, and a ladder of such spaces. `Spaces/SplitTorus` is a torus with points split along two
  directions. `Spaces/CayleyStoneCech` and `Spaces/RigidSumStoneCech` are Stone–Čech compactifications.
- `Spaces/CoherentLine`, `Spaces/LowerLongRay`, `Spaces/IntervalPoset`, `Spaces/PairTails`,
  `Spaces/DihedralSpace`, `Spaces/AffineLineTests` and `Spaces/UltrafilterOpens` hold one space each.
- `Theorems/HomeomorphismPieces`: homeomorphisms of sums, one-point compactifications, Stone–Čech
  compactifications and spaces joined at a cut point.

## A nonhomogeneous square root of the Hilbert cube

`Theorems/ConeSquare/OrderFactor` treats Hilbert cube factors constructed
by attaching cylinders. `TaperSquare` shrinks the fibres over the axes of
a square. `OrderSquare` combines this with the join of two finite order
complexes to identify the square of a cone with the Hilbert cube.

`Spaces/ConeSquare/Higman` applies the construction to the Higman order
complex. `Consequences` identifies the higher powers and `Orbits` shows
that the vertex and its complement are exactly the two homeomorphism orbits.
`Motions` and `Profile` give the punctures, point stabilizers and local
contractibility. `Theorems/ContractibleProducts` proves the product criterion.

## Hilbert cube Z-sets

`Theorems/UnknotExtension.lean` extends homeomorphisms between Z-sets
of the Hilbert cube. Its controlled version works in any prescribed
neighbourhood of the identity and its relative version can fix a further
disjoint Z-set. The proof combines coordinate approximations on faces
with a complete metric controlling both homeomorphisms and their inverses.

`UnknotMatch.lean` matches labelled families by a back-and-forth argument.
`UnknotDenseFamily.lean` and `UnknotVanMill.lean` apply this to a countable
family of disjoint cubes and its complement. `UnknotTraces.lean` shows that
homeomorphisms preserve the traces of suitable complementary pieces up to
permutation. `UnknotRigid.lean` uses their multiplicities to construct a
dense connected rigid open subspace of the complement.

## Subspaces and image conditions

- `Theorems/SubspaceMaps.lean` proves image and composition rules for embeddings, including
  compactness of the closure, and distinguishes the two singleton images in Sierpiński space.
- `Theorems/Subspaces/` provides proofs used by embedding queries. `Compacta`, `CorsonKernel`,
  `Symmetric` and `PiBases` treat covering properties, metrizability and π-character.
  `Closed`, `CompactTests`, `LocallyClosed`, `Refinements`, `Selection` and `Separation` give
  restriction theorems for compact generation, weak bases, open covers and separation.
  `Charts`, `Neighbourhoods`, `Open` and `Traces` treat subspaces, including chart restrictions,
  local homotopy conditions, the strong Choquet game and regular open sets.
  `Clopen` uses retractions for pseudocompactness, quasicomponents and zero sets.
  `Saturation` treats specialisation, coherence and well-filteredness for locally closed images.
  `Core`, `Dense`, `Images` and `Points` cover isolated points, discrete images and transfers from
  a dense subspace to the ambient space.
  `Sums` treats all seven image conditions under binary disjoint sums.
  `Biconnected`, `Cuts`, `Dispersion` and `LocalOrder` treat connectedness, domain theory and
  homotopy. `CWDimension` concerns weak infinite dimension. `OrdinalCozero` and `OrdinalOrder`
  treat cozero complements and compatible orders on subspaces of ordinals.
  `Arens`, `DoubleArrow`, `Dowker`, `Ordinal`, `Rectangles`, `Ultrafilters` and
  `Remainder` give explicit placements.
- Build `TopologyByExample.Wip.SubspaceExperiment` separately for the additional examples and
  elementary results in the [inclusion experiment](../notes/subspaces/README.md).
  Its `Placement`, `PairSeeds` and `MarkedSums` modules treat simultaneous choices of properties
  of the subspace and ambient space while controlling the image in a finite sum.

## Polish spaces: rigid attachments, rigid sums and wedges

- `Operators/DenseAttachment.lean` attaches pairs of identical rooted spaces at a dense
  sequence. The transfer theorems cover fixed points, paths, local connectedness, cut points,
  countable dispersion, punctiformity, rigidity and dimension.
- `Theorems/EmbeddingHeredity.lean`: properties inherited along embeddings with clopen range
  (compactness, local compactness, σ-compactness, local connectedness), along continuous
  injections (total path disconnectedness, being punctiform, a countable dispersion set) and along
  embeddings (embeddability in the real line); homeomorphic images of totally disconnected sets; a
  retract of a contractible space is contractible.
- `Theorems/DenseInjectiveSequence.lean`: a preconnected separable `T₁` space with at least two
  points has an injective sequence with dense range; separable metrizable spaces are second
  countable.
- `Theorems/PreconnectedCover.lean`: a space covered by `m` disjoint nonempty open sets and by `n`
  preconnected sets has `m ≤ n` (moved out of `Spaces/RigidDendrite.lean`, whose copy in
  `Spaces/RigidAttachments.lean` is gone).
- `Theorems/CoveringDimCountableSum.lean`: the countable closed sum theorem for covering dimension
  in normal spaces, with the swelling lemmas it uses.
- `Operators/SumPreconnected.lean`: a preconnected sum has a summand with at most one point.
- `Theorems/SumRigidSeparation.lean`: a sum of rigid spaces is rigid when a preconnected summand
  has no clopen copy in the other; the seventeen separations by clopen-hereditary properties.
- `Operators/RigidAttachmentGeneral.lean`, `RigidAttachmentOp.lean`, `RigidAttachmentDimension.lean`
  and `RigidAttachmentDispersion.lean`: the rigid-attachment operator `RigidAttachmentOp`
  (rigid-dendrite subtrees attached along a dense injective sequence) and its transfer theorems.
- `Operators/PuncturedRigidAttachment.lean`, `…Dense.lean`, `…Rigid.lean`, `…Dim.lean` and
  `…Op.lean`: the punctured rigid attachment `PuncturedRigidAttachmentOp` (the free ends of the
  attached edges removed) and its transfer theorems.
- `Operators/WedgeAtHomeomorph.lean`: homeomorphisms of a summand fixing the basepoint extend to
  the wedge. `Operators/WedgeRigidity.lean`: closed-point wedges with a summand that has a
  dispersion point, is homogeneous, or is strongly locally homogeneous are not rigid.
- `Theorems/ProductNonGroup.lean`: if the product of a preconnected space and a totally
  disconnected space admits a topological group structure, so does the preconnected factor.
- `Spaces/CubeBouquet.lean`: the convergent bouquet of cubes, main's shrinking bouquet
  `Sweep30F2Witnesses.BouquetOfCubes` (`Theorems/Consolidated/Sweep30Part05.lean`): it is metrizable,
  has the fixed-point property, has the origin as a cut point and is not rigid.
- `Spaces/DyadicL2GroupDimension.lean`, `Theorems/PolishSpacesPlaneValues.lean`,
  `Spaces/ErdosNormExtensionValues.lean` and `Theorems/PolishSpacesPseudoArcValues.lean`: values of
  the dyadic `ℓ²` group, the integer-punctured and irrational-coordinate planes, the Erdős
  norm-graph extension, and the pseudo-arc and its countable power.
- `Theorems/PseudoArcExtensionSwaps.lean` and `Theorems/PseudoArcExtensionPower.lean`: the swap
  and countable-power fixed-point arguments of the pseudo-arc solutions, moved from
  `OpenProblems/Resolved/` into the main library.

## Compact groups

`Theorems/CompactCharacterDuality` realises characters of the discrete dual
of a compact Hausdorff abelian group by evaluation. The other
`CompactCharacter` modules construct one-parameter subgroups distinguished
by finite-dimensional unitary representations. In particular, every closed
subgroup with a nontrivial identity component contains an arc through the
identity. The three `CompactCube` modules use nested compact cosets to
embed the Hilbert cube in every infinite-dimensional first-countable
compact Hausdorff group.

The `LocalGroup` modules extend the two embeddings to locally compact
Hausdorff groups. `LocalGroupArc.lean` uses rescaled powers when all compact
subgroups are totally disconnected. `LocalGroupCube.lean` combines an
open normaliser construction, finite-dimensionality of groups without
small subgroups and the dimension bound for light maps. The cube theorem
needs first countability and the arc theorem does not.

## The cone on oscillating supports

`Spaces.OscillatingSupportCube` constructs a Cantor retract of the
space of oscillating supports. `Spaces.OscillatingSupportCharacter`
and `Spaces.OscillatingSupportNetwork` give its weight, local
π-character, density and network weight. `Spaces.OscillatingSupportTightness`
and `Spaces.OscillatingSupportDiagonal` show that the space is countably
tight and has no Gδ diagonal. A retract isomorphic to the pointwise space of Boolean functions on
Cantor space witnesses the failure of compact coherence and
pseudoradiality in `Spaces.OscillatingSupportTests`.
`Theorems.UniformConeCompactTests` handles the compact subspace and
compact Hausdorff tests for cones. `Theorems.UniformConeDiagonal`,
`Theorems.UniformConeCuts` and `Theorems.UniformConeSymmetries` treat the
diagonal, cut points and homeomorphisms of arbitrary uniform cones. `Theorems.UniformConeNetwork`
passes countable networks to uniform cones and handles separable
subspaces. `Spaces.OscillatingCone` gives the
[hereditarily Lindelöf cone](../content/spaces/uniform-cone-oscillating-supports/index.md)
with the fixed-point property, on which the D-space property fails
globally and holds on every separable subspace.

## Rays with repeated attachments

`Spaces/AttachedRays` specialises the construction in `Spaces/AttachedRay/` to
the acyclic binary icosahedral complex, the suspended real projective plane,
and a wedge of both kinds of complex. The basepoint is a zero-cell. The
construction includes the ray itself as well as the attached copies. The
modules give a CW structure, dimension bounds, homeomorphisms supported on
an edge, compact-stage induction and obstructions to finite generation.
`Theorems/CompactVanishing` tests vanishing of singular homology and simple
connectivity on subspaces containing arbitrary compact sets.
`Theorems/SphereProductHomology` uses the sphere splitting to transfer finite
generation and compute Euler characteristics without a compactness assumption.

## Row spaces of wide matrices

`Spaces.PowerRowsProfiles` collects the countable and uncountable powers
of row spaces in a Cantor cube on the power set of ω₁. Simultaneous
decisions in the recursion give hereditary Lindelöfness in every countable
power. Finite variations give a Menger row space with a non-Lindelöf
finite power. `OpenProblems.Resolved.PowerRowsResolution` uses the former
construction under CH for the positive consistency side of TBE-OP-11306.

## Sequences and selection games

`Spaces/PairAlphaTree` gives a countable space satisfying α₃ and failing α₂.
Its sets converging to the root are the sets meeting each branch in a finite set.
`Spaces/OrdinalThreshold` gives an ω-Rothberger space in which every countable
set is closed and the second player has no winning strategy in the Menger game.
`Spaces/OrdinalThresholdSeparation` proves that it is strongly Choquet with groupable ω-subcovers,
and not Hausdorff.
`Spaces/OscillatingPairs` gives two rows above each countable ordinal.
`OscillatingLindelof`, `OscillatingCategory`, `OscillatingIsolated` and
`OscillatingDiagonal` treat the topology and countable images on subspaces.
`Spaces/SplitRows` and `SplitProjection` separate the two sides. `SplitExtension`
adds isolated points and `CrowdedSplitRows` takes a countable group factor.
The square in each case has an uncountable closed discrete subspace.
`Spaces/ArensFortExtension` and `ArensFortInheritance` construct a closed
embedding with a countable dense set of isolated points in the complement.
`OscillatingExtension` and `OscillatingProfile` apply this to the rows.

`Spaces/PairedMoore` combines two copies of Moore’s construction with
successive oscillation counts to separate Rothberger from ω-Lindelöf, and
`Spaces/PairedMooreSeparation` proves that it is Tychonoff.
`Theorems/PairedMooreHurewicz` and `PairedMooreSquare` prove that it is
Hurewicz and that its square is not Lindelöf.
`Theorems/RetractGames` transfers winning strategies in the cover games and the
strong Choquet game to retracts. `Operators/DuplicateGames` applies this to the
Alexandroff duplicate, lifts the compact cover games and the strong Choquet game
to it, and gives a criterion for its coherence. `Spaces/DuplicateHofmannLawson`
obtains a semiregular coherent core-compact space that is not locally compact.
`Spaces/RationalRows` adds one endpoint to the rationals for a sequence of rows,
giving a sequential nowhere locally compact space with closed retracts that is
not Hausdorff. `Spaces/RationalRowsNetwork` and `Spaces/RationalRowsSemiregular`
give its countable k-network and its regular open base.
`Theorems/LocallyCompactCoherentProduct` proves that a locally compact space
times a k₁-space is a k₁-space, and `Theorems/ClosedRetractFactors` that closed
retracts pass to factors.
`Spaces/FortissimoProduct` gives a winning Rothberger strategy and shows
that every 2-Markov Menger strategy fails on the product of the fortissimo
spaces of sizes aleph one and aleph two.

## Cardinal bounds on spaces

`Theorems/AlephOneBases` handles open extensions and the weight bound at
aleph one. `Theorems/HereditaryCardinality` proves that hereditary
realcompactness implies cardinality below every measurable cardinal.
`Theorems/LargeCardinalSpaces` and `Theorems/SizeReflections` give examples
and size comparisons for constructions. `Theorems/SharpCayley` constructs
arbitrarily large uniquely homogeneous spaces by encoding a rigid graph
on the immediate successors of every point.
`Theorems/CardinalBoundTransfers` carries smallness below measurable cardinals,
the strict bound by the power of the continuum and size aleph one through
sums, products and one-point compactifications.
`Theorems/BranchMarking` selects aleph one branches of the binary tree
with a simultaneous local constancy property. The branch indicator space
in `Spaces/LeafBundle012` uses this choice to fail cozero complementation
in ZFC.

## Realcompactness and subspaces

`Spaces/FortPlank` proves that removing one corner of a product of two
one-point compactifications can destroy realcompactness.
`Spaces/OrdinalBernsteinGraph` constructs a hereditarily realcompact
space of countable extent that fails to be Lindelöf and hence fails
to be a D-space.

## Cones with attached lines

`Theorems.ClosedMapD` and `Theorems.CompactMultiplierD` treat closed
images and perfect preimages of D-spaces. `Theorems.ConeAttachmentD`
handles uniform cones and attached lines. Both constructions preserve
and reflect the D-space property, paracompactness and sequentiality.
`Spaces.AttachedCone` combines them in the family of
[cones with attached lines](../content/families/attached-cones/index.md).
`Spaces.RankedSupportSize` and `Spaces.RankedSupportSequences` supply
further properties of the Lindelöf non-D base.

## Neighbourhood assignments

`Spaces/RankedSupports` constructs a zero-dimensional Lindelöf Hausdorff
space that fails to be a D-space. It uses finite patterns on trees of
countable rank to select a countable subcover. The support of a point
can encode the representatives of an entire closed discrete set.

## Partially Prüferised half-planes

`Spaces.PrueferCharts` and `Spaces.PrueferAtlas` describe the
[Prüfer surfaces](../content/families/prufer-surfaces/index.md) over
subsets of the real axis. `Spaces.PrueferCrossing` and
`Spaces.PrueferPseudo` give the exact tests for normality, countable
paracompactness and pseudonormality. `Spaces.PrueferExamples` includes
an uncountable λ-set of centres, obtained using `Spaces.PsiScale`. `Spaces.PruferIrrationalSpikes`
attaches lines to the full half-plane and is not projectively Menger.

## Perfect normality and realcompactness

`Spaces/ScatterPrediction` predicts the values of continuous tests on
the scattered rank space. `Spaces/ScatterRealisation` realises any
countably many of them simultaneously at arbitrarily high ranks.
`Spaces/ScatterRealcompact` deduces that this perfectly normal space of
cardinality continuum fails both realcompactness and Dieudonné completeness.

## Implications in the alpha hierarchy

`Theorems/AlphaGapProducts`, `AlphaDyadic` and `AlphaOnePointExample`
give tests using products, dyadic compacta and one-point extensions.
`AlphaOpenOrbits` and `AlphaOrbitDispersion` relate weak first
countability to the homeomorphism group. `AlphaThreeCriterion`
characterizes the second α-property on completely normal compact
Hausdorff spaces of finite rank by the size of Q-sets.

`AlphaNormalSelection`, the `AlphaTypeThree` modules and the
`AlphaSpread` modules study the effects of separation and compact
covers on selections. `FilteredCharacter` treats countable outer
bases of compact sets, `NormalNested` treats nested neighbourhood bases,
and `SubmetaRegularity` derives regularity from covering and size
hypotheses.

`Theorems/AlphaFrechet` reduces every universal implication in the five-level
α hierarchy to countable Hausdorff Fréchet–Urysohn spaces.

`Spaces/AlphaRothberger` constructs countable Hausdorff Fréchet–Urysohn
k-Rothberger spaces separating consecutive α-properties. The α₁.₅ example
uses diamond and the other three use CH. The construction preserves
single choices from compact covers while building a family of generators
for the convergent sets.

`Theorems/AlphaPsiTest` reduces each implication to one-point
compactifications of Ψ-spaces on a countable ground set.
`Theorems/AlphaPsiFrechet` tests the Fréchet–Urysohn property there.
`Spaces/CompactPsiSliceFacts` gives a separable compact Hausdorff
Fréchet–Urysohn example of rank at most three satisfying α₄ but failing α₃.

The `Spaces/AlphaTwoLeading` modules transfer local α-properties to
dense subspaces of countable regular paratopological groups. The
leading index construction follows Deklan Webster's example for
TBE-OP-4190. The examples labelled by increasing words and by the
zero-labelled family give Fréchet–Urysohn groups in the last two
gaps. The former is bisequential and answers TBE-OP-1996 in ZFC.

The `Theorems/CompactTestObstruction` argument uses images of compact
cluster sets to prove sequentiality for compactly generated Δ-spaces
and σ-discrete spaces. `Theorems/CompactTestsHP` gives tests under
hereditary paracompactness. `Theorems/StronglyKCTests` treats strongly KC
$k_1$-spaces, including the pseudoradial and scattered cases.

`Spaces/AlphaTwoGroup` constructs a countable precompact Fréchet Boolean group under
𝔭 = 𝔠. A family of characters preserves convergent triangles for arbitrary
iterated limits while preventing α₂. The two problem files `RamseyBoolean` and
`RamseyBooleanIdeal` also give the consistency statements for TBE-OP-3291 and
the counterexample direction of TBE-OP-3294.

The `Theorems/AlphaProducts` modules treat products, wedges and powers. In
particular, α₁.₅ of the countable power is equivalent to α₁ of the space.
The matrix constructions in `AlphaProductsLabels` and `AlphaProductsStrongPower`
separate preservation of Fréchet–Urysohn, α₄ and strong fan tightness in powers.

`Theorems/PiCategory` gives a common generisation for each countable set in
a hyperconnected space of second category with countable π-character. This
forces the indiscrete topology under R₀ and a generic point under either
separability or well-filteredness.

`Spaces/OrdinalGridNetwork` gives a Noetherian T₁ Baire space with a
countable network, compactly generated by Hausdorff tests but failing both
sequentiality and α₄. The almost disjoint closed sets are handled in
`Theorems/ClosedBlocks` and `Theorems/ClosedBlockTests`.

`Theorems/AlphaProductsAxesModel` separates all finite powers from the
countable power under 𝔭 = 𝔠. The union of the axes has strongly Fréchet–Urysohn
finite powers, while the countable power has countable strong fan tightness,
fails α₄ and is nonsequential.

`Theorems/SequentialNetwork` closes a countable network under finite
intersections to handle sequentially open covers. Uniqueness of sequential
limits then forces well-filteredness whenever every compact subspace has a
countable network, giving sequentiality for the corresponding k₂-spaces.

The `Theorems/AlphaTypeOne` modules give tests at infinity for Fréchet–Urysohn
selection, sequentiality and the α hierarchy. They include all five α transfers
for locally relatively compact meta-Lindelöf spaces and compact neighbourhood
tests from α₄ in pointwise countable type.

`Spaces/AlphaTwoSparseGroup` builds a countable precompact Boolean group under
𝔭 = 𝔟 whose nonempty countable powers are strictly Fréchet–Urysohn and Ramsey
but fail α₁.₅. `Theorems/AlphaTwoRamseyTargets` compares Ramsey selection and
α₄ across pointwise function spaces.

The `Theorems/AlphaOneCover` modules extend the one-point compactification
criteria to radiality, tightness and countable covers. They also give
Fréchet selection in sequential nodec spaces under R₀ or T_D and sequentiality
in nodec k₁-spaces under R₁ or k₁-Hausdorffness.

`Spaces/OrdinalPair` shows the countable network criterion for sequentiality needs
uniqueness of limits even among compact Baire $T_1$ spaces with $\alpha_1$. Every
infinite set has at most two limits. `Theorems/CoherentMultiplicity` explains why
no finite multiplicity above one can occur in a coherent $T_1$ space.

`Theorems/AlphaTwoTorusTest` tests all pairs of $\alpha$ properties on connected
pseudocompact Tychonoff spaces. `Spaces/AlphaTwoTorus*` exhibits all four gaps in
this class, the first two under additional hypotheses. The construction preserves
Ramsey selection and has a version for subgroups of products of circles.

`Theorems/RothbergerCompactTraces` uses clustering subsequences in the ambient
space to prove that countably compact subsets are finite in a Rothberger space
without injective convergent sequences.

`Theorems/AlphaOneExact*` characterizes KC, strong KC and sequential compactness
at infinity. In particular the one-point compactification is KC exactly when
the original space is a KC $k_1$-space.

`Theorems/SequentialTraces` uses closed separable subspaces to reduce transfinite
convergence to ordinary sequences in hereditarily paracompact pseudoradial spaces
of countable tightness under $R_1$ or local Hausdorffness.

`Theorems/AlphaProductsCompact*` gives the strong Fréchet conclusion in countable
products of Fréchet $\alpha_3$ factors under compactness assumptions. The same
modules give tests for sequentiality, countable tightness and compact generation
of products and powers.

`Theorems/AlphaCompactNetwork*` tests weak bases and $\alpha_1$ on first-countable
compact subspaces. A separate local network argument gives sequentiality from
compact generation under dimension or well-filteredness assumptions.

In `Theorems/ParacompactLimits`, hereditary paracompactness makes every set
of pairwise nonseparated points Noetherian. Well-filtered T₁ spaces of this
kind therefore have finite sets of simultaneous limits.
`Theorems/WeakFiniteLimits` stabilizes the set of limits by thinning and
`Theorems/ParacompactWeakLimits` applies this to weak bases and their
quotients, including the case of countable fibres.

In `Theorems/ParacompactCapture`, isolate one irreducible component of
the set of ultrafilter limits. Finite decomposition takes the place of
coherence in the proof of α₃ and Fréchet selection, giving both under
hereditary paracompactness, local compactness, well-filteredness and
any of R₀, T_D, countable dimension or a countable dispersion set.

The `Theorems/AlphaTwoUpgrade*` series proves the Ivanovskiĭ–Kuz'minov
theorem using open projections and continuous selections. In topological
groups of pointwise countable type all five α-properties are equivalent
to character below the bounding number. For ω-bounded groups, compact
subgroups containing separable subspaces suffice to pass from α₄ to α₁.

In `Theorems/SequentialFanSelection`, finite selections on decreasing
sets with a single common adherent point yield Fréchet selection in a
sequential T₁ space. Countable closed pseudocharacter and realcompact
punctures each suffice. `Theorems/SequentialFanLocal` and
`Theorems/SequentialFanCharts` transfer the result through open charts
and closed separable subspaces.

`Theorems/AlphaOneWeakSmall` and its dependencies give a weak base
criterion at the point at infinity, derive countable extent, and use
hemicompactness and compact covering games to control all five alpha
properties of the one-point compactification.

`Spaces/AlphaTwoCompact` constructs under CH a separable countably
compact Fréchet–Urysohn Boolean group with the Ramsey property and
α₃ but without α₂. The construction allows countable corrections to
the graph of a family of characters. `Theorems/AlphaTwoCompactFibres`
gives the sequentiality criterion used for the projection.

`Theorems/CompactFanSelection` gives simultaneous compact witnesses
for countably many closures, using ω-boundedness or pointwise countable
type, and transfers strong fan tightness from compact subspaces.
`Theorems/OmegaBoundedSpread` proves compactness for ω-bounded spaces
of countable spread. `Theorems/SequentialNormalQuotient` obtains
Fréchet selection and closed refinements via the Kolmogorov quotient.

`Theorems/CompactSequenceBeta` excludes copies of βℕ by transferring
subsequence selection to compact Hausdorff subspaces. This works in
k₂-Hausdorff spaces for Rothberger selection, pseudoradiality or
sequential compactness. `Theorems/CompactTraceSequential` proves
sequentiality of KC k₁-spaces with discrete layers or the Δ property.

`Theorems/AlphaOneStagesBounds`, `AlphaOneStagesOrbits` and
`AlphaOneStagesSpecial` use compact-finite subsets to study weak
first countability of the one-point compactification. Applications
include σ-relative compactness, hemicompactness and countable stars
of open covers.

New applications of the group and fan-tightness criteria appear in
`Theorems/ChoquetGroupType` and `Theorems/SequentialFanNetwork`.
Lindelöf strongly Choquet groups have countable type. In a sequential
space with countable fan tightness a σ-locally finite network and
meta-Lindelöfness suffice for the Fréchet property under preregularity
or local Hausdorffness.

In `Theorems/LocalCompactWeight`, the ccc weight bound for compact
Hausdorff spaces omitting βℕ extends to preregular spaces with compact
neighbourhoods by passing to the Hausdorff quotient and compactifying.

The `Theorems/AlphaOneKernel*` tests use the Lindelöf property of
separable closed subsets of collectionwise Hausdorff D-spaces. This
gives countable neighbourhood bases on countable traces at infinity
and transfers for all five α-properties.

The `Theorems/AlphaCrossed*` construction separates the two matrix
selections in ZFC. Countably many members of a labelled maximal almost
disjoint family supply rows, and a positive pseudointersection witnesses
failure of sequentiality in the square and countable power of a
countable Fréchet α₄ space with one nonisolated point.

The `Theorems/AlphaProductsSelection*` modules treat semitopological
groups and open orbits with commuting homeomorphisms. Automatic
continuity in Čech-complete groups gives α₄ ⇒ α₁ on such orbits.
Other cases use sequential continuity of division, uniform control
of functions on pseudocompact products, or regularity and countable
pracompactness.

The `Theorems/AlphaTwoLarge*` argument uses projections of dyadic
compactifications. If the tower number exceeds ℵ₁, every separable
subspace of a countably compact group of countable tightness lies
in a compact second-countable subgroup. Hence the group is ω-bounded,
strictly Fréchet–Urysohn and α₁.

The two compactifications in `Theorems/AlphaCrossedCompact` give a
separable compact Hausdorff Fréchet α₄ space whose square and countable
power are sequential but fail both the Fréchet property and α₄.

In `Theorems/AlphaProductsFeather*`, groups of pointwise countable
type are paracompact. Further consequences include the k-Lindelöf
property of Čech-complete Lindelöf spaces and local finiteness of
weakly locally compact preregular spaces with open orbits and
commuting homeomorphisms.

The two embeddings in `Theorems/AlphaCrossedEmbedding` and
`Theorems/AlphaWedgeAxes` put the countable example inside a compact
Hausdorff sequential space. `Theorems/AlphaCrossedFan` uses this to
prove countable strong fan tightness of the square and countable
power in ZFC.

The common graph construction in `Spaces/AlphaTwoCompact*` has a
second plan in `Spaces/AlphaTwoAdjacent*`. It gives a separable
sequentially compact Fréchet Boolean group under CH with α₂ but
without α₁.₅, by selecting columns while retaining witnesses against
almost containment of infinitely many rows.

`Theorems/AlphaProductsThinOrbits` and `AlphaProductsThinGroup` use countably many
cosets with dense union to obtain the countable chain condition and give
separability criteria in the absence of a copy of βℕ.

`Theorems/CompactCarrierBound` builds a tree of closed carriers without
separation hypotheses. `StrongKCSelection` and `CompactSequentialTests`
apply the bound to total countable compactness and to compact subspaces of
strongly KC spaces whenever the continuum is smaller than 2^𝔱.

`Theorems/AlphaTwoAbsorbTests` characterises the five α-properties in
strategically k-Menger groups via compact subgroups and convergence
at the identity. Ordered products supply the compact subgroup used to
obtain α₁ from α₄.

The `Theorems/AlphaCwhType*` modules use countable outer bases to separate
points from closed sets and shrink neighbourhoods. They treat countably
paracompact $R_1$ spaces, compact closures in collectionwise Hausdorff
spaces, and selection and extension tests at the point at infinity.

`Theorems/AlphaTwoRadialGroup` uses two countable neighbourhood tests to prove
that every radial topological group is Fréchet–Urysohn or a P-space.

The `Theorems/AlphaProductsLeading*` modules compare dense subspaces of
countable powers of leading-index groups with their label powers. A ZFC
example retains countable strong fan tightness in countable powers, while
every dense subspace already fails α₄ and sequentiality in the square.

The `Theorems/WeakSaturation` thinning criterion uses saturated members of
a weak base. `WeakHalfLimits` and `WeakHalfFiltered` cover finite dimension
and two well-filtered classes under $T_{1/2}$. `SubmaximalWeak` gives the
ordinary base and transfinite sequence tests in submaximal spaces.

The `Theorems/AlphaWRegular*` modules use countable sets obtained from
finite histories in the W-game to test separation and compact neighbourhoods.
This also gives criteria for Fréchet selection at infinity in one-point
compactifications.

The modules `LocalCompactDispersion`, `OpenComponentBase`,
`DispersionOrbitCover` and `DispersionLindelof` give base and covering
bounds for components under countable dispersion. `NormalSmallDispersion`
and `DispersionPartitionDimension` obtain covering dimension at most one
by separating two closed pairs, then gluing shrinkings on clopen pieces.

The `Theorems/AlphaTwoK*` modules characterise the stronger α-properties
using compact subgroups in nonarchimedean k-Menger groups with α₄.
The σ-compact Hausdorff case has α₁. `Spaces/AlphaTwoKExamples` excludes
k-Menger for the two countable Boolean examples.

The `Theorems/AlphaWCount*` modules extract countable families of regular
open neighbourhoods from the W-game and study the clopen Lindelöf sets
obtained from strategies at the point at infinity.

The `Spaces/AlphaProductsNoeth*` examples separate the lower two gaps
among countable Noetherian spaces. The paired labels give a Fréchet–Urysohn
α₄ space failing α₃ whose square and countable power are sequential and
fail α₄. The convergence test and the criterion for closed blocks are in
`Theorems/AlphaProductsNoethTransfer` and `Theorems/AlphaProductsNoethCriterion`.

In `Theorems/FanTightGraphs`, pseudoradiality, unique sequential limits and
countable fan tightness close graphs of continuous maps from first countable
spaces. `FanTightCurves` and `CurveQuotientTests` apply this to curves in
dimension at most one. Another test uses Gδ points in the Kolmogorov
quotient. Both give restrictions on homotopy and integral homology.

The `Spaces/AlphaProductsNoethTower*` construction uses labelled blocks
over ordinal rows. It gives the α₄ versus α₃ gap on an uncountable
Noetherian Baire T₁ space with a countable network. Compact Hausdorff
tests generate the topology although ordinary sequences do not.

In `Theorems/AlphaWeakRank*`, weak bases yield bounds on isolated
points in terms of the next derivative. These give countability tests
for spaces of finite rank, including a criterion using the k-Menger
property and a separate one assuming 𝔟 is greater than ℵ₁.

The closed-sequence tests in `Theorems/ClosedSequenceTests` and
`Theorems/FanNetworkDiagonal` use countable fan tightness to control
shrinking families of closures. They turn weak Hausdorffness or pseudoradiality
with unique sequential limits into separation and diagonal properties under
local network hypotheses.

Under diamond, `Spaces/AlphaTwoDiamond` builds a separable precompact
Boolean group with strict Fréchet–Urysohn selection and the ordinary
`k`-Rothberger property that fails α₁. Its compact blocks contain Cantor
sets, while the whole group is not σ-compact.

The ordinal endpoint extension in `Spaces/AlphaProductsNoethJoinTree`
embeds a nonempty space as a closed subspace of a Baire hyperconnected
nonsequential space with exactly the same α-properties. The binary
tree gives a compactly generated example with α₃ and without α₂.

The `Theorems/AlphaWeakCluster` modules use countable paracompactness
to control the points inseparable from a given point. Counting their
nonisolated points in a weakly first countable space gives a countable
cs*-network at the point. The cs*-network criterion works without
separation axioms.

The `Spaces/FiniteEnds` modules describe adjoining several ideal points
to a countable discrete set. The positive pseudointersection property
survives adjoining an almost disjoint family. `Spaces/ThreeIdealPoints`
uses this to separate countable fan tightness from its strong form in
a compact weak Hausdorff space with α₄ and without α₃.

The closed matrix tests in `Spaces/AlphaProductsNoethMatrixSpace`
realise, under 𝔱 = 𝔠, the two upper gaps even in countable Noetherian
hyperconnected Fréchet–Urysohn T₁ spaces.

The two-sided gap spaces of `Spaces/AlphaTwoPolar` are compact,
non-Hausdorff KC spaces. In ZFC the tower partition gives a
Fréchet–Urysohn example with α₂. Under 𝔱 = 𝔠 a second gap gives
α₁. The squares and countable powers retain the corresponding
selection property and fail sequentiality.

On Δ-spaces and σ-discrete spaces, compactness and sequential
compactness agree on all subsets. `Theorems/CompactLayerLimits`
uses this to deduce coherence and well-filteredness from uniqueness
of sequential limits.

The simultaneous limit argument in `Theorems/AlphaProductsNoethDense`
and `Theorems/AlphaProductsNoethPowers` proves that α₃ and countable
tightness give the Fréchet–Urysohn property if every discrete subspace
is finite. It suffices that the countable power have α₄.

`Spaces/AlphaTwoDual` uses the diamond group to separate compact-open
selection from the k-space tests. Its character group has only finite compact
subsets, countable strong fan tightness and a nondiscrete topology.

`Theorems/AlphaScatteredTests` counts the traces of weak bases on discrete
layers, with applications to compact neighbourhoods, selection games and
countable extent. `Theorems/AlphaScatteredCompact` counts compact sets in
scattered spaces with Gδ points.

`Theorems/FanQuotientClosures` gives the countably paracompact form of the
network tests for Gδ sets and the diagonal, including applications to
pseudoradial spaces via the Kolmogorov quotient.

`Theorems/LindelofSigmaQuotient` bounds the weight and size of Lindelöf
Σ-spaces by counting indistinguishability classes. The compact subset
bound in `LindelofSigmaBounds` works without separation hypotheses.

`Theorems/SequentialCore` controls specialisations of terms of convergent
sequences in the core of a decreasing closed family. In dimension at most
one, `Theorems/SequentialOrderTwo` obtains partial lifts of the fundamental
groups from compact point closures and the local path condition. The
parameter spaces of the finite relations are compact and sequential.

`Theorems/CompactPointClosures` defines compact point closures, and
`LocalParallelPaths` gives criteria for local homotopy of parallel paths.
`PartialLiftInvariance` shows that this path condition and partial lifts
pass both ways along the Kolmogorov quotient.
`CompactPointConsequences` applies compact point closures to closed
specialisations, covering properties and countable compactness.
`CountableClosedPointSeparation` separates a closed point of the
Kolmogorov quotient from a countable closed discrete set. It also passes
compact point closures both ways along the quotient.
`VanDouwenPointSeparation` obtains this condition on D-spaces by
lifting closed points to their unique representatives.
`SeparatedPointClosures` uses uniqueness of closed specialisations in
this quotient to obtain compact point closures in arbitrary dimension.
`CompactPointTests`, `ClosedPointSeparationConsequences` and
`ClosedPointSeparationRetraction` use this to control compact images,
connectedness and compact neighbourhoods.
`ClosedPointPathComponents` uses the absence of Cantor copies to give a
common specialisation in each path component. `FocalComponentCovers`
uses open components to obtain disjoint refinements and homotopy units.

`PartialLiftEuler` treats abelian fundamental groups with partial lifts.
`CompactPointSupports` supplies multiplicity-two covers of finite families
of simplices. `HSpaceOneDegree`, `HSpaceOneIntegral` and
`CompactPointHomology` use them to bound the homology of H-spaces, first
over fields and then over the integers. `HSpacePathRefinement`,
`CyclicCoverHomology` and `HSpaceAsphericalLifts` pass to a locally path
connected refinement and its universal cover to deduce asphericity.

`CurveCircleTransversal` finds two disjoint finite sets each meeting
every embedded circle. `CurveRankReduction` and `CurveRankConsequences`
transfer the resulting criteria for local homotopy of paths, finite
generation and partial lifts along a sequential equivalence followed by
a homotopy equivalence. `ClosedPointRank` constructs the comparison using
the graph of closed specialisation in the Kolmogorov quotient.

`Theorems/AlphaWeakClosure*` tests weak bases on the limits of a countable
set. It uses hereditary paracompactness, hereditary collectionwise normality,
and the codes of limits in completely normal spaces to recover α₁ or strict
Fréchet selection.

`Theorems/UnderSet*` adjoins one point below a prescribed subset.
`Theorems/AlphaUnderPsi*` and `Spaces/RootedPsi` represent all five local
α-properties by a separable compact coherent weakly first countable Fréchet
space with a focal point. The tree and the labelled family give the two lower
gaps in ZFC and the matrices give the upper gaps under CH.

The `Theorems/AlphaCondensation*` modules count compact sets using
weak bases and condensation points. They also show that scattered
symmetrizable spaces are σ-closed-discrete and give first countability
tests for weak bases in the presence of fan tightness or α₄.

The modules `Theorems/ClosedPointSequentialCore` and
`Theorems/ClosedPointFocalCovers` use the closed-point retraction.
Sequentiality can turn core compactness into compact neighbourhood
closures. Strong zero-dimensionality with open components gives
a disjoint refinement by the fibres.

In `Theorems/QuotientComponentTests`, thin fibres of the Kolmogorov
quotient allow the separation and open-component tests to apply beyond
the T₀ case.

The refinement in `Theorems/EscapeCover` and `Theorems/EscapeTorsion`
uses only countable compactness of singleton closures in a meta-Lindelöf
space. `Theorems/EscapePointCriteria` applies it with minimal
specialisations. `Theorems/QuotientSequentialTorsion` uses compact
Hausdorff tests on coherent R₀ spaces and unique limits in their
Kolmogorov quotients.

The `Theorems/AlphaSemi*` modules treat finite sets of limits of
symmetric balls, symmetrization of weak bases along closed discrete
layers, and the development and countability criteria these yield.
In particular, a symmetrizable space of pointwise countable type
with the $k_1$-Hausdorff property is semimetrizable.

`Theorems/AlphaSymmetricTest` gives a corresponding test on sober
symmetrizable Fréchet–Urysohn spaces with a countable network.
`Theorems/AlphaSymmetricOriginsTest` gives a coherent version for
premises other than α₁.₅. In the latter construction α₁.₅ is equivalent
to α₁ on the original convergent sets. `Spaces/AlphaSymmetricExample`
and `Spaces/AlphaSymmetricOriginsExample` realise α₄ without α₃ in
the two classes using a labelled maximal almost disjoint family.

`Theorems/PairAlphaCopies` proves that countably many indistinguishable
copies preserve α₂ and that α₁.₅ on the product gives α₁ on the original
space. Thus the two universal implications from α₂ to the two stronger
properties are equivalent.

`Spaces/OscillatingSupports` uses Moore's oscillations to obtain a
hereditarily Lindelöf zero-dimensional Hausdorff non-D-space.

`Spaces/PairProximalTree` builds a proximal space from branches of
height ω₁ and proves that it embeds in no topological W-group.

`Theorems/PairProximalShrinking` proves the shrinking property for every
proximal space. `OpenProblems/ProximalShrinking` compares the formulations
with and without separation. `OpenProblems/Resolved/ProximalShrinking`
applies the result to both of Nyikos's questions.

`Theorems/PairAlternativeAlpha` separates α₄ from α₃ given two
orthogonal families with finite traces. `Spaces/PairAlphaSlice` supplies
the families in ZFC using two labels of a maximal almost-disjoint family.

`Theorems/PairFanKannan` separates countability of the endomorphism
monoid from countable fan tightness. `Theorems/PairFanUltrafilter`
proves the failure of the Pytkeev and Reznichenko properties at
the point added by an ultrafilter.

`Theorems/PairAlphaGroupable` proves that every ω-cover of a Polish
space has a groupable ω-subcover by bounding successive hits on Baire
space.

`Theorems/PairPointed` places pointed contractions between hereditary
connectedness and local contractibility in the sense of LC. It also
proves a transfer theorem for local simple connectivity and gives a
counterexample using the open extension of the descending circles.

`Spaces/RigidBranchLine` gives a rigid locally 1-Euclidean space using
a branching multiplicity that records the history at each rational.

`Spaces/MadLimit` uses a maximal almost disjoint family to separate
the Pytkeev property and countable strong fan tightness from the
$k_1$ property on a countable space.

`Theorems/PairAlphaMiller` groups ω-covers of ω-Rothberger and
$k$-Rothberger spaces under reaping and grouping in the Miller model.

`Theorems/GapFilterCH` constructs a filter with arbitrarily late
prescribed gaps and a single selection property under CH.
`Theorems/GapFilterIntervals` and `Theorems/GapFilterMenger` give
finite selections when the bounding and dominating numbers agree.
`Theorems/GapFilterScale` treats strict inequality and deduces the
finite selection result in ZFC.
`Spaces/CompactSelectionExample` uses diamond to realise the filter
by labels on the countable ordinals. Converging ladders give compact
tests for openness. The space is compactly coherent and k-Rothberger
but has an ω-cover without a groupable subcover.

`Spaces/RigidSixPointOrder` computes the Euler characteristic of a
rigid six-point space by counting the vertices and edges of its
order complex.

`Spaces/PairAlphaGapFilter` puts the countable-deletion topology
on filter members. It gives an anticompact ω-Rothberger space
without groupable ω-subcovers under CH. `Spaces/PairAlphaGapExample`
gives an anticompact ω-Menger example in ZFC, and `Spaces/PairAlphaGapSeparation`
proves that it is T₁, uncountable, hyperconnected and nowhere locally compact.
`Spaces/GapFilterRetraction` shows that both examples admit a proper dense
retract and fail the Baire property.

## Spaces determined by one restrictive property

`Theorems/SmallSpaceSymmetry` treats homogeneity of spaces with at most three
points and pointed contractions of door spaces with a focal point.
`Theorems/OrdinalCovering` proves that an ordinal space that is not Lindelöf is
ω-bounded and has the homeomorphism fixed-point property.
`Theorems/OrdinalFirstCountable` identifies the first uncountable ordinal as the
only uncountable first countable ordinal space.
`Theorems/HemicompactOrder` proves that hemicompact GO-spaces are locally compact, and
`Theorems/OpenOrbitsOrder` that complete linear orders with open homeomorphism orbits are first
countable. `Spaces/SplitLexicographicContinuum` doubles the points of a connected ordered space to
separate density from weight at the continuum. `Spaces/AlternatingLineCompactCover` and
`Spaces/ReciprocalDeletionClopens` treat two subspaces of the real line.
`Theorems/OrdinalRank` shows that an ordinal space of finite Cantor–Bendixson rank
is countable with finitely many homeomorphism orbits.
`Theorems/OrdinalHomeomorphismGroup` proves that a noncompact ordinal space is
discrete if its homeomorphism group is topological in the compact-open topology.
`Theorems/OrdinalSums` gives sums and products of ordinal spaces, and
`Theorems/OrdinalProfiles` applies them to initial ordinals of many cardinalities.
`Theorems/CofiniteProfiles` decides the properties of cofinite spaces that depend on
cardinality, reduces the homotopical ones to the existence of a nonconstant path, and
relates that to partitions of the unit interval into `ℵ₁` closed sets and to Martin's axiom.
`Theorems/DeterminedClasses`, `Theorems/CountableRankOrbits` and `Theorems/CountableMetrizableActions` prove
the implications special to real intervals, one-point compactifications of discrete spaces, homogeneous
partition spaces and countable metrizable spaces. `Theorems/LocallyCountableMetricActions` extends the
last case to locally countable metrizable spaces. `Spaces/DeterminedClassWitnesses` has examples for them.
`Theorems/CompactOpenShifts` and `Theorems/CountableMetrizableOrbits` treat the orbits and the compact-open topology
for metrizable spaces that are countable or have a dense set of isolated points, with examples in
`Spaces/CountableMetrizableWitnesses`. `Theorems/DoorSymmetry` and `Spaces/DoorWitnesses` treat door spaces.
`Theorems/AlmostDiscreteStructure` relates local properties, cozero sets and the compact-open topology of an almost discrete
space to the neighbourhood filter of its nonisolated point, and `Spaces/SierpinskiLimits` has examples that are not `T₁`.
`Theorems/AlmostDiscreteBases` obtains countable local bases and π-bases at the nonisolated point.
`Spaces/MetricStar` and `Spaces/MetricStarCardinals` define metrizable almost discrete spaces of prescribed cardinality.
`Theorems/OneDimensionalManifolds` shows that a manifold of covering dimension at most one is discrete
or locally homeomorphic to the real line.

## Fixed points, category and compact sets

`Theorems/DisplacedSets` covers the points moved by a homeomorphism by three
translates of a set disjoint from its image. This gives fixed points in
hyperconnected irresolvable spaces and in nondiscrete door spaces.
`Theorems/MovingGenericPoints` finds four points in a space where a generic
point and a closed point both move. `Spaces/TwoDenseSingletons` attains the
bound and `TwoDenseSingletonsCardinals` computes its cardinal functions.

`Spaces/ForkedRealLine` contracts compact families in the branching line, and
all of the subspace with a single branching time.
`Spaces/CantorFanPoleCaps` and `CantorFanPolePaths` show that a suspended
Cantor cube is a union of two contractible open sets, yet has an uncountable
fundamental group when the cube has infinitely many factors.
`Spaces/DuplicateFigureEightPower` and `PseudocircleFiniteUpper` keep the
fundamental group of a retract in an almost P-space and in a locally finite
pseudonormal space. `Theorems/UltraconnectedHomotopy` contracts sphere maps
into ultraconnected spaces without injective convergent sequences.

`Spaces/WideCofiniteLevels` is a meagre Volterra space with a countable
π-base, and `Theorems/MeagreNodec` covers a meagre nodec space by countably
many closed discrete subspaces.
`Theorems/CompactSubspaceSelections` lifts Rothberger selections from compact
subspaces in a k-Rothberger space. `Theorems/CountableStrategicHemicompact`
obtains hemicompactness from a winning strategy on a countable space.
`Spaces/SplitBernsteinStack` is a scattered Lindelöf space whose square is
not Lindelöf. `Theorems/CountableCompactPaths` compares injective paths with
countable compact sets, and `Theorems/DiagonalCantorCopies` finds a Cantor set
in every uncountable compact space with a Gδ diagonal, without separation axioms.

## Compactness and selection games: modules

These modules support the study of selection games over T₀ spaces. Each module docstring describes its
construction or its results.

- `Operators/BernsteinExtension`: extensions by copies of a space with Bernstein exceptional sets.
- `Operators/BernsteinExtensionCompact`: compact sets in the Bernstein extension.
- `Operators/BernsteinExtensionKCovers`: Bernstein extensions without countable k-subcovers.
- `Operators/BernsteinExtensionLaws`: separation, category and selection principles for the Bernstein extension.
- `Operators/CocountableExtension`: extensions by uncountably many copies of a space.
- `Operators/CocountableExtensionGames`: cover games on extensions by uncountably many copies.
- `Operators/DuplicateSelections`: selection principles lift to the Alexandroff duplicate.
- `Operators/ExtensionGames`: selection games on extensions by isolated points.
- `Operators/PrivateCocountableExtension`: extensions by uncountably many private copies of a space.
- `Spaces/ArensFortTriangle`: the Arens–Fort triangle.
- `Spaces/BernsteinLadderTree`: the ladder tree with Bernstein exceptional sets.
- `Spaces/BernsteinLadderTreeCovers`: covers of compact sets in the ladder tree with Bernstein exceptional sets.
- `Spaces/BernsteinSequenceGames`: covers of compact sets in the Bernstein sequence space.
- `Spaces/CantorCubeFaceLimits`: the Cantor cube with limit points for faces.
- `Spaces/CantorCubeFaceSequences`: the Cantor cube with limits of sequences in faces.
- `Spaces/CellFan`: the cell fan.
- `Spaces/CellLadders`: ladders through cells.
- `Spaces/CondensedLuzin`: condensed Luzin sets.
- `Spaces/CondensedLuzinDeletion`: condensed Luzin sets with countable deletions.
- `Spaces/CountableBranchEscape` and `Spaces/CountableBranchFrechet` give
  convergent sequences witnessing closure in the countable branch space.
  `Theorems/InjectiveChoice` supplies their distinct representatives and
  also serves the height lines and the Novák suffix construction.
- `Spaces/CountableClosureGames`: games on the interval refined by deleting sets with countable closure.
- `Spaces/CountableLadderTree`: the ladder tree with countable exceptional sets.
- `Spaces/CountableLineFamily`: countable lines through every point.
- `Spaces/CubeFaceSpaces`: limit points for faces of the Cantor cube.
- `Spaces/DiamondFanProperties`: isolated points and limits in ladder fans.
- `Spaces/EscapingStripProfile`: separation, covering and category in the descending strip.
- `Spaces/FibredLimitCopies`: copies of a compact space with a fibre over each point of the interval.
- `Spaces/HeightLines` constructs the rational height lines in ZFC. The
  modules `Basic`, `Selections`, `Family` and `Supports` construct the
  family at each real cut. `Compact`, `Covers` and `Profile` give the
  countability theorem for compacta and the selection properties.
- `Spaces/SplitBranch`, `SplitBranchTopology`, `SplitBranchCore`,
  `SplitBranchCompact`, `SplitBranchSelection` and `SplitBranchProfile`
  give the theory of the split branch topology, including
  core compactness and a strategy for single choices from ordinary covers.
- `Spaces/SplitBranchStep`, `SplitBranchTransversal`, `SplitBranchCountable`
  and `SplitBranchGames` build a family under CH. `Spaces/SplitRationals`
  uses it to give a countable example failing compact generation and
  the k-Lindelöf property.
- `Spaces/ServingBranchCut`, `ServingBranchPairs` and `ServingBranchChoose`
  construct branches for another countable example under CH.
  `ServingBranchRequirements`, `ServingBranchControl` and
  `ServingBranchRecursion` preserve countable families of open sets.
  `ServingBranchTopology`, `ServingBranchGame` and `ServingRationals`
  characterise compact sets and establish the k-Rothberger property.
- `Spaces/IntervalLeaves`: an interval with uncountably many isolated points attached to each point.
- `Spaces/IntervalTree`: a tree of countable ordinals with limits of the immediate successors.
- `Spaces/IsolatedLimitCopies`: copies of a compact space with uncountably many isolated points.
- `Spaces/LadderFanSum`: sums with the ladder fan.
- `Spaces/LadderTree`: finite sequences of countable ordinals with a branch for each ladder.
- `Spaces/LadderTreeCopies`: copies of a compactified tree converging along the ladder tree.
- `Spaces/LineExtension`: the line extension of a countable T₁ space.
- `Spaces/LuzinLadderSpace`: a Luzin set refined by ladders.
- `Spaces/LuzinLadders`: ladders on a Luzin set.
- `Spaces/MadCofinite`: a maximal almost disjoint family with cofinite neighbourhoods.
- `Spaces/MengerFilterBernsteinExtensions`: Bernstein extensions of a Menger filter with isolated points.
- `Spaces/DoubledRationalDiagonal`: the line with doubled rationals has a Gδ diagonal and is k-Rothberger but not metacompact.
- `Spaces/LevelFan`: a fan over a space with designated columns, its Gδ diagonal and a lower bound for its weight.
- `Spaces/LevelFanSelection`: fans over ω-Rothberger spaces are ω-Rothberger, with an example of weight above the continuum under CH.
- `Spaces/MichaelLuzin`: ω-Rothberger subspaces of the Michael line from sequences that eventually lie in each residual set.
- `Spaces/MichaelTail`: under CH, an uncountable set of reals containing the rationals in which covers of the finite sets of rationals cover all finite sets off a countable set.
- `Spaces/OpcArensSpace`: one-point compactification of Arens space.
- `Spaces/OverlappingSequences`: overlapping convergent sequences.
- `Spaces/PairedMooreCategory`: convergence and category in the paired Moore space.
- `Spaces/PerfectSetLayers`: layers of points attached to disjoint perfect subsets of the Cantor space.
- `Spaces/PerfectSetSequences`: a new limit of sequences which meet all perfect sets.
- `Spaces/PrefixTree`: the compact space of finite and infinite binary words.
- `Spaces/PrefixTreeEnd`: a new limit of sequences in the space of binary words.
- `Spaces/RigidLineRows`: two isolated sequences at every point of a Noetherian space.
- `Spaces/RigidLineSpace`: a Noetherian T₁ space whose nonconstant retractions are the identity.
- `Spaces/SequenceFreeResolution`: replacing the points of a first-countable compact space by copies of a compact space without convergent sequences.
- `Spaces/SharedRay`: two arcs sharing a ray.
- `Spaces/SpikedHurewiczSet`: Menger sets with countably many points added off a line.
- `Spaces/SumLuzin`: a Luzin set with prescribed sums.
- `Spaces/UltrafilterCollapse`: two sequences with an ultrafilter point.
- `Spaces/UltrafilterLevelsAnalytic`: the tower of free ultrafilters is not K-analytic.
- `Spaces/WideSetLayers`: layers of points attached to wide subsets of a Cantor cube.
- `Spaces/AllUltrafiltersWithOpenPoint`: all free ultrafilters on ℕ with a shared isolated point.
- `Spaces/CantorPairsCategory`: the space of two-point subsets of the Cantor set is meagre.
- `Spaces/DoubledFortissimo`: a Fortissimo space with two limit points.
- `Spaces/DoubledSigmaCorner`: a countable-support cube with its opposite corner doubled.
- `Spaces/LiphamConeSquare`: the cone blow-up over the Sorgenfrey line has a non-Lindelöf square.
- `Spaces/RealDirectSumProfile`: the vector topology of the countable direct sum of real lines.
- `Spaces/SphereNecklace`: a CW-complex with a two-sphere at each point of a circle.
- `Theorems/BaireChoquetProduct`: the product of a Baire space and a strongly Choquet space.
- `Theorems/CoreCompactStrongFan`: countably tight spaces that are core-compact, or regular and
  countably compact, have countable strong fan tightness.
- `Theorems/DispersionHyperconnected`: countable open sets in hyperconnected spaces with a countable
  dispersion set.
- `Theorems/HyperconnectedBaire`: arbitrary products of hyperconnected Baire spaces are Baire.
- `Theorems/GenericPiBase` finds a generic point in a hyperconnected space of second
  category with countable π-weight, and a countable π-base in a separable hereditarily
  connected space without a generic point.
- `Theorems/CompactAlpha`: the first α-property from bijections continuous on compact sets.
- `Theorems/NodecOrbitNetwork` and `NodecOrbitDegree`: with a σ-locally finite network the Lindelöf
  degree bounds the number of points that are not limits of injective sequences.
- `Spaces/ClosedDouble`: two copies of a space identified off a closed set.
- `Spaces/MooreSheets`: a Rothberger space with Gδ points that is not subparacompact.
- `Spaces/ThreeSheets`: two outer sheets and a middle sheet over a Lindelöf space.
- `Theorems/HereditaryLayers`: hereditarily paracompact spaces with Gδ points are subparacompact.
- `Theorems/BoundedCoversProduct`: groupable ω-subcovers in products with Lindelöf P-spaces.
- `Theorems/CapturingSums`: sums with a space whose compact sets are captured.
- `Theorems/CompactProductGames`: compact cover games on products with a compact factor.
- `Theorems/CompactSemiregularRothberger`: compact semiregular Rothberger spaces.
- `Theorems/CompactlyAnalyticCountable`: k-analytic spaces in which countable sets are closed.
- `Theorems/CompactlyAnalyticGroupable`: grouping ω-covers of compact-valued images of Baire space.
- `Theorems/CompactlyAnalyticMeasure`: compact subsets of K-analytic spaces with large images.
- `Theorems/AnalyticQuotient`: K-analyticity along inducing surjections and Kolmogorov quotients.
- `Theorems/KAnalyticBounding` and `Spaces/ScaleWithEscapePoint`: an uncountable K-analytic space with
  only countable compact subsets exists if and only if 𝔟 = ℵ₁.
  `Axioms/Independence/ScaleEscapeCertificate` gives the independence certificate.
- `Theorems/DiagonalTargets`: Markov Rothberger spaces with a small diagonal are countable.
- `Theorems/JonesGraphOrders`: compact subsets of Jones graphs are countable, and Jones graphs are not
  locally orderable.
- `Theorems/CompactlyGeneratedLocallyCompactProduct`: products of locally compact and compactly generated spaces.
- `Theorems/CopiesWithLimit`: copies of a compact space with a limit point.
- `Theorems/CountableDeletionGames`: selection principles and countable deletions.
- `Theorems/DeletionSelection` and `Theorems/DeletionDimension`: Rothberger selections
  and countability of regular subspaces after countable deletions.
- `Spaces/MooreRothberger`: the Rothberger property of Moore's L-space.
- `Theorems/CountableErrors`: games on spaces determined by a compact space up to countable sets.
- `Theorems/FilterExtension`: extending a discrete space by points with prescribed filters.
- `Theorems/FilterSubspaces`: Menger filters as subspaces of Cantor space.
- `Theorems/FinerHausdorffTopology`: topologies with the same compact sets as a finer Hausdorff topology.
- `Theorems/GroupableClosedSubspaces`: groupable ω-subcovers in closed subspaces.
- `Theorems/GroupableHurewicz`: bounded covers from groupable ω-subcovers.
- `Theorems/GroupableSums`: groupable ω-subcovers of disjoint sums.
- `Theorems/HurewiczGroupable`: groupable ω-subcovers from Hurewicz finite powers.
- `Theorems/IsolatedLayers`: compact sets in spaces with a dense layer of isolated points.
- `Theorems/AnalyticRealImages`: real images of scattered and σ-discrete K-analytic spaces.
- `Theorems/CWAlphaFour`: the α₄ property and weak first countability in CW-complexes.
- `Theorems/ClopensAndComponents`: clopen and regular open sets, and isolated points in open components.
- `Theorems/CompactTestsWithOrigins`: compact subspaces and countable sets after splitting a point.
- `Theorems/CountableDeletionColours`: disjoint dense sets surviving countable deletions.
- `Theorems/FiniteDimensionalTopCells`: top cells of finite-dimensional CW-complexes.
- `Theorems/PreregularCompactPieces`: compact sets in spaces whose points have preregular neighbourhoods.
- `Theorems/RealVectorTopologies`: pseudocompact real topological vector spaces are indiscrete.
- `Theorems/SemiHausdorffSelections`: regular open sets and Rothberger selections in semi-Hausdorff spaces.
- `Theorems/WedgeClosedRetracts`: closed retracts of a closed-point wedge and its summands.
- `Theorems/PSpaceGroupable`: γ-subcovers in Lindelöf P-spaces.
- `Theorems/PSpaceProductGames`: cover selection in products with a Lindelöf P-space.
- `Theorems/ScatteredClosedRetracts`: closed retracts in scattered locally compact spaces.
- `Theorems/SectionCompactTests`: compact generation and extensions by isolated points.
- `Theorems/SectionGames`: selection games and extensions by isolated points.

General results extracted from solutions of open problems:

- `Theorems/BoundedFunctionRFactorizable`: groups of bounded functions with the pointwise topology are ℝ-factorizable.
- `Theorems/CdhMetrizable`: second countable, countable dense homogeneous spaces are metrizable.
- `Theorems/FixedPointProducts`: the fixed point property and homogeneity of products.
- `Theorems/FreeGroupCountableCompactness`: countable compactness is determined by the free topological group.
- `Theorems/LineCircleSubgroups`: a Hausdorff group containing the line and the circle contains a closed square.
- `Theorems/RaikovCompleteAbelian`: complete abelian topological groups are closed in every Hausdorff group.
- `Theorems/StoneCechDimension`: the Stone–Čech compactification of a normal space keeps the covering dimension bound.
- `Theorems/CountablyTightSquare`: the square of an infinite countably tight compactum without convergent sequences is not completely normal.
- `Spaces/SmallEfimovDuplicate`: Alexandroff duplicates of small compacta without convergent sequences.
- `Spaces/SmallSeparablePullback`: small separable compacta of uncountable spread without convergent sequences.

### Local homotopy and paths

- `Theorems/LocalHomotopySum` gives the disjoint sum laws for the two open basis
  conditions, $LC$ and $LC^1$.
- `Theorems/LocalHomotopyExtension` shows that a contractible open basis passes
  in both directions across an open extension.
- `Theorems/LocalHomotopyProduct` proves the product laws for the two bases and $LC$,
  including preservation of $LC$ by retracts.
- `Theorems/LocalProductPaths` obtains injective paths locally in a product from
  one factor without isolated points.
- `Theorems/NeighbourhoodRetracts` lifts a retract to a product by choosing
  a common second coordinate for the whole section.
- `Spaces/DescendingSpheres` describes the specialisation order and the
  countable compact open basis of the descending two-spheres.
- `Spaces/DescendingSpheresLC` contracts the next basic neighbourhood
  inside the current one.
- `Spaces/DescendingSpheresModel` gives the basic tails the homotopy type of
  McCord's six-point two-sphere and exhibits a retract in every neighbourhood.
- `Spaces/DescendingSpheresProperties` proves local simple connectedness and the
  obstruction to weak local contractibility, also in the product with the right order interval.
- `Spaces/DescendingCirclesProduct` gives a countable compact open basis and paths
  in the descending circles and lifts the four-point retract to the product.

### Homology and networks

- `Spaces/CircleTowerTD` exhibits each point of the two-sided tower of
  circles as the difference of two open sets.
- `Spaces/BooleanCharacterGroup` constructs the countable group of finite sums
  of coordinate projections and proves sequential discreteness for pointwise
  convergence of continuous additive maps from a compact group to a discrete group.
- `Spaces/BooleanCharacterFan` distinguishes the two countable fan tightness
  properties on this group by using disjoint infinite blocks of coordinates.
- `Theorems/OpenExtensionFan` transports both fan tightness conditions across
  an open extension.
- `Theorems/SumPiWeight` characterizes countable π-weight of a topological sum.

### Covers and domains

- `Theorems/WellFilteredScott` proves that a well-filtered C-space has
  the Scott topology, without a separation hypothesis.
- `Theorems/GenericComponentBaire` and `Theorems/BaireComponents` use
  open connected components in extremally disconnected spaces to obtain
  the Baire property and to strengthen covering properties.
- `Theorems/CSpaceRefinements` studies metacompactness in C-spaces.
  `Theorems/ScottRefinements` uses the closed points of the Kolmogorov
  quotient to obtain star-finite refinements in locally relatively compact Scott spaces.
- `Spaces/CrossedColumns` gives a coherent well-filtered Scott space
  which is hyperconnected and fails the Baire property.
- `Spaces/StoneCechPairs` puts a new point below each principal
  ultrafilter to separate metacompactness from countable paracompactness.
- `Spaces/ScottIncidenceBasic`, `ScottIncidenceOrder` and
  `ScottIncidenceCovers` build Scott spaces from chains and a family
  of open sets in a space of tests. `ScottIncidence` uses finite binary
  words to separate submetacompactness from the meta-Lindelöf property.
- `Spaces/ScottCliqueOrder`, `ScottCliqueTests` and `ScottCliqueIncidence`
  refine the word tests by countable cliques to separate the meta-Lindelöf
  property from metacompactness.
- `Spaces/CrossedColumnsTrace` controls compact intersections away from
  distinguished roots. `CrossedExtension` and `CrossedExtensionOrder`
  attach these columns to a closed subspace and prove that the construction
  preserves well-filteredness and the Scott topology for well-filtered Scott spaces.
- `Spaces/RowIncidenceBasic`, `RowIncidenceOrder`, `RowIncidenceCovers`
  and `RowIncidenceBounded` give row versions of the incidence construction.
  `RowIncidenceColours` and `RowIncidenceFinite` analyse their covering
  properties using the families in `RowColourSequences`, `RowColourFamilies`
  and `RowColourSpaces`.
- `Spaces/UltrafilterColumns`, `TestLayerColumnsBasic` and `TestLayerColumns`
  construct examples with a compact open basis from rows, columns
  and layers of ultrafilters.
- `Theorems/ScottParacompact` and `ScottCountable` obtain compact
  neighbourhoods in Scott spaces from covering hypotheses. The second
  argument uses countable sets of closed points in the Kolmogorov quotient.
- [`Theorems/ScottGames/`](../notes/non-hausdorff-domain-study/scott-games/README.md)
  studies weakening first countability in the Scott sobriety theorem.
  `PacketScott` and `SeqPacket` construct a bisequential locally compact
  nonsober Scott dcpo in ZFC. `SequentialScott` and `ScottGame` treat the
  W game under CH, a Luzin set and Martin's axiom. `WAnchors` tracks the
  refinement trees and `Expanded` relates universal sobriety to convergent
  strong Choquet play. `Convergence` treats countable tightness, Fréchet
  selection, coherent local compactness and the Smyth powerdomain.
- `Spaces/UltrafilterFenceFan` separates paracompactness from strong
  paracompactness in a countable scattered space with closed compact sets.
- `Theorems/FenceArms/` joins any number of alternating fences at one point
  whose neighbourhoods are governed by a free ultrafilter. `Ideal` and `Space`
  give the topology, `Thin` and `Fixed` prove that compact sets are finite and
  that the fixed-point property holds, and `Covers` proves strong
  paracompactness. `Features` and `Spectrum` give connected examples of every
  infinite cardinality, and `Fortissimo` finds a closed Fortissimo subspace.
  `Rows` fixes the ultrafilter for the catalogue examples, computes their
  cardinalities and treats dense isolated points and submaximality.
- `Theorems/FortissimoFence/` joins fences with endpoints so that the endpoints
  form a closed Fortissimo subspace. `Cuts` and `Contraction` contract the space by
  truncating its arms, `Paracompact` refines covers and `Selection` treats the
  Rothberger game and K-analyticity. `Spaces/FortissimoFence/Endpoints` treats the
  fan with real labels and its Kolmogorov quotient.
- `Spaces/CrossedExtensionCoherent` uses compact open neighbourhoods
  to control common roots. `CrossedExtensionCovers` lifts refinements
  using finitely many ancestors. `Operators/CrossedExtension` applies
  the closed-heredity results of `Theorems/ClosedRefinements`.
- `Spaces/CrossedIncidences` shows that crossed extensions of the
  incidence spaces remain submetacompact.

### Trees of words ordered by a filter

The modules of `Theorems/FilterWords/` study the trees of `Spaces/FilterTree`
for filters on arbitrary alphabets.

- `Stars` proves that stars are clopen and that the trees are monotonically
  normal. `Swap` and `Homogeneous` interchange points inside open sets and
  extend finite matchings, and `Involution` gives a homeomorphism without
  fixed points.
- `Character`, `Compact` and `FiniteChoices` characterise countable
  π-character, anticompactness and countable fan tightness by the filter.
- `Layers` and `Intersections` characterise σ-closed-discrete trees, Gδ spaces
  and almost P-spaces by countable intersections of filter members.
- `Predecessors` and `Refinements` use the finiteness of the set of prefixes
  for the Δ-space property and for disjoint refinements in subspaces.
- `Walk` and `Games` characterise Lindelöf trees and give Rothberger strategies
  on their finite powers. `GridWords` obstructs 2-Markov Menger strategies, and
  `Size` treats the weight and small diagonals.
- `FirstLevel` treats nodec and extremally disconnected trees, and
  `CountableValues` collects values of the summable, product and almost
  disjoint trees. `Spaces/SummableArrow` shows that compact subsets of the
  product of the summable tree and the double arrow space lie over finitely
  many words.
- `ClosureFilter` defines the filter of sets whose complements have countable
  closure, and `ClosureSelections` proves that its tree is a Pytkeev space
  without countable fan tightness. `Spaces/FilterWords/ClosureValues` collects
  the values of the tree over the unit interval.
- `ThinTraces` bounds families with locally finite thinnings in Lindelöf
  Σ-spaces and derives an obstruction for the trees.
- `Prefixes` treats prefixes of compact sets and countability of compact sets.
  `PatternClosure` closes countable alphabets under countable sets assigned to
  finite patterns, and `CompactSubcover` uses this to prove that certain trees
  are k-Lindelöf. `CompactTargets` characterises the k-Menger trees.
- `TwoTails` orders words over two linearly ordered alphabets, and
  `OrderTopology` identifies the order topology with the topology of a tree.
  `Spaces/FilterWords/Asymmetric` and `AsymmetricValues` treat the example with
  alphabets of types ω₁ and ω.

### Large products and ordered pairs of points

The modules of `Theorems/OrderedCantorPairs/` treat subspaces of large
products and an extension by ordered pairs.

- `DenseGame` passes winning strategies in the strong Choquet game to
  Gδ-dense subspaces, and `Projections` applies this to subspaces of products
  that match every point on countable sets of coordinates. `W` treats
  subspaces whose points differ in countably many coordinates, in all universes.
- `Changes` proves that subspaces closed under finite changes inherit
  constancy of continuous maps to T₁ spaces.
- `Layer` defines the countably supported tuples with infinitely many marked
  entries. `Homogeneous` proves homogeneity from two transitive parts of the
  factor, and `LargeOpen` finds a retract homeomorphic to the factor in every
  neighbourhood.
- `Basic` adds a point for each ordered pair of distinct points. `Cuts` and
  `Connected` treat Hausdorff images and compact connected subsets,
  `Incidence` recovers the old points from the separation relation and
  `Automorphisms` characterises the homeomorphisms. `Network` transfers
  σ-locally finite networks between a space and its extension.
- `Spaces/OrderedCantorPairs/` applies this to Cantor space. `Patch` and
  `Model` give an open Cantor neighbourhood of every point, `Lifts` and
  `Orbits` determine the two homeomorphism orbits, and `Motion` gives
  homeomorphisms without fixed points. `Density` and `Blocks` treat countable
  subsets, the countable chain condition and closed discrete subsets of marked
  layers. `CompactBase` gives compact open bases for extensions of compact
  zero-dimensional Hausdorff spaces, and `KNetwork` shows that such an extension
  has a σ-locally finite k-network only over a countable space. `Profile`
  collects networks, cardinality and dimension for the extension of Cantor
  space. `Spaces/OrderedCantorPairs` defines the homogeneous layer and collects
  the properties of both spaces.
- `Spaces/LargePairExtension` treats the extension of the Cantor cube of weight
  continuum, which is separable but has no σ-locally finite network.

### Refinements by external sequences

The modules of `Theorems/SequenceApex/` refine the topology of a subspace by
sequences in its complement and study self-maps of connected spaces.

- `Basic` defines the refinement, in which a neighbourhood of a point contains
  the trace of an open set around tails of the sequences assigned to it, and
  describes closures.
- `Bases` and `Category` treat countable π-weight and the Baire property of
  refined dense subspaces, and `Closure` treats countable tightness and the
  Pytkeev property.
- `Separation` proves that refinements in Hausdorff spaces are sequentially
  discrete and gives a condition for complete regularity. `Fan` proves that
  countable fan tightness makes the refinement discrete if the ambient space
  is also first countable.
- `Small` treats continuous self-maps that move points to fewer than continuum
  many values, and `Collapse` classifies them on connected spaces with a
  totally separated puncture.
- `Choice` chooses distinct labels by recursion of length at most the
  continuum, reserving a second label at each stage. `Projection` shows that
  dense Gδ sets in certain products have large projections from every nonempty
  open set.
- `Spaces/SequenceApex/` applies this to a rigid graph in a compactified strip
  over Cantor space. `Ambient`, `Coding` and `Requests` give the strip, the
  codes for continuous maps and the choice of the graph, and `Model` defines
  the space. `Meet`, `Image` and `Patches` treat large Gδ sets, the Baire
  property and closed discrete sets, and `Boundary` and `Connected` prove that
  the apex is a dispersion point. `Diagonal` and `LocalMaps` bound the images of
  moved points, `LocalRigidity` deduces that continuous injections of open
  subspaces are inclusions, and `Wings` and `Monoid` count the self-maps.
  `Properties` and `Spaces/SequenceApex` collect the properties of the space
  and classify its continuous self-maps.

### Sequences and compact covers

- `Operators/OpenExtensionAlpha` and `ClosedExtensionAlpha` compare
  the five sequence amalgamation properties across one-point extensions.
- `Theorems/EventualFiniteCovers` describes strategies catching any
  fixed finite set at all sufficiently late rounds. `Spaces/IntegerLevelInterval`
  constructs a space with discrete levels mapping onto the interval.
  `Spaces/EventualCoverExamples` gives strategies on this space and
  on Fortissimo spaces.
- `Spaces/ShortWords` and `ShortWordCompact` give the topology,
  compact sets and discrete pieces of spaces of words.
  `ShortWordBoxes` thickens a finite alphabet inside a prescribed
  neighbourhood. `ShortWordGames` uses this to transfer eventual
  strategies, with applications in `ShortWordExamples`.
- `Theorems/FSpaceRealBounds`, `FSpaceRealStrategy` and `FSpaceReal` bound the real images of
  small F-spaces with winning covering strategies, via finite images on compact sets.
- `Spaces/IntervalTracks`, `IntervalTrackFunctions`, `IntervalTrackSeparation`,
  `IntervalTrackDimension` and `IntervalTrackSequences` give a connected F-space
  with the real functions of the interval and no separation by zero sets.
- `Theorems/AlephOneCozero` separates cozero sets by clopen sets below the
  power of the first uncountable cardinal in a zero-set F-space.
- `Theorems/StoneCechCountableDimension` covers compactifications of Euclidean
  subspaces by zero-dimensional sets. The `Spaces/HalfCylinder` modules give the exact
  dimensions of remainders over cubes, including a sum of unbounded dimension.
  `Spaces/BetaHalfLineDimension` and `BetaHalfLineCountableDimension` specialise to the half-line.
- `Spaces/MarkedAttachment`, `MarkedDimension` and `MarkedCozero` study an open point
  attached along a marked subset. `MarkedUltrafilter`, `MarkedUltrafilterValues` and
  `TwoHalfLineRemainders` distinguish the two F-space conditions and cozero complementation.
- `Spaces/RealTracksBasic` and `RealTracks` realise the continuous real functions
  of the line on a locally countable, sigma-connected F-space.
- `Theorems/SignLimits` constructs an ultrafilter limit operation that preserves
  connectedness and supplies continuous sign separators. The `Spaces/LinkedTracks`
  modules realise prescribed limits topologically. `Spaces/SignLimitTracks`
  attains the sharp bound of two to the first uncountable power for a connected
  zero-set F-space admitting a nonconstant real function.
- `Spaces/MadLimitAlmostDiscrete` identifies the unique nonisolated point of
  the space of a maximal almost disjoint family. `Spaces/RationalKTopologyGames`
  proves the rational K-topology connected, punctiform and strongly Choquet,
  with a countable cover by relatively compact sets.
- `Spaces/UltrafilterSelection` uses the tower number to obtain a free ultrafilter
  with singleton selections. Its one-point extension of the integers has countable
  strong fan tightness and fails the Reznichenko property.
  `Theorems/UltrafilterFan` characterises fan tightness of these extensions, by
  P-points for finite selections (`Finite`) and by rapid P-points for singleton
  selections (`Rapid`). `Local` and `Classification` show that these extensions
  are the neighbourhoods of nonisolated points in extremally disconnected
  Hausdorff spaces satisfying the same selection rules.
- `Theorems/TipExtension` adjoins a family of ultrafilter limits to the integers
  (`Basic`). `Compact`, `Normal` and `Covers` treat countably compact sets,
  normality and para-Lindelöfness. `Obstruction` obtains a rapid P-point from
  a nondiscrete F-space of countable strong fan tightness. `Selection` proves
  extremal disconnectedness and characterises both fan selection rules by the
  P-point and rapid P-point conditions at each tip. `Prefixes` copies one
  ultrafilter along the branches of a normal Cantor tree, and
  `Spaces/TipExtension/Example` does this on a Q-set of size ℵ₁, assuming
  Martin's axiom for σ-centred posets and the failure of CH.
- `Theorems/FiniteRows` studies the topology whose proper closed sets meet
  finitely many rows of a partition. `Obstruction` bounds the number of escaping
  sequences in a k-Lindelöf space, using the pairs in `Pairing`. `Compact`,
  `Negative`, `Positive` and `Network` describe the compact sets and decide
  k-Lindelöfness, hemicompactness under k-Menger and countable networks.
  `Extension`, `Homotopy`, `Retract` and `Symmetry` treat maps, relative
  homotopies, retracts and compactly supported permutations.
  `Fibres`, `Weak` and `Symmetrizable` lift weak bases and symmetric balls from
  a base and its fibres. `Outer`, `Dispersion` and `Development` characterise
  countable type, countable dispersion sets and developability by the rows.
- `Spaces/FiniteRows` applies this to countable rows indexed by the reals, a
  strongly Choquet W-space with a countable network which is not k-Lindelöf.
  Its supporting modules `Countability`, `Games`, `Limits`, `Local` and `Paths`
  prove the criteria for arbitrary partitions. `Completion` adds symmetrizability
  and the failure of countable type and countable dispersion.
- `Theorems/HittingFilter` constructs a filter under CH preserving finite blocks
  of selectors. `Spaces/HittingFilterSpace` realises countable strong fan tightness
  and the Reznichenko property without the Pytkeev property.
- `Theorems/HalfLineBridges` surrounds a scattered space by two open circles.
  `Roots`, `Peel`, `Rows`, `DisjointBasis`, `Rank` and `Basis` build compact open
  bases from disjoint tails in locally countable locally compact Hausdorff spaces.
  `Segments`, `Concatenate`, `Series` and `Limits` join injective routes, and `Ports`,
  `Steps`, `Arms`, `Merge`, `Layout`, `Recursion` and `Centres` choose a route through
  every basic set by well-founded recursion. `Atlas`, `Circles`, `Cuts`,
  `Identification`, `Carrier`, `Cells`, `Stubs`, `Leaves`, `Junctions`, `Connectors`
  and `Space` glue the circles and give the real charts. `Density`, `NoCuts`, `Cover`
  and `Envelope` treat density, cut points and covering properties, and
  `Characterisation` identifies the locally countable Hausdorff closed subspaces of
  countably compact hereditarily separable spaces with real charts.
  `Trace` and `CoverProfile` treat closures of neighbourhoods of the centres,
  quasi-H-closedness and countable dimension. `Poles`, `Collapse`, `Contact`
  and `High` study neighbourhoods of the omitted points and bound the covering
  dimension below by two, and `OrderedArcs` shows that arc connected locally
  orderable spaces are semi-Hausdorff. `Growth`, `Windows`, `Wrap`,
  `FirstCircle`, `Shared`, `WindowsOrder`, `Between`, `Sweep`, `LastCircle`,
  `CentreWindows`, `CentreOrder`, `Ordered` and `OrderedCover` build a well-ordered
  cover by real charts, and `Calculation` computes the fundamental group and
  homology. `LeafTrace`, `RegularPoints`, `Gaps`, `Passages`, `OpenGaps`,
  `Exceptions` and `Outside` show that all but countably many points of the
  circles have closed neighbourhood bases. `RegularDense`, `Perfect`, `Ends` and
  `Dispersion` deduce quasi-regularity, the transfer of the closed Gδ property
  and a countable dispersion set. `Layers`, `Filling` and `Upper` bound the
  covering dimension by two when the centres have covering dimension zero.
  `Tent` and `Retract` retract the space onto a nonclosed interval. `Interval`
  pastes maps along a closed interval inside an open line, and `Pinch` gives a
  fixed-point-free map on any quasi-regular space with an open circle.
  `Interior` finds an open line, and hence a Cantor set, in any nonempty space with
  half-line charts. `Bend`, `Motion`, `Action` and `MotionsLaw` extend changes of
  coordinates on a closed interval by the identity, giving homeomorphism groups of
  quasi-regular spaces with half-line charts that are uncountable, nonabelian and
  not torsion.
  `Kernel`, `Kernels` and `Fixed` show that every homeomorphism fixes the omitted
  point of the first circle, and `Orbit` and `Isolated` deduce uncountably many
  homeomorphism orbits under countable spread. `Rational` turns a basis of
  integral homology in a positive degree into a rational basis.
  `Passage` joins injective paths with prescribed supports. `Angles`, `View`,
  `Spin`, `PathCore`, `Rising`, `Terminal` and `TilePaths` follow the circles and
  the curves at the centres, `Depart`, `JunctionPaths`, `Far`, `LeafTurns`,
  `GapPaths` and `CirclePaths` treat the pairs of points case by case, and
  `Alternate` supplies paths with changed limits at their ends. `InjectivePaths`
  concludes that infinitely many Hausdorff centres give an injectively path
  connected space.
  `Partition` and `OpenFamily` test small diagonals on countable Fσ partitions
  and open Fσ families, and `Diagonal` reduces the small diagonal of the space
  to that of the centres.
  `Spaces/OstaszewskiBridges` applies this to Ostaszewski’s space under diamond (`Example`, `ExampleCover`, `ExampleGroups`,
  `ExampleHigh`, `ExampleRegular`, `ExampleDimension`,
  `ExampleMaps`, `ExampleOrbits`, `ExampleEuler`,
  `ExamplePaths`, `ExampleDiagonal`).
- `Theorems/NodecExtent` shows that meagre subsets of nodec spaces of countable
  extent are countable, and that such spaces are Baire when countable sets are
  closed. `Theorems/CountableClopenCoordinates` maps a totally separated space with
  countably many clopen sets injectively into a countable binary cube.
- `Theorems/LocalAttachment` attaches a space along a map so that each new point lies in
  the closure of its site. `Theorems/CoreBase` and `Theorems/CoreCube` study such
  attachments to a grid with a real time coordinate and to the labelled rows over it.
  In `CoreBase`, `LocalCells`, `LocalContractibility` and the `Grid*` modules treat the
  original grid, and the `Time*` modules enlarge its time coordinate, for instance by a
  comb at a single time (`TimeComb`). In `CoreCube`, `SiteExtension` and
  `SiteConstruction` allow arbitrary spaces at arbitrary sites, and the other `Site*`
  modules treat homotopy type, category, cuts, injective paths and fixed leaves.
  `Restrictions`, `GridRestrictions` and `TimeRestrictions` collect the resulting
  restrictions. `Convergence`, `Pointwise` and `PiWeight` compare the cutoff rules. For
  two attachments, `RowCriterion` tells when their homeomorphism groups account for all
  homeomorphisms, with consequences in `RowAlgebra` and `RowTopology`. `RowGrid` and
  `RowDense` give markings for which the base is fixed pointwise. `RowDirected`,
  `RowLimits` and `GridDispersion` characterise d-spaces, limit point compactness and
  countable dispersion, and `GridGeneric` gives a counterexample to the plain
  conjunction for dispersion.
- `Theorems/TaggedLayer` (`Basic`, `Arcs`, `Paths`) adds an open copy of a subspace whose
  points specialise to the originals and finds injective paths across it.
  `Theorems/ProductPathSections` lifts injective paths from a product along a section.
- `Theorems/UnionProfileBound` bounds the number of unions of partial profiles which
  known signs can distinguish.
- `Theorems/LocalCozero` treats quasi-regular spaces whose points have completely
  regular neighbourhoods. `Support` finds a nonempty cozero set inside every nonempty
  open set, so strongly connected spaces of this kind are indiscrete. `Cozero` finds
  dense cozero subsets of open sets under the countable chain condition and deduces
  that the space is cozero complemented. Both apply to locally pseudometrizable
  spaces and to locally compact locally Hausdorff spaces.
- `Theorems/PrefixLayers` puts a copy of a space on each finite binary word and adds
  a tip for each of a family of branches. `Space`, `Tails` and `Clopen` give the
  topology, the basic neighbourhoods and a clopen base. `Complete` gives compact
  neighbourhoods, `Perfect` treats closed sets as countable intersections of open
  sets, and `Covers` passes on the countable chain condition and defeats strong
  star-Lindelöfness. `Exhaust`, `Envelope` and `Separate` prove ultranormality from
  eventual bounds and codes for sets of tips. `Codes` reads codes off a normal
  Cantor-tree space and bounds off the bounding number. `Rays` and `Regions` find
  point-countable clopen families in nonseparable hereditarily Lindelöf lines.
  `Line` and `Criterion` combine them into a perfectly normal ccc space that is not
  strongly star-Lindelöf. `Spaces/PrefixLayers` applies this to the Suslin double
  arrow. `Example` has the properties needing only a binary Souslin tree. `Normal`
  proves perfect normality under MA(σ-centred) and ¬CH, and the failure of normality
  and countable paracompactness under CH.
- `Theorems/CantorUltrafilter` studies the extension of a space by an open copy of ℕ
  whose nonempty open sets have trace in an ultrafilter. `Compact` and `Networks`
  describe compact sets and transfer hemicompactness, KC squares and countable
  k-networks. `Dense`, `Permute`, `Motions`, `Orbits` and `Cdh` decide homogeneity and
  countable dense homogeneity. `Fixed` finds common fixed points of finite families of
  maps, and `Involutions` builds commuting involutions without one. `Biconnected`
  treats hyperconnected biconnected spaces in general, and `Diagonal` and `Partition`
  test Gδ sets and diagonals on countable closed covers. `Spaces/CantorUltrafilter`
  applies these to the Cantor set.
- `Theorems/Independence` prepares subspaces of countably tight compacta. `Hull`
  enlarges a set of size at most the continuum to a countably compact subspace that
  meets intersections of closures, `Compactification` identifies the Stone–Čech
  compactification of such a subspace, and `DiscreteTrace` makes its isolated points
  dense. `PointBases` finds Gδ points from a small diagonal and local bases of size at
  most ℵ₁, and `PointFamilies` gives the Pytkeev property in every subspace.
  `Spaces/Independence` applies these to Fedorchuk's compactum under diamond.
  `RegularRows` and `FreeSets` extend the arguments in `Hajnal` to Hajnal's free set
  theorem for every infinite bound, and `LocalSize` deduces cardinality bounds for
  locally countable spaces. `NetworkCuts` gives local countability from countable
  networks on neighbourhoods when no injective sequence converges. `MengerCuts` finds
  clopen neighbourhoods of Menger zero sets in zero-dimensional spaces and deduces
  strong zero-dimensionality from Menger fibres.
  `Captures` describes a decreasing ω₁-sequence of closed sets that controls closures
  at a point, and `ThinTrace` selects from it a scattered subspace whose closed sets are
  countable or cocountable. `TwoSizes` and `Cocountable` deduce perfect normality and
  functional countability from this dichotomy, and the failure of Dieudonné
  completeness and of the Δ-space property. `Spaces/Independence/FedorchukFibres` finds
  such sequences at every point of Fedorchuk's compactum, and `ThinFedorchuk` studies
  the resulting perfectly normal scattered subspace.
  Under Martin's axiom at ℵ₁, `CechMartin` proves that Čech-complete ccc spaces of
  countable tightness are separable, and `RadialMartin` replaces countable tightness by
  radiality. Both use the versions with neighbourhood covers in
  `CompactHausdorffBatch7LitTheorems` and `CompactRadialMA`.
  `InseparableSequence` shows that a discrete sequence of sets whose open expansions
  always have a common point rules out countable metacompactness and finite covering
  dimension.
- `Theorems/NodecMartin/Concentration` and `Modification` pass from open sets to
  unions of Gδ sets for spaces concentrated on a countable set, and deduce bounds for
  the Lindelöf degree of the Gδ modification from the bounding number.
- `Theorems/Independence/Punctured` deletes the origin from the Corson compactum of a
  ccc complex (`Spaces/CccComplexSpace`). `Deletion` and `Images` find countably many
  coordinates controlling a continuous map and deduce projective σ-compactness, and
  `PuncturedTopology` proves strong zero-dimensionality. `Avoidance` and `FreeSequence`
  choose homogeneous sequences avoiding finite lists, `Copies` repeats each vertex, and
  `Levels` and `Neighbours` show that the space with repeated vertices is not
  countably metacompact, finite-dimensional or pseudonormal. `EscapingTags` finds a
  locally finite sequence of open sets in it, so it is not feebly compact.
  `TransversalLimit` tests convergence in Dieudonné complete spaces by selections from
  neighbourhoods, and `TagSelections` deduces that the space with repeated vertices is
  not Dieudonné complete. `Spaces/TaggedCorson` records this space under failure of
  Martin's axiom at ℵ₁, and `TaggedIndependence` proves that the existence of a
  Čech-complete ccc subspace of a W-group with uncountable extent is equivalent to that
  failure and independent of ZFC.
- `Theorems/Independence/PuncturedExtent` computes the extent of a punctured ccc complex.
  `RowHomeomorphisms` lifts Cantor homeomorphisms fixing zero to the space with repeated
  vertices. `CantorDifference` and `TaggedDynamics` give one without periodic points, and
  `TaggedCardinals` counts all homeomorphisms. `InversionTest` is a criterion for
  discontinuity of inversion in the compact-open topology, and `CantorPrefix`,
  `DelayPrefix`, `TaggedCompression` and `TaggedInversion` apply it to that space.
  `Spaces/TaggedFurther` records the values for the punctured tagged Corson space.
- `Theorems/Independence/Envelope*` embeds an uncountable ultranormal space with countable
  sets closed as a closed subspace of a meagre ccc space of the same size with the same
  two properties. `IndependentRows` supplies the independent labels, `EnvelopeColumns`
  and `EnvelopeTopology` select a maximal family of clopen sets, and `EnvelopeSize` and
  `EnvelopeTags` compute the density and refute extremal disconnectedness.
  `Spaces/CccDowker` and `Spaces/CccDowkerValues` apply this to the Carvalho–Rodrigues
  Dowker P-space.
- `Theorems/Independence/CompactCube` extends maps from compact subspaces of Tychonoff
  spaces and characterises nonscattered Čech-complete spaces by a compact subset of
  countable outer character mapping onto the Hilbert cube.
- `Theorems/FanHemiProducts` shows that multiplying by a first countable space preserves
  both forms of countable fan tightness, and that a nonempty binary product is
  hemicompact exactly when both factors are.
- `Theorems/ClosedUltrafilter` treats compact sets, countable dispersion sets and the
  Rothberger game in ultrafilter attachments with a countable core.
  `Spaces/UltrafilterFortissimo` applies this to a Fortissimo space and shows that the
  last two covers do not suffice for a win on finite or compact targets.
  `Spaces/FortissimoExtensionCover` and `Spaces/FortissimoExtensionDiscrete` cover that
  space by countably many closed pieces and by countably many discrete ones.
- `Theorems/FSpaceDeletion` shows that continuous real functions on an F-space are
  constant up to countably many exceptions near a point with a countable local base
  modulo countable sets.
- `Theorems/Independence/SparsePoint` finds a Gδ point in a compact space that injects
  into a Σ-product. `GroupPoints`, `GroupOrbits` and `GroupUnit` in the same directory
  use it to get points of countable character, first countability and H-space structures
  in subspaces of W-groups.
- `Theorems/OrdinalHomotopies` shows that a homotopy of an injection of ω₁ is constant in
  time on a tail when maps from ω₁ are eventually constant or eventually lie in a closed
  totally disconnected set. `Theorems/OrdinalFibres` deduces that such injections are not
  null-homotopic when a map to a metric space has one totally disconnected fibre and
  metrizable fibres otherwise.
- `Theorems/DispersionLevels` finds a countable dispersion set from a continuous real
  function with a dense set of countable levels.
- `Theorems/LongRayProjection` shows that projection off a long ray factor is bijective on
  integral and rational homology but has no homotopy left inverse.
  `Spaces/LongRaySphere` gives half-space charts on the product of the three-sphere
  and the long ray.
- `Spaces/ForkedRealLineSheets` identifies the two-sheet model of the branching line with
  two real lines glued along an open ray.
- `Spaces/BridgedRealLines` joins copies of the real line by bridge points and gives three
  non-Hausdorff examples with charts in the line.
- `Spaces/FrontierSpaces` treats `[0, 1]^ω₁` and a large sum of
  spheres. `FrontierSpaces2` treats left rays, a Fortissimo space with two limit points,
  cofinite extensions and a half-line with countably many origins. `FrontierSpaces3`
  treats branching lines and the plane with two origins, `FrontierSpaces4` a punctured
  gated continuum, finite indiscrete fibres, ordered spaces and a Niemytzki fan, and
  `FrontierSpaces5` products, Σ-products and cones.
- `Theorems/FrontierTheorems1` to `FrontierTheorems10` prove implications between
  properties.
  - `1` to `3` concern order, convergence, local charts, covering dimension and local
    metrizability of ordered spaces.
  - `4` to `6` concern local finiteness, Kolmogorov quotients, rigidity, finite
    Cantor–Bendixson rank and local paths in topological groups.
  - `7` and `8` concern F-spaces, pseudocompact groups, fan tightness, dispersion sets and
    homeomorphism groups of spaces with half-space charts.
  - `9` and `10` concern cardinal bounds, CW-complexes, local homogeneity, `k`-networks and
    countable dense homogeneity.
- `Theorems/SymmetricSquareFixedPoints` gives a ten-point T₀ space with the fixed point
  property whose symmetric square has a fixed-point-free self-map.
- `Theorems/LindelofCompactTrace` and `LindelofRadial` treat compact sets, the KC property,
  `k`-networks and pseudoradiality in one-point Lindelöf extensions. `LindelofBernstein`
  applies them to a Bernstein set.
- `Theorems/LocalLoopsDimension` derives local simple connectivity and Hausdorff
  neighbourhoods from factorisations of maps of the square through spaces without circles.
- `Theorems/CountableSubgroupLifts`, `CountableSubgroupReflection` and
  `CountableSubgroupHomology` study fundamental groups through their countable subgroups.
  `ChartSquareLifts` develops loops on a family of multiplication homotopies.
  `SequentialTailSplitting`, `SequentialTailCover`, `SequentialFrontShrinking` and
  `SequentialOrderTwoCover` shrink point-finite covers with control over compact
  test sets. `LindelofSeparatedTails`, `LindelofChartStages` and
  `LindelofChartLimit` allow fresh charts over a closed Lindelöf subset.
  `CountableChartSupports` applies this to a countable family of maps.
  `LocalCompactCharts` gives open refinements over Lindelöf subsets using
  closed compact neighbourhoods. `CompactPointSubgroups` and
  `CompactPointGeneration` obtain freeness of countable subgroups and criteria
  for finite generation under either local relative compactness or compact
  point closures and meta-Lindelöfness.
- `Theorems/BairePeriodicReturns` proves separability for commuting periodic
  homeomorphisms with countably many orbits.
- `Theorems/PfaMinimalTransversals`, `PfaFilterLimits`, `PfaCoherentDispersion` and
  `PfaSequenceBounds` apply the forcing conditions of `PfaPseudoradial` to sequences and
  simultaneous limits. The `Theorems/OrdinalCopies` directory selects ω₁-sequences in
  compact domains to prove sequentiality and closedness of coincidence sets.
- `Theorems/PseudoradialFiniteDimension` and `PseudoradialCharts` prove sequential
  compactness of countably compact sets and compact images in pseudoradial spaces.
- `Theorems/SpreadClosures` proves almost hereditary Lindelöfness from countable spread
  under PFA. `SpreadIntersections` and `SpreadDispersion` bound the density of spaces of
  countable spread. The `Theorems/RelativeSpread` directory finds compact bounds for
  relatively compact sets in finite-dimensional `k`-Menger spaces.
- `Theorems/HurewiczRegion` and `HurewiczSpread` find compact neighbourhoods in Hurewicz
  spaces of the second category.
- `Theorems/SchreierPytkeev` and `LaverIntersections/Rothberger` apply the selection
  principles for Schreier sets to the Pytkeev and Hurewicz properties.
- The `Theorems/SeparableTests` directory and `Theorems/FiniteDimensionNetworkCriterion`
  characterise countable metacompactness in finite dimension by point closures.
  `Theorems/FiniteDimensionalFilterLimits` shows that sets of filter limits are compact.
- `Theorems/FiniteFibreWeakBases` passes weak bases to finite-to-one quotients.
  `Theorems/StrongLocalProducts` restricts the factors of strongly locally homogeneous
  products, and `Theorems/NormalPseudocompactCovers` proves collectionwise normality of
  normal pseudocompact spaces.
- `Operators/SierpinskiJoin` defines the binary Sierpiński join `X ◁ Y` (`SierpinskiJoin X Y`),
  placing `Y` as an open subspace below the complementary closed subspace `X`, and proves its
  separation, countability, connectedness, Baire, compactness, and covering transfers;
  `Theorems/SierpinskiJoinHomeo` establishes its homeomorphism-group embeddings, layer
  invariance under `R0Space`, and homeomorphism-group transfers and obstructions.
- `Operators/HalfIntervalExtension` defines `HalfIntervalExtension X` (`X ⊔ (0, 1]`), attaching
  the interval `(0, 1]` so that its initial segments accumulate at every point of `X`. The
  extension is separable, path connected and locally path connected, is not Hausdorff when `X` has
  two points, and for nonempty `X` inherits and reflects first and second countability, the
  Lindelöf property and the compactness properties.
- `Theorems/PeanoT0Normal` lifts Hahn–Mazurkiewicz along `ClosedPointRetraction` and
  `SeparationQuotient` to show that every compact `T₀` pseudonormal (and hence every compact
  normal) connected, locally connected, second-countable space is path connected.
- `Theorems/NotNormalBetaAlexandrov` proves that `X × Y` fails to be normal whenever `X` is a
  compact Hausdorff space containing `βℕ` and `Y` is a non-compact Alexandrov space of weight at
  most `𝔠` with a generic point, and likewise for `Y × X`.
- `Theorems/ThinDeletionCompactOpen` proves that bounded nowhere-dense deletion refinements of
  `ℝ × ℝ` and `Circle × Circle` fail `CompactOpenHomeoGroup`, and that refinements of connected
  Polish countable dense homogeneous spaces are strongly 2-homogeneous.
- `Theorems/LimitPointCompactR1` and `Theorems/ParaLindelofCollectionwise` prove that limit point
  compact `R₁` spaces, and regular or pseudonormal para-Lindelöf spaces, are collectionwise
  Hausdorff.
- `Theorems/UltraconnectedBiconnectedLocallyConnected` shows that an ultraconnected, locally
  connected space with a dispersion point and at least three points has an excluded point
  topology, so it is a spectral door space of finite Cantor–Bendixson rank. It deduces that
  ultraconnected, biconnected, locally connected spaces are Alexandrov-discrete, and that the
  uncountable ones fail the countable chain condition.
- `Theorems/WeaklyLocallyCompactShrinking` proves that weakly locally compact shrinking spaces
  are locally relatively compact.
