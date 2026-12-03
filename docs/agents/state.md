# Current state: studies, phases and batches

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). A record of what has been built, kept current at each integration. Plans for what comes next are in `notes/ROADMAP.md`.

## As of 2026-11-30

- **Minimal Hausdorff follow-up:** the existing `non-urysohn-space` now has a formal
  homeomorphism with the independently defined ordered-column presentation of book Example 100
  (`Spaces/MinimalHausdorffIdentification.lean`) and a proof that its topology admits no strictly
  coarser Hausdorff topology (`Spaces/NonUrysohnMinimal.lean`). Both results have prose proofs on
  the space's page. The grid, properties and theorem counts are unchanged.

- **Studies.** Start small and do the full theory of a few properties; studies are combined by
  split and merge. Six are published (all in `content/slices/`); the grid is 183 rows × 44 main
  properties (8052 cells: six independent of ZFC, each with its two cases in Lean, five open, each asked by
  an open problem, every other one Lean-verified; the empty space is among the spaces: it is not nonempty,
  so nothing may assume spaces are). The rows are on 168 pages: 156 spaces with a page each and 12 families
  whose 27 member rows share their family's page; in 22 groups (`space-groups.yaml`). Besides the 44 main
  properties there are 22 secondary ones. 629 theorems, all Lean-verified: 209 implications, 274 transfers
  (product 79, open extension 51, sum 47, countable power 40, one-point compactification 31, closed extension
  26), 145 general, one characterisation. Six operators. 26 differences from the sources (21 grid cells and
  five slice differences from π-Base) are pinned in `data/crosswalks/content--sources/differences.yaml`.
- **First study (S1, published):** first countable, second countable, separable, Lindelöf, metrizable,
  Hausdorff (Mathlib: `FirstCountableTopology`, `SecondCountableTopology`,
  `TopologicalSpace.SeparableSpace`, `LindelofSpace`, `TopologicalSpace.MetrizableSpace`,
  `T2Space`). 20 of 64 combinations, eight basic examples (`content/slices/s1.md`).
- **Second study (compactness, published):** compact, σ-compact, Lindelöf, countably compact,
  sequentially compact, weakly locally compact, Hausdorff (Mathlib: `CompactSpace`, `SigmaCompactSpace`,
  `LindelofSpace`, `CountablyCompactSpace`, `SeqCompactSpace`, `WeaklyLocallyCompactSpace`, `T2Space`).
  Seven implications, 22 of 128 combinations, eight examples (`content/slices/compactness.md`; research in
  `notes/slice-2-compactness-research.md`).
- **Third study (the merger of the first two, published):** the eleven properties of S1 and the
  compactness study together (`content/slices/countability-and-compactness.md`, Lean name `S3`). Seventeen
  implications (two of them chains through secondary properties), 86 of 2048 combinations occur in ZFC from
  eighteen examples, and two are **open**: they are Nyikos's Problem 1 (`content/problems/nyikos-problem-1.md`),
  shown as open on the site. Both occur if 𝔱 = ℵ₁ (in particular under CH), so the study is complete under
  either axiom, with exactly 88 combinations; the study record's `conditional` field names those Lean results
  (plan and hand-off notes in `notes/merged-study/`).
- **Fourth study (separation axioms, published):** T₀, T₁, Hausdorff, Urysohn, regular, completely
  regular, normal, completely normal, perfectly normal (Mathlib: `T0Space`, `T1Space`, `T2Space`,
  `T25Space`, `RegularSpace`, `CompletelyRegularSpace`, `NormalSpace`, `CompletelyNormalSpace`,
  `PerfectlyNormalSpace`; `content/slices/separation.md`, Lean name `S4`). Unbundled definitions: regular,
  completely regular and the normality properties assume no T₁. Ten clauses (seven implications and three
  chains through the secondary property R₀ and Urysohn's lemma), 19 of 512 combinations, ten basic examples
  (among them Mysior's space, the indiscrete space with at least two points, the cofinite naturals and a countable Hausdorff
  non-Urysohn space), all in ZFC. Its eight new properties are main, so the grid settles them on every space;
  the cells it cannot settle are asked by open problems (below). Research and parcels in `notes/separation-study/`.
- **Fifth study (metrizability, normality and compactness, published):** Hausdorff, regular, normal, first
  countable, second countable, separable, Lindelöf, compact, countably compact, metrizable, sequentially
  compact (Mathlib names as above; `content/slices/metrizability-normality-compactness.md`, Lean name `S5`).
  Twenty clauses (four of them chains: through σ-compactness, through perfect and complete normality, through
  Fréchet–Urysohn and sequential, and through T₁, R₀ and complete regularity), 118 of 2048 combinations occur in
  ZFC from nineteen basic examples (among them Vaughan's space, the Franklin–Rajagopalan space with a point at
  infinity, its product with its one-point compactification, and the left ray topology on ω₁), and
  four are **open**: first countable, separable, countably compact and regular but not compact, split by
  normality and Hausdorffness. The two normal ones are asked by Nyikos's Problem 1, the two non-normal ones by
  Vaughan's question (`separable-countably-compact-non-normal`, from the literature: a separable, first
  countable, countably compact, regular non-normal space in ZFC). Under 𝔱 = ℵ₁ (and so under CH) the two
  normal ones occur (the Franklin–Rajagopalan space, and its sum with the two-point indiscrete space), so
  between 120 and 122 combinations occur; the `conditional` entries name those Lean results, with the other
  two as their `except`. Research and parcels in `notes/highlights-study/`.
