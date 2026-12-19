# Reusing formalised inputs in the profile bounds

The [review](README.md) used an earlier revision. The comparisons below
hold the 305 properties and the underlying mathematical records fixed
within each comparison. No award or historical snapshot was edited.

## Reconciliation with the larger study inventories

At `844b076b1` the inventories already contain 16 of the 71 patterns
shared in the experiment below. These comprise all eight Polish patterns
and eight of the thirteen homeomorphism-group patterns. Keep the existing
choice of witness on every overlap. Replaying the enlarged pool across all
ten sparse studies finds one further example, the Boolean-valued continuous
functions on Cantor space with the pointwise topology. This gives the
homeomorphism-group pattern `00000011101101011100000`.

The resulting difference from that revision is 39 names and 17 compound
recipes. Compact Hausdorff gains three selections, Homeomorphism groups six
and Other properties 47. The homeomorphism-group study now has 1,025
unconditional examples among 2,999 candidates. Its 812 explicit examples
and 213 existence results are checked separately. Polish stays at 855
among 2,351. The global comparisons below keep their original inputs.

## Repeat calculation on 2,383 spaces

The snapshot at `c75709ce0` records the baseline for `2e9dfbe77`. With
those same 2,383 spaces and 8,769 theorem records, 44 of the reviewed
54 exclusions still cut the ZFC upper set. All 54 follow after integration.
Counting all 305 properties gives the following results.

| Measure | Baseline | With reuse |
| --- | ---: | ---: |
| ZFC upper | 2,917,758,933,663,677,948 | 2,897,695,367,357,591,396 |
| Intersection of conditional upper sets | 1,017,746,324,295,780,979 | 1,012,359,609,012,240,786 |
| Unconditional lower, used for both | 1,533,568,591 | 12,596,270,858 |
| Mean log₂ gap | 30.06558 | 27.01874 |

The gain is **3.04684 bits**. The two fixed point classes contribute
6,799,729,177 and 5,549,708,557 profiles before the group refinement,
which adds 123,416,562 to each.

## Integration against the snapshot at cf7053e46

The snapshot in `cf7053e46` measured the content at `9a0fbb632`. The
integration uses that same content plus the 71 shared recipes, with no
new catalogue spaces or properties. This revision has 2,376 named spaces
and 8,534 theorem records. All 211 nonconstant sum laws remain valid.

| All 305 properties | Snapshot | With reuse |
| --- | ---: | ---: |
| ZFC upper | 4,125,895,504,847,919,341 | 4,097,518,553,177,605,134 |
| Intersection of conditional upper sets | 1,472,328,985,055,155,197 | 1,464,982,809,473,112,572 |
| Unconditional lower, used for both | 1,533,568,591 | 12,588,682,754 |
| ZFC log₂ gap | 31.32517 | 28.27805 |
| Mean log₂ gap | 30.58186 | 27.53611 |

The mean of the two log₂ gaps shrinks by **3.04575 bits**. The lower
bound contributes 3.03716 bits, an increase by a factor of 8.20875.
The ZFC upper set loses 28,376,951,670,314,207 assignments. Its
conditional counterpart loses 7,346,175,582,042,625. Together these
two changes account for the remaining 0.00859 bits.

The winning 209 coordinates distinguish 6,795,672,070 profiles after
doubling and 5,546,200,292 with the fixed-point marker. The two extra
group properties distinguish a further 123,405,196 in each class.
For the negative class this is the difference between 257,977,647 and
134,572,451. For the positive class it is the difference between
257,975,872 and 134,570,676. The other projection tested was the
previous winner. Its counts do not enter the sum.

On the 68 main properties the raw ZFC upper bound moves from 7,467,452
to 7,389,346. After the symbolic reductions it moves from 6,477,499 to
6,404,211. The corresponding conditional counts move from 6,494,666
to 6,430,471 and from 5,546,715 to 5,486,773 respectively.

Of the 54 disjunctions from the review, 45 still exclude candidates on
this revision. Nine are now redundant. These are TBE-OP-9687, one-point
compactification queries 2 and 4, and Kolmogorov quotient queries 13,
15, 16, 18, 19 and 20. The finite T₀ counts below are unchanged.
The Polish study starts at 2,481 candidates here and ends at 2,470,
with the same eight additional witnesses. No further missing patterns
were found by replaying the pooled names and compound recipes in all
ten sparse studies.

## Separating the contributions

The following experiments use `ecad5720a`, before the integration of the
additional theorem records. The full production counters reproduced the
independently calculated upper counts and sum lower bound at this revision.

| Scope | Previous calculation | With reuse |
| --- | ---: | ---: |
| ZFC upper | 5,647,019,300,467,124,549 | 5,610,702,278,863,632,374 |
| Intersection of conditional upper sets | 1,998,151,677,893,518,047 | 1,988,987,442,464,957,892 |
| Unconditional lower, used for both | 1,533,568,591 | 12,476,031,603 |
| ZFC log₂ gap | 31.77795 | 28.74445 |
| Mean log₂ gap | 31.02854 | 27.99637 |

The lower bound increases by a factor of 8.1353. The combined reduction
in the mean gap is 3.03216 bits. This comparison concerns distinguishable
profiles, not a classification of all spaces.

## Counting sums

The two nonempty-input sum laws hold on 211 nonconstant columns. As in
the review, try the 209 remaining after dropping `h-space` and
`cardinality-less-than-c`, together with the winning projection from
the previous snapshot. Keep the better result. On the old 200 columns the
330 distinct complete inputs still yield 1,533,568,591 outputs. Partial
inputs alone on those columns yield 2,151,092,426.

