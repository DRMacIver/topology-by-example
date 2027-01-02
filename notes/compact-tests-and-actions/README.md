# Compact tests, marked spaces and composition laws

Research and verification record for 20 December 2026. The [initial questions](programme.md)
were based on `e7f92b921`. The integrated comparison uses `origin/main` at
`0f569288f` and its bounds snapshot for `69521217b`. Both have the same 312
properties. All counts of combinations refer to those particular coordinates.

## What can be prescribed independently?

Start with the compact subsets of a space. Their intersections can constrain
convergence enough to produce a generic point. They can also leave considerable
freedom. On a metrizable space one can keep every map into the space from
compact Hausdorff spaces while changing covering dimension and the fixed-point
behaviour of self-maps. To use such freedom for a lower bound one has to
exhibit witnesses that still disagree after taking sums and products.

### 1. Coherence and the Scott topology

The obstruction in the simultaneous limit argument is quite specific. A
sequence converging to two points has compact range after adjoining either
one. Intersect the two saturations. A cluster point furnished by coherence
could lie above one of the terms. If none of the terms is a cluster point,
the cluster point must instead dominate both limits. The proof in
[95](../../journal/00095-simultaneous-limits/article.md) arranges this
avoidance under a condition on the ultrafilter. It also explains the need
for the condition. In [102](../../journal/00102-first-countable-scott-sobriety/article.md)
a selection of finite chains handles the other possibility. When an entry
is a cluster point, all later entries in its column lie above it.
This gives a greatest limit in each column and a proof of sobriety for a
first-countable coherent core-compact Scott dcpo.

Two counterexamples explain why the hypotheses matter.

* The [finite lower Vietoris construction](../../journal/00100-finite-lower-vietoris/article.md)
  preserves and reflects core-compactness. Finite union gives coherence.
  Applied to the query cylinder it produces a countable second-countable
  $T_D$ example with a point having no compact neighbourhood. Increasing
  finite sets can lack a directed supremum.
* In the [ultrafilter lift space](../../journal/00101-lift-hulls/article.md)
  the order is equality. The space is $T_1$, coherent and core-compact.
  Compact subsets are countable and hereditarily compact, and every nonempty
  open set is uncountable. The cofinite-point and cofinite-layer operations
  let compactness and the Baire property vary independently.

The [domain study](../../content/slices/non-hausdorff-domain-theory.md)
had 1,426 witnesses among 1,510 candidates. First we added 36 solutions
already in the library. The [query construction](../../lean/TopologyByExample/OpenProblems/Resolved/QueryCylinder.lean)
and [lift construction](../../lean/TopologyByExample/OpenProblems/Resolved/LiftHulls.lean)
provide twelve further exact statements each. The [sobriety obstruction](../../lean/TopologyByExample/OpenProblems/Resolved/FirstScott.lean)
eliminates four candidates. That gives **1,486 of 1,506**. Of the 28 answers,
19 had already earned credit for equivalences. The nine remaining IDs are
6088, 6106, 6122, 6123, 6134, 6138, 6158, 6162 and 6164. The two answers
6122 and 6123 are negative.

### Twenty questions in four pairs

Every remaining combination requires a Scott dcpo which fails well-filteredness.
The [compactness equivalences](../../lean/TopologyByExample/OpenProblems/Resolved/DomainProfiles.lean)
and [two Baire equivalences](../../lean/TopologyByExample/OpenProblems/Resolved/ScottBairePairs.lean)
group these problems into the eight cells below. In each row the existence of
one space on the left implies existence for the entire right cell.
[ScottComparisons](../../lean/TopologyByExample/OpenProblems/Resolved/ScottComparisons.lean)
checks the four implications on representatives. Numbers omit TBE-OP-.

| Common requirements | Stronger existence question | Consequence |
| --- | --- | --- |
| Coherent, first countable, fails core-compactness | Second countable · 6112, 6113, 6116, 6117 | No countable base · 6110, 6111, 6114, 6115 |
| Coherent, core-compact, fails local compactness | Non-Baire · 6118, 6124 | Baire · 6119, 6125 |
| Locally compact, first countable, fails coherence | Non-Baire · 6120, 6126 | Baire · 6121, 6127 |
| Locally compact, coherent, fails first countability | Non-Baire · 6166, 6168 | Baire · 6167, 6169 |

The first implication adds an uncountable discrete summand. The other three
add an open dense singleton. For each row a construction on the left or an
obstruction on the right would settle both cells. A positive answer on the
right alone leaves the left to investigate. These comparisons have no award.