- **Sixth study (connectedness and disconnectedness, published):** connected, path connected, locally
  connected, locally path connected, totally disconnected, totally separated, zero-dimensional, T₀, T₁,
  Hausdorff (Mathlib: `PreconnectedSpace`, our `PathPreconnectedSpace` (Mathlib's `PathConnectedSpace` demands
  nonemptiness), `LocallyConnectedSpace`, `LocallyPathConnectedSpace`, `TotallyDisconnectedSpace`,
  `TotallySeparatedSpace`, `ZeroDimensionalSpace`, `T0Space`, `T1Space`, `T2Space`;
  `content/slices/connectedness.md`, Lean name `S6`). It **combines examples by products** (`combine:
  product`): no disjoint sum of two nonempty spaces is connected, and each property holds of a product of two
  nonempty spaces exactly when it holds of both factors. Thirteen clauses (three of them chains through the
  secondary properties discrete and indiscrete), 41 of 1024 combinations, thirteen nonempty basic examples
  (among them the comb, the cone over the lexicographic square, the cofinite reals, the convergent sequence
  with two limits and Mysior's space), all in ZFC. Research and parcels in `notes/connectedness-study/`.
- **The property phase (grid completion, integrated):** eighteen main properties that no study lists, in
  the five named groups of `content/property-groups.yaml`: functionally Hausdorff and semiregular; the
  countable chain condition; limit point compact, pseudocompact, locally relatively compact (the book's
  "strongly locally compact"), σ-locally compact, paracompact and countably paracompact; completely
  metrizable and second category; hyperconnected, ultraconnected, strongly connected, totally path
  disconnected, scattered, extremally disconnected and discrete (limit point compactness, the countable chain
  condition and discreteness were secondary before). New secondary properties: Baire, locally compact
  (Mathlib's `LocallyCompactSpace`), has an isolated point, sequentially discrete. They come after the older
  properties in `content/property-order.yaml`, as less basic, so that ties keep the older reasons. No study
  lists them; every study's theory guard still passes. Research, parcels and hand-back notes in
  `notes/grid-completion/properties/`.
- **Batch 1 of grid completion (integrated):** 34 rows on the grid, giving 73. Base rows of Mathlib types:
  the real line, `[0, 1)`, the circle and the sphere. Constructed rows: the plane, the closed half-plane and
  the torus (products), the Cantor set, the Hilbert cube and the countable powers of ℝ, ℚ and the uncountable
  discrete space (countable powers), the double pointed cocountable and odd–even topologies (products with the
  indiscrete pair), the one-point compactifications of ℚ and of ω₁ (`[0, ω₁]`), the Tychonoff plank and
  `ω₁ × [0, ω₁]`. Six new families (`content/families/`): particular point topologies (`ClosedExtension X`, X
  discrete; 3 members), excluded point topologies (`OpenExtension X`; 2), cocountable topologies (1), Fort
  spaces (`OnePoint X`; 1: the countably infinite Fort space is the ordinal space ω + 1 and shares that row),
  countable ordinal spaces (`Set.Iio α`, `α : Ordinal.{0}`; 2) and right order topologies
  (`Topology.WithUpper X`; 6); the discrete family gained a finite member. New secondary properties:
  Alexandrov (Mathlib's `AlexandrovDiscrete`), almost discrete, hereditarily connected and anticompact
  (`Theorems/SmallClasses.lean`), with their implications; new transfer theorems for products with an
  indiscrete factor and for the factors of a product (`Operators/ProductTransfers.lean`). Homeomorphic spaces
  share a row; notable special cases (the one-point space, the empty space, the Sierpiński space, the left
  ray topology on ω₁) keep their own pages, linked from the families. **Naming** follows the book: the
  *closed extension* (Example 12, item 20; `X` is a closed subspace, the new point lies in every nonempty
  open set) is the `closed-extension` operator, Lean `ClosedExtension`; the *open extension* (Example 16,
  item 8; `X` is an open subspace, the new point's only neighbourhood is the whole space) is Lean
  `OpenExtension`. (Until 2026-11-30 the two names were swapped; notes
  written before then use the old names.) Research and parcels in `notes/grid-completion/batch-1/`.
- **Batch 2 of grid completion (integrated):** 53 rows, giving 126. A new operator, the **open extension**
  (`content/operators/open-extension.md`, Lean `OpenExtension`, `Operators/OpenExtension.lean`), with 51
  transfer theorems and a general one (`X` is an open subspace); it is named, after the book, opposite the
  closed extension: the open extension adds a point whose only neighbourhood is the whole space (`X` open in
  it), the closed extension a point lying in every nonempty open set (`X` closed in it); transfers for products with a discrete factor (`product-with-discrete-{first,second}-factor-*`)
  or an indiscrete one, and for one-point compactifications (`Operators/ProductTransfers.lean`,
  `Operators/OnePoint.lean`); seven implications and general results on ordered spaces, lexicographic sums and
  Alexandrov spaces (`Theorems/OrderIntervals.lean`, `LexicographicSum.lean`, `AlexandrovSpaces.lean`). Two new
  families: fortissimo spaces (`Theorems/FortissimoSpaces.lean`; 1 member) and lines with several origins
  (`Theorems/LinesWithOrigins.lean`, a general `WithOrigins X p I`; 3 members). Base rows: plane continua
  (three sine curves, the Warsaw circle, two infinite brooms, the Hawaiian earring), the long ray, open long ray
  and long line, the Niemytzki plane, the Michael line, the deleted Tychonoff plank, the fans (metric,
  sequential, Arens), coarse topologies on ℝ (compact complement, overlapping and interlocking interval),
  topologies on the integers (Khalimsky, divisor, prime ideal, Appert, single and free ultrafilter), the
  modified Fort space, the pseudocircle, a poset with two zeros and the circle with two origins. Constructed rows:
  five sums (among them the either-or topology), eight products (among them the double pointed reals, the nested
  interval topology and the Michael line times the irrationals, which is neither normal nor countably
  paracompact), two closed and two open extensions, and the one-point compactifications of the long ray, the
  sequential fan (the book's maximal compact topology; that of the metric fan is homeomorphic to it) and the
  Arens–Fort space. A constructed row over a family member stands for the construction over every space the
  member stands for (the deleted integer topology is a cross-id of the odd–even row). New Lean files:
  `Spaces/{AppertSpace,ArensSpace,Brooms,CircleTwoOrigins,CompactComplement,DeletedTychonoffPlank,
  DivisorTopology,Earring,EitherOr,FreeUltrafilterTopology,IndiscreteSums,InterlockingInterval,KhalimskyLine,
  LongLine,LongRay,MetricFan,MichaelLine,MichaelLineTimesIrrationals,ModifiedFort,NestedInterval,NiemytzkiPlane,
  OpcArensFort,OpcRationalsSquare,OpcSequentialFan,OverlappingInterval,PosetTwoZeros,PrimeIdealTopology,
  Pseudocircle,SequentialFan,SimpleProducts,SineCurves,SingleUltrafilter}.lean`,
  `Theorems/{AlexandrovSpaces,FortissimoSpaces,LexicographicSum,LinesWithOrigins,OrderIntervals}.lean`; no
  new file under `Operators/` (`OpenExtension.lean`, written for the excluded point family, gained the
  transfers) (`lean/README.md` describes each). Research and parcels in
  `notes/grid-completion/batch-2/`.
- **Batch 3 of grid completion (integrated):** 57 rows, giving 183, on 56 new pages. New secondary
  properties: submetrizable and having a closed discrete subset of cardinality 𝔠, with Jones's lemma in that
  form, Dowker's theorem (perfectly normal ⇒ countably paracompact), metrizable ⇒ submetrizable ⇒ functionally
  Hausdorff, and countably compact linearly orderable ⇒ sequentially compact; product transfers for Lindelöf
  times compact and for the Lindelöf and extremally disconnected factors of a product; the one-point
  compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal; general results on collapsing a
  closed set to a point, twin points, deleted products (the planks) and Baire topologies on the plane. The
  Niemytzki plane, the rational sequence topology and the Sorgenfrey plane now carry the closed discrete
  continuum fact, from which their non-normality and non-countable-paracompactness derive (the Sorgenfrey
  plane keeps its direct proof of non-normality). A new family, the closed-ray topologies
  (`Theorems/ClosedRayTopologies.lean`; 2 members). Rows: planks (Alexandroff, Thomas, Dieudonné, deleted
  Dieudonné), extensions of the real line by the rationals or irrationals and of the plane, the countable
  complement extension, the deleted sequence of intervals, the reals with a cocountable point, plane
  topologies (butterfly, rational tangent disc, deleted diameter and radius, half-disc, radial plane), doubled
  points (telophase, modified telophase, `[0, ω₁]` with its endpoint doubled, the everywhere doubled line,
  the double origin plane), ordered spaces (ω₁ + 1 + ω*, the cofinite left ray on ω₁, the strong parallel
  line), the altered long ray and the long circle, the Arens squares, the irregular lattice, the Golomb and
  Kirch spaces, the irrational slope topology, the strong ultrafilter topology and Katětov's subspace of βℕ,
  the Knaster–Kuratowski fans, nested rectangles and angles, the infinite cage, the wheel with detached
  spokes, the integer broom, the post office and radial metrics, the radial interval, the countable bouquet
  of circles, the real projective plane, concentric circles, the Alexandroff square, and three small
  non-Hausdorff spaces. The book's minimal Hausdorff topology (#100, π-Base S000098) is the existing
  `non-urysohn-space` row. Fifteen cells are pinned as source differences (among them a new book error on the
  countable complement extension and one on the integer broom shared with π-Base). New Lean files:
  `Spaces/{AlexandroffPlank,AlexandroffSquare,AlteredLongRay,ArensPlane,ArensSquare,ArithmeticProgression,
  ButterflySpace,CofiniteLeftRayOmegaOne,ConcentricCircles,ConvergingSequenceNonHausdorff,
  CountableBouquetOfCircles,CountableComplementExtension,DeletedDiameter,DeletedDieudonnePlank,DeletedDiscs,
  DeletedRadius,DeletedSequenceOfIntervals,DieudonnePlank,DoubleOriginPlane,EverywhereDoubledLine,
  FortissimoSierpinski,GolombSpace,HalfDisc,InfiniteCage,IntegerBroom,IrrationalSlope,IrregularLattice,
  KatetovSubspace,KirchSpace,KnasterKuratowskiFan,LongCircle,ModifiedTelophase,NestedAngles,NestedRectangles,
  OmegaOnePlusOneDoubledEndpoint,OmegaOnePlusOnePlusReverseOmega,PostOfficeMetric,RadialInterval,RadialMetric,
  RadialPlane,RationalTangentDisc,RealExtensions,RealProjectivePlane,RealsCocountablePoint,ScottArensSquare,
  SimplifiedArensSquare,StrongParallelLine,StrongUltrafilter,Telophase,ThomasPlank,TwoLimitLattice,
  WheelDetachedSpokes}.lean`, `Theorems/{ClosedDiscreteContinuum,ClosedRayTopologies,ClosuresMeet,
  CollapseQuotient,CompletelyMetrizableUnion,DeletedProduct,Dowker,ExtremallyDisconnectedDense,
  OnePointCompletelyNormal,OrderSeqCompact,PlaneBaire,SeparatedSets,Submetrizable,TwinPoints}.lean`; additions to
  `Operators/{OpenExtension,ProductTransfers}.lean` and `Theorems/Category.lean`. The wheel without its hub
  is deferred (`staging/spaces/wheel-without-hub/`, `Wip/WheelWithoutHub.lean`). Research and parcels in
  `notes/grid-completion/batch-3/`.
- **Grid completion, state (2026-11-30):** 57 source spaces (π-Base spaces and book examples with no π-Base
  counterpart) are not yet imported (`remaining --all`); the plan, the per-space classes and the batches
  after batch 3 are in `notes/grid-completion/plan.md` (with `spaces.csv`, `cells-*.csv`).
- **Open problems:** four, all shown on the site: Nyikos's Problem 1 and Vaughan's question (from the
  literature; they ask the open combinations of the third and fifth studies), and two questions of our own
  asking the grid's five open cells: whether the Franklin–Rajagopalan space, its initial part and that part's
  sum with the countably infinite discrete space are completely normal
  (`franklin-rajagopalan-complete-normality`), and whether the countable power of the Franklin–Rajagopalan
  space, and that power's sum with the one-point compactification of the rational sequence topology, are
  normal (`franklin-rajagopalan-power-normality`, since solved: both are normal in ZFC). These cells decide
  no combination of any study.