The [input pool](../../../src/topology_by_example/profile_seeds.py) includes
all 2,375 named spaces, including 648 constructions that inherit their
formal type. Only 2,252 have no extra assumptions. There are also 6,390
distinct unconditional compound recipes. An existential answer to a study
question can certify a word without specifying an operand of a sum.
The SAT pass adds 969 forced values on 8,445 distinct partial rows.
It rejects any inconsistent input.

| Inputs on the 209 columns | HFPP false | HFPP true |
| --- | ---: | ---: |
| Named, including signed solution evidence | 2,146,080,469 | 1,889,257,370 |
| With compound recipes | 6,719,574,408 | 5,487,038,571 |
| With SAT consequences | 6,732,573,355 | 5,496,660,346 |
| Extra distinctions within the finite-clopen class | 123,398,951 | 123,398,951 |

Only the last two rows contribute to the total. The
[selection proof](../../../lean/TopologyByExample/Theorems/FiniteSumMarker.lean)
doubles the sum for the negative class. For the positive class, choose a nontrivial
connected marker with the homeomorphism fixed point property (HFPP). Supply
only changes that are missing on this marker. A connected supplier cannot be
homeomorphic to it, and a totally disconnected supplier contains no copy of it.

For the [further refinement](parcels/extra-coordinates.md), keep connected
or finite summands on which both extra properties are known. The
[sum theorems](../../../lean/TopologyByExample/Theorems/ProjectionGroups.lean)
for finitely many orbits and the compact-open group property apply within
spaces with finitely many clopens. The counts on this restricted family rise
from 134,567,170 to 257,966,121 in the negative class and from 134,565,395 to
257,964,346 in the positive class. Subtracting the old projection in each
class avoids counting any ordinary output twice.

## Exclusions

The [signed inputs](../../../src/topology_by_example/reuse_evidence.py)
bind 90 named values, 57 negative existence answers and nine implications
to exact targets in the catalogue checker. This adds the facts to the
profile calculations and study replay. The original space pages and
solution awards are unchanged. Only the checker imports solution modules.

The [profile solver](../../../src/topology_by_example/profile_clauses.py)
also derives disjunctions by cases on CH and checks all 23 operator queries
against the original theory. Each of the [54 disjunctions](upper.tsv)
is implied. Two already follow at the comparison revision, the quotient
queries numbered 18 and 19. Pricing the other 52 in the recorded order
removes 36,317,021,603,487,539 ZFC assignments and 9,164,235,428,555,519
from the conditional intersection. The KC implication accounts for
25,087,044,449,195,088 of the former in that order.

The [finite-space rules](../../../src/topology_by_example/finite_profiles.py)
use both finiteness and T₀. The 83 disjunctions become 84 clauses after
substituting nonempty and subsingleton for the singleton bit. The 23- and
32-coordinate projections have 230 and 2,260 candidates. On all properties
the finite T₀ count goes from 11,058 to 9,160 after the 54 disjunctions,
then to 4,524. Thus only another 4,636 exclusions accrue to each upper count.
These are counts of possible extensions. We have no witness assertion
for each of the 4,524. SAT checked the equivalence in both directions
between the integrated theory and the original plus the reviewed
disjunctions and the finite clauses.

The projected conditional counter now eliminates pure auxiliary literals
separately in each context. A guard can invalidate an earlier pure choice
and the later eliminations that depend on it. A regression case previously
gave twice the correct count. All 37 guarded clauses survived either
simplification on the main projection here. The all-property and small-study
counts use separate paths.

## Study changes

| Study | Candidates before → after | Unconditional before → after | Conditional only after |
| --- | ---: | ---: | ---: |
| Compact Hausdorff | 598 → 598 | 179 → 182 | 256 |
| Homeomorphism groups | 3,044 → 3,044 | 466 → 479 | 0 |
| Lipham | 687 → 683 | 64 → 64 | 4 |
| Other properties | 5,226 → 5,226 | 3,171 → 3,218 | 51 |
| Polish | 2,511 → 2,498 | 516 → 524 | 0 |

The 71 additions comprise 46 named examples and 25 recipes. This includes
the pseudo-arc and the product of the right-order reals with the discrete
reals. The three Compact Hausdorff additions were already known conditionally.
The remaining five sparse studies keep their candidate and unconditional counts.
The profile DAG now replays the guarded recipes separately, removes overlap
with its actual unconditional closure, and separates two-sided independence.
The table records selected recipes at `ecad5720a`, before closure.

Volume 2 proves ten more construction results relative to its original
179 examples. All three additions to the Compact Hausdorff inventory
overlap those ten. The [study counter](../../../src/topology_by_example/compact_profiles.py)
now uses the union, giving 189 unconditional words and 249 further
conditional words before closure. It first
checks the twelve starting examples and the compatibility condition on all
598 candidates. Only the named spaces can enter the global sum calculation
through these three additional recipes. The volume keeps the ten constructions
together so their numbering stays stable.

## Reproduction

Use the [verification commands](../../../docs/verification.md) and the
non-writing form of the snapshot job. Keep the 3.13 environment separate
from the default development environment.

```sh
UV_PROJECT_ENVIRONMENT=work/snapshot-env uv run --locked --no-dev --python 3.13 --with pyganak \
  python tools/scoring.py snapshot --id reuse-check --label "Profile reuse"
```

The selection command in the [sparse study guide](../../../docs/agents/sparse-studies.md)
checks the whole destination inventory before writing. The automatic snapshot
records the winning projection. The counts are external computations using
Lean-checked inputs. The C++20 and portable CNF counts have exhaustive small
tests, including the empty target and the required marker. The native path
also has word-boundary, large-table and overflow tests.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