Later, the second and fourth rows were settled negatively, since a
[coherent core-compact Scott dcpo is sober](../../content/theorems/coherent-core-compact-scott-d-space-implies-sober.md)
and locally compact. The two cells of the third row were proved equivalent.

### 2. Marking a space and recovering its symmetries

[96](../../journal/00096-marked-coarsenings/article.md) retains the old open
sets disjoint from the marks and those with countable complement.
On an uncountable metrizable space the homeomorphism group is the setwise
stabiliser of the closure of the marking. On regular $T_1$ spaces without
nonempty countable open sets the dimension records the number of marks,
with infinite dimension for infinitely many. Two circles exhibit the three
possible combinations of the two fixed-point properties.
[103](../../journal/00103-marked-graphs/article.md) obtains them with two marks
on one connected graph, keeping dimension two. For a nonempty finite multigraph
with every vertex marked and no isolated vertices, deleting the loops leaves
a tree precisely when the marked space has the fixed-point property.

For rigid spaces, a second operation is to repeat a piece. Locally constant
permutations account for the whole group of finitely many copies. [97](../../journal/00097-marked-sheets/article.md)
proves a cancellation theorem and a criterion for retaining the group
after one-point connectification. Three sheets give noncommuting symmetries
of exponent six and three more biconnected Polish profiles.
The Stone space case already appears in a MathOverflow answer by YCor.

[104](../../journal/00104-clopen-matches/article.md) allows different summands.
The possible exchanges between two rigid spaces form an ideal of clopen sets
with symmetric difference as group operation. When one summand is connected,
its stabiliser has at most two double cosets. This controls group size.
A separate return argument controls torsion. The [study](../../content/slices/homeomorphism-groups.md)
also records the compact-open and orbit consequences. None of the 882 gaps
there was removed by the bounded search below.

### 3. Composition laws and bounds

[98](../../journal/00098-target-games-on-sums-and-products/article.md)
treats which earlier moves a strategy is allowed to see. For finite or compact
targets, products and sums of two nonempty spaces admit the same winning
prescriptions. Ordinary open covers require a different argument. The
point-target transfers alone raised the ZFC sum count from 136,081,701,269
to 139,313,951,511 in the first experiment. The final alphabet has 224
sum laws, up from 215.

[99](../../journal/00099-mixed-powers/article.md) realises every upper set
of nonzero finite multiplicity vectors as a tightness jump. The factors are
Hausdorff $\omega$-bounded Boolean groups. The low and high values are
$\mathfrak c^{++}$ and $\mathfrak c^{+++}$. The paper also treats joins.
This controls finite products beyond the binary vocabulary. It gives no
answer at the countability threshold and earns no second award for the
earlier pure-power result.

## Replaying the classifications

| Study | Initial ZFC recipes | Final ZFC recipes | Further conditional recipes by profile | Final candidates |
| --- | ---: | ---: | ---: | ---: |
| Non-Hausdorff topology and domain theory | 1,426 | 1,486 | 0 | 1,506 |
| Other properties | 3,218 | 3,503 | 49 | 5,226 |
| Biconnected Polish spaces | 9 | 12 | 0 | 125 |
| Polish spaces | 1,122 | 1,123 | 0 | 2,333 |
| Homeomorphism groups | 2,080 | 2,080 | 0 | 2,962 |
| Compact Hausdorff spaces | 182 | 185 | 253 | 598 |

These are distinct profiles in the study witness files. The wider search at
the start already found 3,219 examples for Other Properties. Closing the
file under sums first supplied 155 more recipes. The later operator and sum
passes supplied 130. Two profiles previously represented only conditionally
in that study now have ZFC examples. The three compact Hausdorff sums are
constructions 180–182 from Volume 2. The volume already includes them in
its 189 ZFC examples. It also has 273 additional conditional examples.
Its ten supplementary constructions overlap the study file in six places.

The final search covered the six studies above, weak separation, Lipham
spaces and compact connected CW-complexes. It tried all 94 unary operations
on distinct named inputs and on available ordinary recipes, and sampled
binary partners for sums, products and wedges from up to 64 ordinary
profiles and 64 named inputs per study. For the domain and Other Properties
studies it also tested pairwise sum closure by the coordinate laws, with
a replay of each proposed addition. In the catalogue scan, 960 of 6,178
single-space existence statements still lacked a recorded answer. Checking
their signed demands for incompatibility with the ZFC clauses and comparing
them to 10,453 study witnesses found no further direct match. This search
does not exhaust nested constructions, problems about specified spaces,
or arbitrary mathematical implications.

## Counting distinct outputs

