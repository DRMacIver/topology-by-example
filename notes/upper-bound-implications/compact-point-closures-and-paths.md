# Compact point closures and paths in the profile bounds

Four uncounted properties and the implications below cut the ZFC upper
bound by **10,369,185,813,564,896** profiles (1.36380%) and the
consistency upper bound by **3,647,153,689,191,964** (1.34307%).
More than half of both reductions comes from applying one argument
to countably many relations in a fundamental group.

The base comparison uses the 273 counted properties at `219e5b88c6`.
Except where the 130 main properties are specified, the upper bounds
are exact counts of complete assignments on these 273 properties.
A surviving assignment may still have no topological example.

The original ten implications on their own achieve 6.06% of the ZFC cut
and 7.91% of the consistency cut. [Six more](#a-smaller-set-of-implications)
bring those shares to 65.36% and 62.75%. To test the effect of
[sharing the three variables](#does-sharing-the-variables-matter),
I gave the original ten their own copies, keeping every implication.
This gives back 60.63% and 56.73% of the profiles excluded by the
full changes.

The final catalogue has 148 added implication pages and 15 promoted
from general results. Of these 163 implications, 152 mention at least one
of the four properties. The other 11 state direct consequences.
Some statements also follow from others. For instance,
[paracompact spaces](../../content/theorems/paracompact-point-closures-compact.md)
have compact point closures by a direct proof, or because they are
countably metacompact and meta-Lindelöf.

The extraction adds a further 305 distinct clauses. SAT verified
that the base and the 163 implications already imply all of them.
The clauses under additional set-theoretic hypotheses are unchanged.

## What the SAT variables mean

* [Compact point closures](../../content/properties/compact-point-closures.md)
  ($C$) means that every singleton has compact closure.
* [Local homotopy of parallel paths](../../content/properties/local-path-homotopy.md)
  ($L$) gives each point an open neighbourhood in which paths with the
  same endpoints are homotopic relative to those endpoints in the ambient
  space. The endpoints can be anywhere in that neighbourhood.
* [Partial lifts](../../content/properties/partial-lifts.md) ($P$) let us lift
  each finite multiplication table in a fundamental group $G$ through
  the canonical map from the free group on the set $G$. This is
  [equivalent to local freeness](../../content/theorems/partial-lifts-locally-free.md).
* [Countable separation at closed points of the Kolmogorov quotient](../../content/properties/countable-closed-point-separation.md)
  ($E$) separates a closed point of the quotient from a countable closed
  discrete set missing it by disjoint open neighbourhoods.

All four are uncounted. In each axiom context a counted profile survives if it has
at least one extension to the uncounted properties. The consistency count
intersects the surviving sets **after** projection. The extensions can
differ between contexts. This prevents incompatible extra axioms from
ruling out a profile by imposing different values on an auxiliary property.

## The ten implications in isolation

These ten implications remove **628,435,090,783,500**
ZFC profiles (0.08265%) and **288,608,222,289,022** consistency profiles
(0.10628%). They use only $C,L,P$.

Three give $C$ in finite dimension, three give $L$, and the last four
connect them to the counted conclusions.

| Hypotheses | Conclusion |
| --- | --- |
| Finite dimension and the fixed-point property | [$C$](../../content/theorems/finite-dimension-fixed-point-closures.md) |
| Finite dimension, finitely many orbits and a torsion homeomorphism group | [$C$](../../content/theorems/finite-dimension-orbit-point-closures.md) |
| Finite dimension, finitely many orbits, $T_D$ and monotone convergence | [$C$](../../content/theorems/finite-dimension-locally-closed-orbit-point-closures.md) |
| Semilocal contractibility | [$L$](../../content/theorems/semilocally-contractible-local-path-homotopy.md) |
| Weak local simple connectivity | [$L$](../../content/theorems/weakly-locally-simply-connected-local-path-homotopy.md) |
| Local path connectedness and semilocal simple connectivity | [$L$](../../content/theorems/locally-path-connected-semilocal-path-homotopy.md) |
| $C$, $L$ and dimension at most one | [$P$](../../content/theorems/order-two-partial-lifts-compact-point-closures.md) |
| $P$ | [Torsion-free fundamental groups](../../content/theorems/partial-lifts-torsion-free-fundamental-group.md) |
| $P$ and asphericity | [Torsion-free integral homology](../../content/theorems/partial-lifts-torsion-free-homology.md) |
| $P$, finitely generated fundamental groups and trivial first homology | [Finite fundamental groups](../../content/theorems/partial-lifts-finite-fundamental-group.md) |

For example, a semilocally contractible space of dimension at most one
with the fixed-point property must have torsion-free fundamental groups.
In the projected theory the three choices for each of $C$ and $L$ feed
three conclusions through $P$. All 27 combinations give additional
constraints on the counted coordinates. I checked each combination
by asking SAT for a profile consistent with the base and the other 26
constraints but violating this one. Every check succeeded for both
bounds.

### Why the basepoint matters

The [antipodal sequence space with a cocountable point](../../content/spaces/antipodal-sequences-with-cocountable-point/index.md)
is [semilocally simply connected](../../content/spaces/antipodal-sequences-with-cocountable-point/semilocally-simply-connected.md).
Each original point has a contractible neighbourhood, and a loop
based at the new point must be constant. The space is
[$T_1$](../../content/spaces/antipodal-sequences-with-cocountable-point/t1.md),
so $C$ holds. It has [dimension at most one](../../content/spaces/antipodal-sequences-with-cocountable-point/dim-at-most-one.md)
and [torsion in the fundamental group](../../content/spaces/antipodal-sequences-with-cocountable-point/torsion-free-fundamental-group.md)
of the original component. Thus $P$ and $L$ both fail. Replacing $L$ by
semilocal simple connectivity in the seventh implication would rule
out this example.

## Exact counts

The rows are cumulative and include the empty space. The ten-implication
row adds just the three property pages and ten implications above to the
base. The remaining rows use the full contents of the indicated revisions.

| Catalogue | ZFC upper bound | Consistency upper bound |
| --- | ---: | ---: |
| Starting point `219e5b88c6` | 760,316,667,967,423,625 | 271,552,703,807,655,509 |
| Ten implications only | 759,688,232,876,640,125 | 271,264,095,585,366,487 |
| Further consequences for separation, homology and H-spaces `983478b8af` | 757,889,109,469,111,187 | 270,592,984,451,824,066 |
| Circle and rank criteria `d120405d71` | 756,504,989,053,787,824 | 270,113,948,689,275,838 |
| Separation in the quotient `015edb353a` | 756,494,656,020,710,488 | 270,109,981,058,789,022 |
| Further separation and retractions `b75d042fd2` | 756,456,386,633,934,371 | 270,096,624,387,307,174 |
| Countable metacompactness with meta-Lindelöfness `459091f1df` | 752,266,374,288,177,898 | 268,676,367,338,675,073 |
| Compact point closures with meta-Lindelöfness `84a10e124c` | 750,735,510,704,722,545 | 268,247,643,298,409,036 |
| Locally relatively compact case `4881eacc31` | 750,477,866,967,031,979 | 268,146,835,948,789,242 |
| Closed classes without a dimension bound `71c4f0c245` | 750,067,629,370,879,769 | 267,982,304,571,518,537 |
| Quotient transfers and focal points `30997a0ebd` | 749,964,210,751,494,361 | 267,917,096,513,219,385 |
| Normality and compact point closures `fe627af4e1` | 749,947,482,153,858,729 | 267,905,550,118,463,545 |

The [example above](#why-the-basepoint-matters) at `57110493ee`
leaves the SAT theory unchanged. In the final step three new theorems
add one constraint after projection, the same for both bounds.
A normal space with finitely many orbits, torsion homeomorphism group
and a σ-locally finite network must be subparacompact. Indeed normality
gives $E$, the orbit and group hypotheses then
[give $C$](../../content/theorems/closed-point-separation-closures-torsion.md),
and the [network argument](../../content/theorems/normal-compact-point-closures-network.md)
applies.

### The effect of factoring through $E$

Introducing $E$ cut the number of changed implication pages at that
stage from 209 to 122. The revision replaced 123 implication pages
with 36. Seven of the 36 give $E$ and the other 29 use it.

Two families alone accounted for 110 of the pages we could replace.
Each of five separation hypotheses had ten consequences in dimension
at most one and twelve in the presence of a countable dispersion set. For example, [normality](../../content/theorems/normal-countable-closed-point-separation.md)
and [regularity](../../content/theorems/regular-countable-closed-point-separation.md)
each supply $E$. With $C$ and dimension at most one, either now gives
[asphericity](../../content/theorems/closed-point-separation-one-aspherical.md)
and [torsion-free fundamental groups](../../content/theorems/closed-point-separation-one-torsion-free.md)
through the same pair of implications.

For both bounds, SAT verified that the projected theory at `015edb353a`
implies the one at `d120405d71`. That revision also proves some
stronger statements. Their increased scope removes another
10,333,033,077,336 ZFC and 3,967,630,486,816 consistency profiles. Replacing a family of
implications by a logically equivalent factorisation alone would leave
both bounds unchanged.

## Why countably many relations help

Partial lifts can make independent choices for different finite tables.
For instance, the additive group of rational numbers is locally free
because each finitely generated subgroup is cyclic. The whole group
is countable, divisible and nontrivial, so it cannot be free.

The [countable subgroup theorem](../../content/theorems/order-two-compact-closures-subgroups.md)
uses $L$ and dimension at most one. It applies when $X$ is meta-Lindelöf
with $C$, or when $X$ is locally relatively compact. For a countable
subgroup choose one loop for each element and one square witnessing
each product. The hard step is to refine the path neighbourhoods with
multiplicity at most two on **all** these squares at once. Successive
finite refinements stabilise on earlier compact tests. This gives a
single homomorphism lifting the subgroup into a free group.

In particular, [a finite first Betti number](../../content/theorems/countable-subgroups-finite-betti.md)
then forces finite generation of every fundamental group. The proof
[chooses a countable subgroup](../../content/theorems/countable-subgroups-finite-generation.md)
whose abelianisation injects into that of the ambient group, so large
rank cannot disappear on passage to first homology. The catalogue can
use finite generation of homology or the Euler characteristic hypothesis.
Abelian fundamental groups and trivial first homology give two further
applications.

The two steps from `b75d042fd2` through `84a10e124c` remove
5,720,875,929,211,826 ZFC profiles and 1,848,981,088,898,138 consistency
profiles. The locally relatively compact case removes another
257,643,737,690,566 and 100,807,349,619,794 respectively. Together
these account for 57.66% and 53.46% of the total reductions, measured
in the order shown.

### A smaller set of implications

The countable subgroup argument also explains why some useful
implications look ineffective when tested one at a time. Consider
two more sufficient conditions for $C$.

* [Countable metacompactness together with meta-Lindelöfness](../../content/theorems/meta-lindelof-countably-metacompact-point-closures.md).
* [Finite dimension together with the D-space property of van Douwen](../../content/theorems/finite-dimension-van-douwen-point-closures.md).

Take the four applications of the subgroup theorem under the same
hypotheses $C$, $L$, dimension at most one and meta-Lindelöfness.
Each of [finitely generated homology](../../content/theorems/order-two-countable-homology-parallel-paths.md),
[Euler characteristic zero](../../content/theorems/order-two-countable-euler-parallel-paths.md)
and [abelian fundamental groups](../../content/theorems/order-two-countable-abelian-parallel-paths.md)
gives finitely generated fundamental groups. [Trivial first homology](../../content/theorems/order-two-countable-trivial-parallel-paths.md)
gives finite fundamental groups.

Here each row starts again at `219e5b88c6` and adds only the stated
implications. The numbers are **reductions** from the starting bounds.

| Implications used | ZFC profiles removed | Consistency profiles removed |
| --- | ---: | ---: |
| Original ten | 628,435,090,783,500 | 288,608,222,289,022 |
| Ten and the two sources of $C$ | 628,435,090,783,500 | 288,608,222,289,022 |
| Ten and the four applications | 2,710,298,317,867,428 | 927,072,826,786,941 |
| Ten and all six | 6,776,864,285,325,266 | 2,288,470,637,949,469 |
| Three sources of $L$, two extra sources of $C$ and four applications | 5,985,225,581,570,708 | 1,940,814,561,779,315 |

SAT confirms that the first two rows are equivalent after projection.
In the presence of the four applications, the same two sources of $C$
remove another 4,066,565,967,457,838 ZFC profiles and
1,361,397,811,162,528 consistency profiles.

The last row needs only $C$ and $L$. Nine implications account for
57.72% and 53.21% of the full reductions in isolation. The main
mathematical cost lies in making the refinements work simultaneously
on countably many tests. As a measure of the work, I checked
the claims and property invariance proofs using just the modules
declaring them and their imports. Relative to `219e5b88c6`, the ten
use two new Lean modules (138 lines). The sixteen use thirteen
(1,541 lines). This counts whole files, including results shared
with other arguments.

## The role of the quotient

With $E$, each point has at most one closed specialisation in the quotient.
If each point has one, the [whole closure of a point](../../content/theorems/separated-closed-classes-compact-point-closures.md)
specialises to that same closed point. A single member of an open cover
then suffices. This proves $C$ under a range of hypotheses without any
dimension bound.

When $C$ and $E$ hold, the map sending a point to this closed specialisation
is [continuous along paths](../../content/theorems/closed-specialisations-countable-discrete.md).
The closed points form a Hausdorff subspace of the quotient. If $X$
contains no Cantor copy, a path in that subspace must be constant, giving a
[focal point in each path component](../../content/theorems/no-cantor-closed-point-components.md).
In particular every path component is contractible. The deduction of a
focal point for the whole space needs both path connectedness and
nonemptiness.

## What survives projection?

The four properties provide a compact way to state many constraints.
For the 273 counted properties I found **953 clauses** that, together
with the starting ZFC theory on those properties, give exactly the
final projected ZFC theory. For the consistency bound the corresponding
number is **949**. In each case dropping any one of these clauses admits
an extra assignment. Other equivalent descriptions may be shorter.

In the nine-implication comparison, all $2\times3\times4=24$ choices
of hypotheses for $C$, hypotheses for $L$ and application of the
subgroup theorem give independent constraints relative to the base.
For the sixteen implications there are $5\times3\times(4+3)=105$
choices, including the three conclusions through $P$. The base
already implies 18 of them. Each of the remaining 87 is independent
of the others over the base, for both bounds.

## The 130 main properties

The smaller grid keeps only the main properties. For consistency,
project each context directly to these 130 properties before
intersecting. This allows different completions on the other 143
counted properties in different contexts.

| Implications added to the base | ZFC upper bound | Consistency upper bound |
| --- | ---: | ---: |
| None | 19,419,475,477,349 | 16,224,562,335,495 |
| Original ten | 19,419,475,477,349 | 16,224,562,335,495 |
| Ten and the four applications | 19,419,475,477,349 | 16,224,562,335,495 |
| Ten and all six | 19,269,257,305,395 | 16,087,004,679,927 |
| Nine using only $C$ and $L$ | 19,269,257,305,395 | 16,087,004,679,927 |
| All at `fe627af4e1` | 19,165,796,615,467 | 16,013,308,144,638 |

The ten exclude combinations involving secondary properties, yet
every old main profile still has a completion. SAT confirmed the
equivalences between the rows with equal counts in this table.
The full set removes 253,678,861,882 ZFC profiles (1.30631%) and
211,254,190,857 consistency profiles (1.30206%).

For example, consider a semilocally contractible, $\sigma$-compact
$T_1$ space of dimension at most one with trivial first homology.
It has $L$ by semilocal contractibility and $C$ because points are
closed. It is [Lindelöf](../../content/theorems/sigma-compact-implies-lindelof.md),
so a countable subcover witnesses meta-Lindelöfness. Thus it has
[finite fundamental groups](../../content/theorems/order-two-countable-trivial-parallel-paths.md).
The starting SAT theory allowed main profiles violating this implication
under both bounds.

## Adjustment for pending profiles

The scorer also discounts unwitnessed [pending profiles](../../docs/rows-query-engine.md#pending-rows)
whose existence is equivalent to the existence of at least one of
their $T_0$ alternatives. The adjusted counts bound the number of
profiles to consider independently, including witnessed profiles.
A pending profile and its $T_0$ quotient can both occur, so the raw
counts above answer the question about possible profiles.

| 130 properties | Adjusted ZFC upper bound | Adjusted consistency upper bound |
| --- | ---: | ---: |
| Starting point | 18,847,755,305,795 | 15,767,227,718,790 |
| All at `fe627af4e1` | 18,604,995,240,948 | 15,562,645,876,194 |

The final adjustment subtracts 560,801,374,519 and 450,662,268,444
respectively. The [search](../../src/topology_by_example/pending.py)
certifies whole sets of profiles at once and can miss reductions.

On the 273-property grid this adjustment is **zero for both bounds**,
as at the starting point. The pending cubes cover 2,021,976,883 ZFC
profiles and 991,635,953 consistency profiles. On this grid the scorer
has no list of witnesses known to lie outside the cubes. It reserves
up to the whole lower bound for possible overlap. The unmarked
[finite sums](../../src/topology_by_example/finite_sums.py) alone
certify at least 405,397,713,566 distinct profiles in ZFC, so the
[scorer](../../src/topology_by_example/scoring.py) can deduct nothing.
This calculation needs only that one contribution to the lower bound.

## Does sharing the variables matter?

Start with the other 153 implications. Add the original ten using
private copies of $C,L,P$. This enforces [all 27 consequences](#the-ten-implications-in-isolation)
while allowing the two groups of statements to use different values
for these three properties. Finally identify the copies with the
variables used in the 153. Within each axiom context the two groups
still agree on every other property, including the 143 secondary
counted properties projected out of the main grid.

| Counted properties | Implications added to the base | ZFC upper bound | Consistency upper bound |
| ---: | --- | ---: | ---: |
| 273 | Other 153 | 756,781,889,001,295,227 | 270,217,331,716,513,679 |
| 273 | Add the ten with private copies | 756,234,024,715,799,698 | 269,974,423,506,468,496 |
| 273 | Share $C,L,P$ | 749,947,482,153,858,729 | 267,905,550,118,463,545 |
| 130 | Other 153 | 19,388,733,337,391 | 16,201,695,311,360 |
| 130 | Add the ten with private copies | 19,388,733,337,391 | 16,201,695,311,360 |
| 130 | Share $C,L,P$ | 19,165,796,615,467 | 16,013,308,144,638 |

On 273 properties the ten with private copies remove 547,864,285,495,529
ZFC profiles and 242,908,210,045,183 consistency profiles. Requiring
agreement removes another **6,286,542,561,940,969** and **2,068,873,388,004,951**,
respectively, or **60.63%** and **56.73%** of the total reductions.
These profiles admit each group of statements separately.

On the main grid the ten with private copies have no effect. Sharing
the variables removes 222,936,721,924 and 188,387,166,722 profiles.
That is **87.88%** and **89.18%** of the total reductions on this grid.
This comparison measures interaction between the two groups. One could
express the same constraints by eliminating the shared variables and
keeping all the resulting consequences.

## How many implications are needed?

Consider adding a subset of the 163 statements to the starting
theory, with all four variables available. Require exactly the final
set of surviving profiles. The following minima are among these
statements, with no substitutions by different theorems. They concern
raw SAT bounds. Other conclusions about the uncounted properties may
be lost.

| Counted properties | Bound | Individually necessary | Minimum sufficient |
| ---: | --- | ---: | ---: |
| 273 | ZFC | 116 | 118 |
| 273 | Consistency | 114 | 116 |
| 130 | ZFC | 59 | 61 |
| 130 | Consistency | 59 | 61 |

For 273 properties, the 114 are contained in the 116. The two
needed only for ZFC are the $k$-Menger results on
[$\sigma$-compactness](../../content/theorems/compact-point-closures-k-menger-sigma-compact.md)
and [weak local compactness](../../content/theorems/compact-point-closures-k-menger-weak-local.md).
Each bound also needs at least one member of each of two disjoint
pairs.

* With $C$, $E$ and a countable dispersion set, deduce $P$ from
  [Euler characteristic zero](../../content/theorems/closed-point-separation-dispersion-euler-partial-lifts.md)
  or from [finitely generated homology](../../content/theorems/closed-point-separation-dispersion-fg-homology-partial-lifts.md).
* For a pseudonormal space, deduce $E$ from
  [local countability](../../content/theorems/pseudonormal-locally-countable-countable-closed-point-separation.md)
  or from [countability of compact subsets](../../content/theorems/pseudonormal-small-compacts-quotient-separation.md).

All four choices work. Thus there are four minimum sets of 118
statements preserving both bounds. All sixteen statements from the
[smaller comparison](#a-smaller-set-of-implications) are among the
114 individually necessary ones. On the main grid, eight of the
original ten are individually necessary for each final bound, even
though together they had no effect on that grid in isolation.

The [replay script](path_implications.py) checks this by SAT. For each
statement it removes that statement alone and searches for an assignment
which survives the remaining rules but violates some clause of the final
projection. A witness proves necessity. It repeats the test removing
both members of each pair together. Finally it checks sufficiency by
retaining just the necessary statements and one member of each pair,
testing all four choices. It uses the same argument with different
pairs for the main grid.

## How much depends on each property?

I removed every clause mentioning the indicated variables from the
extracted theory at `fe627af4e1`, then projected and counted again.
The figures give the **increase** in each bound when those clauses
are omitted.

| Omitted | Clauses removed | ZFC profiles restored | Consistency profiles restored |
| --- | ---: | ---: | ---: |
| $C$ | 169 | 9,724,263,276,400,727 | 3,405,954,793,121,449 |
| $L$ | 112 | 6,825,577,568,750,538 | 2,310,581,222,737,291 |
| $P$ | 99 | 451,756,899,643,756 | 211,786,399,724,198 |
| $E$ | 139 | 1,602,514,075,963,191 | 656,125,352,788,818 |
| All four | 457 | 10,138,574,592,183,667 | 3,592,688,221,976,501 |

Most of the improvement relies on $C$ (93.78% in ZFC and 93.39% for
consistency) and $L$ (65.83% and 63.35%). The smaller effect of
removing $P$ (4.36% and 5.81%) reflects, in part, the countable
subgroup argument. It can give finite generation directly.

These changes overlap. Removing $C$ or removing $L$, for example,
both remove $C\land L\land(\dim X\leq 1)\Rightarrow P$. The row
for $E$ removes the implications now expressed through $E$. It does
not put back the earlier special cases. To see the effect of the
factorisation itself, compare the revisions before and after its
introduction in the [cumulative table](#exact-counts).

The last row retains all the original clauses and the 11 new direct
consequences. By themselves they exclude 230,611,221,381,229 ZFC
profiles and 54,465,467,215,463 consistency profiles. Thus 97.78%
and 98.51% of the improvements depend on the rules involving the
four properties in this presentation of the theory.

## Reproducing the comparison

For each row I either counted directly or counted the profiles that
failed the new conditions. In the latter case I checked by SAT that
the new projected theory implies the previous one, then subtracted
the count of profiles satisfying the old theory and violating at
least one new constraint. I checked that the pieces used for each
count are disjoint and cover every satisfying assignment.
The repository’s scoring command independently reproduced both final bounds.

For a direct count, use a separate checkout at each revision.
From the repository root run

```sh
uv run --locked --no-dev --python 3.13 --with pyganak==2.11.0 \
  python tools/scoring.py snapshot-part --part all-counts --out-dir /tmp/path-counts
```

Read `result.bounds.u_zfc` and `result.bounds.u_cons` from
`/tmp/path-counts/all-counts.json` before the next run. The starting
counts also appear in the [bounds history](../../data/bounds-history/snapshots.yaml)
at `2027-01-01-0407-6d8e20fac`. The relevant inputs are unchanged at
`219e5b88c6`. To count the 130 main properties, repeat the command
with `--part main` and read `result.u_zfc` and `result.u_cons` in
`main.json`. For the adjusted counts read `result.u_zfc_reduced`
and `result.u_cons_reduced` in that same file.

For the 273-property adjustment, repeat with `--part all-pending`
and `--part all-sums-zfc`. Subtract `result.outside_zfc` and
`result.outside_cons` in `all-pending.json` from the corresponding
raw bounds. Compare the differences with `result.counts["zfc:0"]`
in `all-sums-zfc.json`. Here `result.witnessed_outside` is zero.

The [replay script](path_implications.py) verifies the minima and
counts the effects of [small subsets](#a-smaller-set-of-implications)
and of [sharing the variables](#does-sharing-the-variables-matter).
Use separate checkouts at `219e5b88c6` and `fe627af4e1`. Extract the
starting theory in its own checkout. Loading another directory with
`load_content(path)` skips some checked clauses when extracting
the SAT theory. From the checkout containing this note run

```sh
script="$PWD/notes/upper-bound-implications/path_implications.py"
baseline="$(mktemp -d)/base.json"
uv run --directory /path/to/before --locked --python 3.13 \
  python "$script" --export "$baseline"
uv run --directory /path/to/after --locked --python 3.13 --with pyganak==2.11.0 \
  python "$script" "$baseline" --list --small --sharing
```

The `--small` option prints reductions from the base, including the
original ten in isolation. The `--sharing` option prints the two
successive reductions when adding the ten with private copies and
then identifying the variables. Omit both flags to skip the counts.

For the minimum tests each context gets a separate extension of
the counted profile. For counting, the script projects with an
indicator for each context, then takes the unguarded clauses for ZFC
and all clauses active in at least one context for consistency.

To check the ten independently, start from `219e5b88c6`. Take the three property
pages $C,L,P$ and the ten linked theorem pages from `aa3f33154b`,
including replacements of existing pages. Leave the rest of the
catalogue at the base. The whole commit includes further implications.
SAT also confirmed that the base plus the ten statements alone implies
all 199 other clauses added by the extractor for this comparison.

For the [smaller comparisons](#a-smaller-set-of-implications), take
the extra statements linked there from `fe627af4e1`. One can impose
them directly on the starting theory. For each application substitute
one of the listed sufficient conditions for $C$ and one for $L$,
retaining the other hypotheses. For the comparisons that include the
original ten, do the same for the three conclusions through $P$
using all the selected sources. These substitutions are
exact because the starting theory does not use $C,L,P$ and we may set
each auxiliary property false unless the selected rules force it.

To check the [clause counts](#what-survives-projection), use
`project_zfc` in [`sat_projection.py`](../../src/topology_by_example/sat_projection.py)
on the sorted counted properties. For consistency, start with this
projection of the unconditional theory, then include the projections
for the 31 contexts returned by `_strongest_contexts` in
[`profile_dag.py`](../../src/topology_by_example/profile_dag.py).
If the extra clauses use only counted properties, append them directly.
Otherwise add them to the unconditional theory before projecting.
Take the union of the clause sets and apply `_trim` and `_minimize`.
For each bound discard clauses already implied by its projected
starting theory. This left 956 and 952 clauses respectively.
Test each clause by asking whether its negation is compatible with
the base and all the other retained clauses. Three clauses in each
list were redundant. I checked that removing the three together gave
the same theory, and that every other clause had a witness to its
necessity.

To reproduce the last table, use the same Python environment on
`fe627af4e1`. Save this as a script and run it from the root. All
the clauses involving these four properties are unconditional.

```python
from dataclasses import replace

from topology_by_example.content import load_content
from topology_by_example.profile_dag import extract_theory_cnf

def main():
    content = load_content()
    target = sorted(content.counted_properties)
    theory = extract_theory_cnf(content)
    labels = dict(C="compact-point-closures", L="local-path-homotopy",
                  P="partial-lifts", E="countable-closed-point-separation")
    for row in ("C", "L", "P", "E", "CLPE"):
        omit = {theory.var[labels[key]] for key in row}
        clauses = tuple(c for c in theory.zfc_clauses if omit.isdisjoint(map(abs, c)))
        test = replace(theory, zfc_clauses=clauses)
        print(row, test.count_zfc(target)[0], test.count_all_conditional_union(target)[0])

if __name__ == "__main__":
    main()
```

Subtract the final bounds in the cumulative table from these counts.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