[The counter](../../src/topology_by_example/finite_sums.py) uses opposite
signs at the first split of a decision tree to distinguish examples. A
fully specified output reaches its own leaf even when other paths forget
some coordinates. On a restricted set of summands the next level uses
extra properties of the homeomorphism group. Subtract the number of
coarse outputs of that same restricted family before adding the fine
outputs. This replaces one existing witness per coarse output. Repeat
on the smaller family where group size and torsion are known.

For the Euler correction require finitely generated homology. Include
both a point and a figure eight. After fixing all signs forced by these
summands, positive multiplicities can adjust the Euler characteristic
by any integer. Doubling forces failure of the homeomorphism fixed-point
property and preserves vanishing or nonvanishing. Thus each eligible
finest projection gains one further distinction. Since #1812 the same
correction also applies to sums that keep a fixed-point marker known to
differ from the figure eight, and every summand with finitely generated
homology can take part, even with some group signs unknown. The counts
below predate that change. See
[the correction theorem](../../lean/TopologyByExample/Theorems/EulerCorrection.lean)
and [the finite clopen tests](../../lean/TopologyByExample/Theorems/FiniteClopenTests.lean).
For the conditional lower count the construction keeps incompatible
contexts separate and checks that their distinguishable outputs are disjoint.

The adaptive pivot rule changes which partial witnesses can be separated.
On an intermediate unmarked matrix of 10,013 inputs and 224 columns,
changing the threshold from 24 to 96 raised the count from 73,344,421,623
to 76,070,998,100. At 384 it reached 77,856,597,309 but took substantially
longer. We chose 96 to leave time for all six adaptive cases and the
fixed projections in the snapshot workflow. This is a lower bound and
depends on the tree. The upper counts use exact model counting.

## Global tests on the 312 properties

The seven implications increase the number of unconditional clauses from
27,408 to 27,415. The redundancy pass retains 3,859. The first column below
counts assignments satisfying the unconditional theory. The second counts
those surviving every recorded conditional exclusion. It tests each
allowed context, without assuming a model in which all the axioms hold
simultaneously.

| Implications included, cumulatively | Unconditional upper | Survive every context |
| --- | ---: | ---: |
| Starting snapshot | 6,551,139,883,110,688,477 | 1,663,276,783,332,722,280 |
| Local compactness and separation for W-spaces | 6,549,567,777,041,788,861 | 1,662,977,415,015,342,562 |
| Scott sobriety | 6,549,564,763,012,682,895 | 1,662,976,591,615,601,058 |
| Compact generation and pseudoradiality for Scott dcpos, and the two consequences of abelianity on totally separated spaces | 6,532,792,579,152,457,550 | 1,657,402,035,008,844,195 |

These are cumulative counts. An assignment violating two of the implications
is removed once. The third row is worth four whole domain profiles even
though the difference in global log count is small. The last four implications
jointly account for most of the global reduction. No attempt was made to
assign individual credit for overlapping exclusions.

The corresponding lower bounds count distinguishable examples, including
those certified only on a projection. A conditional example contributes
to the second column if it can be distinguished and the construction
has a common certified axiom context for its summands.

| Stage | ZFC lower | Lower allowing conditional constructions |
| --- | ---: | ---: |
| Starting snapshot | 136,081,701,269 | 187,573,867,100 |
| Six point-cover laws | 139,313,951,511 | 194,112,562,715 |
| Final count | 155,152,217,805 | 215,913,528,694 |
| Increase over the start | 19,070,516,536 | 28,339,661,594 |

The two unconditional branches before refinement contribute 77,166,882,006
and 74,058,011,072. The successive group refinements add 1,835,738,036
and 1,797,827,461 to the respective branches. Euler correction contributes
293,759,230 more on the first branch. These increments measure the whole
refinement, including the earlier orbit and compact-open distinctions.
Only the difference between complete runs measures the effect of this work.

On the conditional side the four initial counts are 92,113,799,963,
88,599,662,739, 15,929,708,889 and 15,343,032,376. The ZFC refinements
carry over once to the first context. The full 224-column projection
wins when compared with the preceding 215 columns. With the scoring
convention of averaging the two log upper counts and subtracting the
average of the two log lower counts, the gap changes from 24.3004 to
24.0997 bits. The lower counts account for about 0.1961 of the 0.2007
bits gained. These are local measurements. The automated snapshot and
the award ledger are independent of this calculation.

## Proofs and prior work

Each link below gives the correspondence for the statements, proofs,
abstract and web essay. The manifests in the journal directories list
the public declarations. A separate reader reviewed each article.
These records distinguish results used in proofs from comparisons with
the literature. The searches supply context without establishing priority.

| Article | Claim map | One point checked in review |
| --- | --- | --- |
| 68 | [Section 6 of the coherent core-compact paper](68-coherent-core-compact-frontier.md) | The answers to all twenty-one problems |
| 95 | [Simultaneous limits](95-simultaneous-limits.md) | Which ultrafilters may contain their limit sets |
| 96 | [Marked coarsenings](96-marked-coarsenings.md) | The explicit exchange using squaring and the assumptions for the dimension bound |
| 97 | [Marked sheets](97-marked-sheets.md) | The full permutation group, including the existing Stone space description |
| 98 | [Covering games](98-target-games-on-sums-and-products.md) | The composition for arbitrary shift-stable observations |
| 99 | [Mixed products](99-mixed-powers.md) | Zero multiplicities and the difference between pure and mixed powers |
| 100 | [Lower Vietoris spaces](100-finite-lower-vietoris.md) | Which statements require nonempty finite sets |
| 101 | [Lift hulls](101-lift-hulls.md) | Maximality of the family and all twelve catalogue conjunctions |
| 102 | [Scott sobriety](102-first-countable-scott-sobriety.md) | Nondecreasing rows and the scope of the comparison with He and Zhang |
| 103 | [Marked graphs](103-marked-graphs.md) | The hypotheses on isolated vertices and vertices of degree two |
| 104 | [Clopen matches](104-clopen-matches.md) | Cofinite neighbourhoods, returns and the two double cosets |

A separate review of the counting code compared 9,909 small matrices
and 280 wider matrices with direct counts, and checked 384 examples
with consecutive group and Euler refinements. A hypothetical query
repeating a known sum law used to suppress Euler refinement. The
regression test now requires the original count in that case.

## Reproduction

Use the pinned environment and the Mathlib cache as in the
[Lean guide](../../docs/agents/lean.md). The study counts are reproduced by
`uv run python -m topology_by_example.study_replay`. For the global bounds
use the [snapshot workflow](../../.github/workflows/bounds-snapshot.yml)
with Python 3.13, pyganak and the native C++ counter. Omit `--append` for
a local calculation. For the upper counts use the irredundant prefix
of the unconditional clauses, then `count_zfc` and
`count_all_conditional_union`. For the lower counts use
`exact_sum_semilattice_count` on all properties in sorted order with
conditional counting enabled and the previous winning projection as
an additional candidate. The last replay reused a native count only
for matrices with exactly equal row sets and equal marker requirements.

## Verification record

The input trees at `bfa8d1d59` identify the sources before adding the
release PDFs and this record.

| Directory | Git tree |
| --- | --- |
| Lean | `ba764a65267225dc81f2274671b13a7d02be5e82` |
| Content | `938f509d44ec0118c3f1582876c9466743f45f91` |
| Data | `0525ffb7f8aa379b64bc516d44d59943cade9f04` |
| Monographs | `0a161f324b6944166b639cb65aecdff418ec80e6` |
| Journal sources | `a205569fecb342abe2c77be435fb3936a5d80f77` |
| Source code | `2e71df6c84fbf10d04aba500416df11183eebb53` |
| Tests | `0adc85ec443707c7e249891249e44e02437d7000` |

The full `lake build --wfail` passed with 21,671 jobs. A single process
linting all modules exceeded the 16 GiB memory limit. The clean CI procedure
in the [Lean guide](../../docs/agents/lean.md) passed for the main library
and the 441 solution modules separately. Checking the 897 declaration
references in the ten papers against the compiled library gave 882 distinct
declarations and zero failures.

The catalogue checked 38,899 claims against Lean and matched 5,824 decisions
in six studies. The award checker verified 7,406 awards. No uncredited
problem appeared in the conclusion of a solution theorem. Checks on the
award values against `origin/main`, scoring history and imports of
work in progress all passed.

All thirteen monographs passed the generated material check. The five
revised volumes also compiled and passed the version check. All 104 journal
manifests and their release files passed validation. The ten papers run to
7, 7, 11, 7, 7, 7, 11, 6, 5 and 10 pages in order. The strict preview built
30,314 pages. The browser rendered all 167 mathematical expressions in the
ten web essays and found the release links and all internal destinations.
The PDFs in the preview matched the release files byte for byte.
After the release commit, the immutability check passed against `0f569288f`.

The Rust checks passed all 69 tests. The 26 query engine tests ran
separately. Of 2,415 other Python tests, one initially found a literal
accent in the domain volume's ASCII source. After switching to the
corresponding TeX command and rebuilding the volume, the standard rerun
passed all 1,007 selected tests, reusing earlier passes for unchanged
inputs. The optional sampler skipped by the standard installation passed
all 17 tests separately with `pycmsgen` 6.1.1.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
