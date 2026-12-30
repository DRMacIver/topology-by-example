# How much can local generic points add to CoreCube?

**Keep the construction for its control over homeomorphisms. For a one-bit
improvement, change the base.** Even with unrestricted spaces attached at
arbitrary points of the original time grid, the entire family fits inside
25,294,220,640 candidate profiles. Counting all of those as fresh witnesses
would give at most 0.04673 bits. The target on this snapshot is 768,696,243,923.
This calculation makes no assumption about which attachment laws we can prove.

There are three separate tests below.

* [The geometry](#what-survives-on-the-grid) bounds the direct outputs on all
  counted properties, including a version with variable time fibres.
* [The proposed transfer laws](#how-much-information-can-the-attachments-carry)
  measure what a fixed supply of partial descriptions could contribute, even
  if every proposed law worked. This test also makes sense away from the grid.
* [Ordinary sums](#putting-the-result-back-into-ordinary-sums) allow the grid
  to be a summand in the current counting method. The upper estimate for
  the original grid rises to **0.54517 bits** (rounded) when we include
  these sums, four connected images, both Euler signs for every correction
  and all $T_0$ generic examples. This estimate depends on the method and
  the other available summands.

The tables concern the 273 properties in snapshot
`2026-12-30-1326-a520aa4e7` at `adcabeeff4`. The
[repeat calculation](#repeat-calculation) uses a later snapshot.
These experiments do not change the bounds.
The structural restrictions are theorems in Lean. The counts are external
calculations using those restrictions and the snapshot theory. They are
upper estimates for specified sources of witnesses. They exclude no profile
from the universe of all spaces.

## What a bit costs

The two effective lower counts are $Z=737{,}989{,}303{,}587$ and
$C=801{,}360{,}427{,}743$. Holding the upper counts fixed, adding $a$
unconditional and $b$ consistent profiles buys at most

$$
\frac12\log_2\big((1+a/Z)(1+b/C)\big).
$$

In particular the first integer $n$ with $(Z+n)(C+n)\ge 4ZC$ is
768,696,243,923. In most tests we give every candidate to **both** lower
counts. We charge nothing for collisions with known examples or for profiles
which pass the logical tests but have no witness.

A family can distinguish partial descriptions on different properties for
different pairs. Choose a completion of each description. Two that already
disagree cannot acquire the same completion. Thus it suffices to count complete
profiles compatible with the restrictions and the recorded ZFC implications,
projecting away uncounted properties. For consistent descriptions each may
use its own context. For unconditional descriptions one can additionally
require the whole family to survive in any *one* fixed consistent context.

## The operation

Given a continuous map $f:W\to B$, put the following topology on $B\sqcup W$.
An open set has open traces $U\subseteq B$ and $V\subseteq W$ with
$f[V]\subseteq U$. Each $w$ belongs to the closure of the singleton
$\{f(w)\}$. When $f$ is constant this is exactly the local generic point
condition at the chosen site. Taking $W$ to be a sum and $f$ constant on
each piece allows different sites. The old part is open and dense, the new
part is closed, and the construction preserves $T_0$. See
[LocalAttachment](../../lean/TopologyByExample/Theorems/LocalAttachment.lean).

For [CoreCube](../deferred-proofs/core-cube.md), start with the bare space of the base and
its labelled rows. The [site extension](../../lean/TopologyByExample/Theorems/CoreCube/SiteExtension.lean)
allows any open embedding $i$ of this space with a continuous retraction
$r$ such that $x\in\overline{\{i(r(x))\}}$. The added points must project
to the base, away from the spines and leaves. On each Lindelöf subset,
its added points must project to only countably many sites.
[Attaching a disjoint family](../../lean/TopologyByExample/Theorems/CoreCube/SiteConstruction.lean)
always qualifies. Intersect the Lindelöf set with the closed new part and
cover the result by its summands. The number of summands and sites can be
arbitrary. A site can be unmarked and several summands can use the same site.

Sending every added point to its site at every positive time gives a
homotopy that stays in each open set containing its starting point. The
[retraction](../../lean/TopologyByExample/Theorems/CoreCube/SiteRetraction.lean)
all the way onto the base preserves the homotopy type. The meagreness,
Baire and cozero complementation tests also reduce to that base. A
[contractible neighbourhood](../../lean/TopologyByExample/Theorems/CoreCube/SiteLocal.lean)
can be obtained by intersecting the given open set with the inverse
image of a smaller contractible neighbourhood in the bare space. This
explains why even very badly behaved summands cannot vary local
contractibility on the original grid.

## What survives on the grid

The [joint restrictions](../../lean/TopologyByExample/Theorems/CoreCube/Restrictions.lean)
give 24 fixed signs and nine implications, also for non-$T_0$ spaces.
The [original grid theorem](../../lean/TopologyByExample/Theorems/CoreCube/GridRestrictions.lean)
covers a countable path connected Alexandrov vertex space, the two row
cutoff rules, and arbitrary attachments. Its final statement specializes
to the actual two-attachment design with all four base parameters.
Neither attachment needs to be rigid.

The [larger family](../../lean/TopologyByExample/Theorems/CoreCube/TimeRestrictions.lean)
allows a second countable vertex space and a second countable Hausdorff
space $Z$ of auxiliary coordinates. At time $t$ retain any subset
$E_t\subseteq Z$ containing a common root. After time three retain just the
root. Require the enlarged base, as a subspace of the product, to be path
connected. This includes changes at zero. At the common root, keep all
rational-time points over one distinguished first vertex coordinate,
including every available grid position and both tags when present.
All the original marks below time one must remain active. The
[marking conditions](../../lean/TopologyByExample/Theorems/CoreCube/RowPattern.lean)
allow further countably many marks. Marks carry distinct labels on the rows.

Four constraints explain much of the loss.

1. **A homeomorphism fixes a tail of leaves.** A continuous real function
   agrees at each added point and its site. On the added part of a Lindelöf
   set it has only countably many values. Apply this to the image of the
   base under a homeomorphism, using time composed with projection and
   the inverse homeomorphism. The closure of the active marks sees an
   interval of times. Some point of that closure must go into the old
   open part, so some active mark does too. Whole late rows there map
   into the old part. Their distinct branching heights force the
   [corresponding leaves to be fixed](../../lean/TopologyByExample/Theorems/CoreCube/SiteSymmetry.lean).
   The continuous fixed point property fails by a shift on a spine.
2. **The convergence choices interact.** Infinitely many active marks are
   present in every neighbourhood of one base point. With pointwise
   cutoffs one can omit any finite number of initial rows independently
   at each of these marks. A diagonal through the resulting
   fan obstructs $\alpha_4$ and countable fan tightness. An accumulation
   point at an unmarked time gives the radial obstruction. Each of these
   three [positive tests](../../lean/TopologyByExample/Theorems/CoreCube/Convergence.lean)
   therefore implies countable $\pi$-character.
3. **Category and cuts share a parameter.** The space is of second category
   precisely when there is a final interval with one vertex at each time.
   A cut requires that interval. When there are only countably many sites
   we can cut it at a time outside their image. This gives the
   [converse](../../lean/TopologyByExample/Theorems/CoreCube/SiteCuts.lean)
   in particular for a Lindelöf space. The initial open part always
   prevents the Baire property.
4. **The same interval obstructs both injective path tests.** The image
   of a path sees only countably many added sites. An excursion from a
   marked leaf along the interval and back would repeat a point at an
   intermediate time. In the meagre case, cozero complementation together
   with local path connectedness suffices for both tests. With the
   original time axis and countable Alexandrov vertex, each injective
   path test is equivalent to meagreness together with cozero
   complementation.

The following counts grant all unknown signs subject to the indicated
restrictions. In particular they grant every possible way of changing the
homeomorphism group consistent with these tests.

| Direct outputs | Candidate profiles | Upper estimate in bits (rounded) |
|---|---:|---:|
| Original grid, countably many sites, $T_0$ | 12,635,046,208 | 0.02353 |
| Original grid, arbitrary sites, $T_0$ | 12,988,154,976 | 0.02418 |
| Original grid, arbitrary sites, either sign of $T_0$ | 25,294,220,640 | 0.04673 |
| Enlarged grid, $T_0$, weakly locally contractible | 173,397,993,952 | 0.29353 |
| Enlarged grid, $T_0$, original zero fibre | 623,149,793,792 | 0.85654 |
| Enlarged grid, $T_0$, arbitrary early fibres | 659,481,422,944 | 0.89371 |
| Enlarged grid, non-$T_0$, locally contractible | 21,284,708,928 | 0.03942 |
| Any $T_0$ space with a global generic point | 34,315,737,633 | 0.06303 |
| Last three rows combined | 715,081,869,505 | 0.94880 |

The last total is 53,614,374,418 short. The original two-site construction
is already included. The suggested [comb](../../lean/TopologyByExample/Theorems/CoreBase/TimeComb.lean)
works at any one time from zero through three. It breaks local connectedness,
retains the homotopy type and, for the original vertices, leaves weak local
contractibility intact. Even granting either sign of $T_0$, the weakly
locally contractible family fits in 337,689,903,200 profiles (0.52544 bits).

There is a further check for changes that keep the original homotopy type.
Any space [homotopy equivalent to an Alexandrov space](../../lean/TopologyByExample/Theorems/CoreCube/HomotopyRestriction.lean)
is semilocally contractible. With both signs of $T_0$, semilocal
contractibility alone leaves 819,771,356,560 candidates on the enlarged
grid. Use the [Laver principles](../../content/axioms/laver-principles.md)
as one consistent context for the unconditional side, in particular
[$\alpha_2\Rightarrow\alpha_1$](../../content/theorems/laver-alpha-2-implies-alpha-1.md).
Including all global $T_0$ generic examples gives at most 599,280,978,195
unconditional and 854,087,094,193 consistent additions, or **0.95216 bits**.
This argument does not require a consistent example to work in the Laver model.

If one drops both $T_0$ and the homotopy restriction, the enlarged grid test
leaves 1,284,329,827,040 candidates across both signs of $T_0$. That
relaxation alone cannot settle the question. Realizing such numbers would
require a source of independent choices beyond the original homotopy types.

## Which laws can actually be used?

There is an exact answer for two distinct sites in the row construction.
Assume the base is $T_0$ and every homeomorphism fixes it pointwise.
[Marking all ordinary points at rational times](../../lean/TopologyByExample/Theorems/CoreCube/RowGrid.lean)
suffices on the original grid with a $T_0$ vertex. There is also a
[dense marking criterion](../../lean/TopologyByExample/Theorems/CoreCube/RowDense.lean)
for a Hausdorff vertex space, or more generally for a determining family
of marked lines.
The natural action of $\operatorname{Homeo}(S)\times\operatorname{Homeo}(T)$
accounts for all homeomorphisms **if and only if** neither attachment
contains a clopen copy of a labelled row belonging to its own site.
Such a copy can be exchanged with the actual row. See the
[criterion](../../lean/TopologyByExample/Theorems/CoreCube/RowCriterion.lean)
and the [exchange construction](../../lean/TopologyByExample/Theorems/CoreCube/RowExchange.lean).

When the criterion holds, the compact-open topology is also the product
topology. [Rigidity, finiteness, countability, commutativity and torsion](../../lean/TopologyByExample/Theorems/CoreCube/RowAlgebra.lean)
and the [topological group condition](../../lean/TopologyByExample/Theorems/CoreCube/RowTopology.lean)
are conjunctions. In particular rigidity of the second attachment can be
relaxed. Placing several homeomorphic summands at a *single* site still
allows their permutations within that attachment.

Three examples of what happens on a general row space, before specializing
to the time grid, are useful.

* The [domain-theoretic $d$-space property](../../lean/TopologyByExample/Theorems/CoreCube/RowDirected.lean)
  is the conjunction on the base and the two attachments.
* [Limit point compactness](../../lean/TopologyByExample/Theorems/CoreCube/RowLimits.lean)
  holds precisely when the base and both attachments are limit point
  compact, the marked set is finite and every mark is active.
* [Countable dispersion](../../lean/TopologyByExample/Theorems/CoreCube/GridDispersion.lean)
  requires the test on the two attachments. In addition, after deleting
  a countable subset of the base, its remainder together with one
  representative of each uncountable attachment must be totally disconnected.
  These conditions suffice. With coincident sites the plain conjunction
  can fail even when the pieces and result are
  [$T_0$ with generic points](../../lean/TopologyByExample/Theorems/CoreCube/GridGeneric.lean).

## How much information can the attachments carry?

This separate experiment grants 72 proposed conjunctions and two proposed
disjunctions, listed in [local_suppliers.py](local_suppliers.py). The
orientations come from the ordinary nonempty sum laws. Their use as
attachment laws is a **forecast**. It is unnecessary to assume any of them
for the direct geometric count above.

Start from the unconditional named and replayed inputs. Add the nested,
unary and product batches used by the finite-sum calculation. The 2,325,551
resulting codes yield 266,716 distinct partial signatures on these 74
properties among known nonempty inputs. Of these, 174,024 specify $T_0$.

Write 1 for a change from the neutral sign. For an input let $L$ be the
set of known changes and $H$ the set of possible changes. A family $G$
of masks suffices if every bit of $L$ is covered by a member of $G$
contained in $H$. Choose the union of all such allowed masks to complete
the input. A known change in a sum persists under completion. A known
neutral sign persists too, since it was neutral on every input. Thus
any two sums directly distinguished by these tests still differ after
completion. [UnionProfile.card_le](../../lean/TopologyByExample/Theorems/UnionProfileBound.lean)
also allows an arbitrary finite label on each result.

The [certificate](local_suppliers.json) retains just the inclusion-minimal
allowed masks for each required bit, grouped into 200 constraints. It gives
189 generators. The script verifies the cover condition and counts all
unions, including the empty one, both explicitly and by the native counter.

| Inputs and usable columns | Distinct completed unions | With 20 additional free bits |
|---|---:|---:|
| All, 74 | 623,354 | 653,634,043,904 |
| Known $T_0$, 74 | 459,026 | 481,323,646,976 |
| All, 37 signs varying on the enlarged grid | 21,599 | 22,648,193,024 |
| Known $T_0$, same 37 | 10,797 | 11,321,475,072 |

Twenty of the twenty-one CoreCube coordinates are counted here.
[Nontrivial point stabilizers](../../content/properties/nontrivial-point-stabilizers.md)
is the omitted property. We grant the twenty bits as separate labels,
even though countable dimension and $k_1$ already occur among the 74 tests.
For each label this assumes that the base is fixed or that the output
signs are determined from the completed unions and that label.
Even a base exposing every column needs at least 21 further binary
choices with this pool and these laws. On the enlarged grid, the
21,599 unions with **25** further bits would give just 724,742,176,768
profiles. So this route would require at least 26 bits, or 27 with
known $T_0$ inputs. More suppliers, other observable properties or
distinctions inferred by different arguments can change this estimate.

## Putting the result back into ordinary sums

Suppose we use any positive finite number of grids, with arbitrary
attachments, in a disjoint sum. Allow the other summands from the current
finite-sum pool. How many outputs containing a grid can the existing
sum and refinement rules distinguish? We will add the estimates for these
sums to those for direct constructions, even allowing the two calculations
to use different families of grids.

Of the 222 ordinary sum laws, 147 already have a non-neutral sign on every
enlarged grid, so these signs are fixed on the sum. In addition, the grid is
a connected clopen summand and has infinitely many homeomorphism orbits.
[Reflection from a connected summand](../../lean/TopologyByExample/Theorems/ProjectionGroupConnected.lean)
gives infinitely many orbits on the sum. On the 222 coordinates there are
at most **127,878,892,032** compatible profiles, even without restricting
the other summands. Giving the homeomorphism fixed point and Euler signs
as well leaves 489,475,408,896. Giving all five group coordinates would
raise the latter estimate to 4,404,213,941,760. We need to account for
which refinements the [counter](../../src/topology_by_example/finite_sums.py)
can certify.

[local_sums.py](local_sums.py) does this without using the 74 conjectural
transfers. The winning projection on this snapshot contains all 222 laws.
Only the unrestricted branches can distinguish outputs adaptively on a
subset of them. We grant the full 127,878,892,032 for these branches
before splitting on the homeomorphism fixed point property. This also
allows the guarded inputs. There is no simultaneous second guarded branch
on this alphabet, since the required cardinality coordinate is uncounted.

### Projecting the grids

The group and Euler refinements on this snapshot use the unconditional
pool and require every ordinary output sign on the full 222-law projection.
A different projection would require a separate count. Keep the 75
remaining ordinary columns and four group columns, with neutral signs
encoded as 0.

For each possible change $p$, ask a SAT solver for a compatible grid
profile containing $p$. Shrink its set of changes while retaining $p$.
Keep this minimal set, block all its supersets and repeat until there
are no more. Blocking does not interfere with shrinking, since subsets
of an unblocked set are still unblocked.

The important check can be run independently. Is there any compatible
profile containing $p$ that contains none of the retained sets for $p$?
A second solver answers no for every column. Hence **every compatible
grid profile is a union of the retained sets**, using one for each of
its changes. This is the cover condition of
[UnionProfile.complete_bounds](../../lean/TopologyByExample/Theorems/UnionProfileBound.lean)
with both bounds equal to the true set of changes. Even when some signs
of a grid were unknown, replacing it by these sets preserves all certified
signs. We allow arbitrary unions, including the empty one.

### Refinements

* **Homeomorphism groups.** A refinement first requires finitely many
  clopens and known answers on both the orbit count and the compact-open
  group condition on each summand. To use any of the three size and
  torsion signs, all three must also be known on every summand.
  If the latter test fails we fill those three signs negatively. This
  preserves the first two answers. A distinction by a positive group
  answer requires it on every summand. Filtering the other summands for
  at least one such answer leaves 8,234 signatures. An ordinary output
  with all four group signs negative is already allowed in the basic count.
* **Counting the extra group answers.** Adjoin a mask changing just the
  four group signs. Each attainable ordinary projection now has exactly
  one completion with all four signs negative. Count with and without
  these four columns and subtract. This works because the ordinary
  outputs must be fully determined and we filled the unknown group
  signs. The difference counts exactly the signatures with at least
  one positive group sign in this enlarged matrix.
* **Euler characteristic.** Here every summand needs the finite homology
  certificate. We keep all unknowns, even in the group columns, giving
  96,440 signatures of other summands. Every correction uses a
  [figure-eight](../../content/spaces/figure-eight/index.md) as a negative
  unit. Its eight changes among the 79 columns are compulsory. Project
  away just those eight columns. The positive correcting summands already
  belong to the pool, so we can allow all of them in all combinations.
  The [scoring rule](../../src/topology_by_example/finite_sums.py) credits
  one extra witness per fully signed corrected output. It is possible for
  the group inputs here to lack the individual signs needed in the preceding
  refinement. We also test the effect of granting both Euler signs in full.

| Grid summands | Masks including zero | Group count less ordinary projection | Euler copies |
|---|---:|---:|---:|
| Original | 82 | 20,766,006,876 − 5,857,076,150 | 1,934,717,136 |
| Enlarged, weakly locally contractible | 89 | 62,605,457,164 − 13,111,642,862 | 3,311,820,208 |
| Enlarged, $T_0$ | 101 | 161,872,886,620 − 31,958,468,646 | 7,868,769,472 |
| Enlarged, no further restriction | 103 | 205,312,729,036 − 35,476,793,974 | 7,869,949,120 |

### Combining the estimates

First use the scorer's allowance for Euler corrections. Add the group
difference and the Euler copies to the ordinary count. Double this total
to allow both homeomorphism fixed point signs.
Now also grant every direct output of the indicated family on the full
alphabet and all 34,315,737,633 candidates with a global generic point
and $T_0$. Each line is a separate experiment. A restriction on grid
summands concerns only those summands, leaving the other inputs free
to fail it.

| Grid summands | Direct grids | Sums | Total with direct grids and generic points | Bits |
|---|---|---:|---:|---:|
| Original | Original | 289,445,079,788 | 349,055,038,061 | 0.54019 |
| Weakly locally contractible | Weakly locally contractible | 361,369,053,084 | 733,374,693,917 | 0.96647 |
| $T_0$ | $T_0$ and weakly locally contractible | 531,324,158,956 | 739,037,890,541 | 0.97190 |
| All enlarged | Locally contractible | 611,169,552,428 | 689,234,438,621 | 0.92345 |

The second line also covers the comb, of either sign of $T_0$. The last
line allows the full time extension in the sums and uses 43,749,148,560
direct candidates. The estimates allow overlap and ignore existing coverage.

Now give every corrected output **both** Euler signs even if neither
was counted earlier. Also allow the four
[connected images](../../src/topology_by_example/connected_images.py)
of doubled sums used in the score. Each copies a subset of the ordinary
signs. Projecting the ordinary constraints onto the copied columns gives
803,136 candidates for the open extension, 36,960 for the closed extension
and 240 each for applying the two-pole extension once or twice. We make no
deduction for overlaps with markers.

Thus we add twice the Euler column and 840,576 images to each total.
The largest combined total is **13,919,973,862** short.

| Grid summands, with the same direct families as above | More generous total | Bits |
|---|---:|---:|
| Original | 352,925,312,909 | 0.54517 |
| Weakly locally contractible | 739,999,174,909 | 0.97282 |
| $T_0$ | 754,776,270,061 | 0.98688 |
| All enlarged | 704,975,177,437 | 0.93894 |

The calculation leaves open what one could achieve by combining all
direct outputs of the enlarged grid with all the sums on one enlarged
projection. It does not bound new products of the grids, other
constructions of connected images, improvements in distinguishing old
witnesses, or new ways to certify group information.

## Repeat calculation

On the same 273 properties in snapshot `2026-12-30-1504-74cb5ac69`
at `cb51b679da`, the effective lower counts rose to 740,995,176,973
and 804,750,946,729. The one-bit target is now 771,886,621,824.
The direct profile counts are unchanged. The original grid gives at
most 0.04654 bits and the 715,081,869,505 combined candidates give at
most 0.94593 bits. That leaves a shortfall of 56,804,752,319 profiles.

The later pool has 2,335,383 codes, yielding 95,128 homology signatures
and 8,203 group signatures on the projections used above. The group
differences and the four image counts are unchanged. The Euler column
increases by 159,744 in the first two cases and 425,984 in the last two.
Granting both Euler signs and all four images again gives the following
totals, with the same direct families and global generic points as before.

| Grid summands | More generous total | Bits |
|---|---:|---:|
| Original | 352,925,951,885 | 0.54330 |
| Weakly locally contractible | 739,999,813,885 | 0.96990 |
| $T_0$ | 754,777,973,997 | 0.98393 |
| All enlarged | 704,976,881,373 | 0.93609 |

The closest case falls short by 17,108,647,827 profiles, even before
charging for collisions or incompatible choices.

## Reproduction

Use the content and counting code at `adcabeeff4` with these scripts.
The first command repeats the principal count in four disjoint cases
and counts the four projections used for connected images.
The second checks a small certificate. The third expands the supplier
pool once for both experiments. It needs several GB of memory and
reports the ordinary estimates using the scorer's Euler allowance.
The optional `--cross-check` counts the three refinement matrices for
each family again with a Boolean formula. It records whether every
possible change of a given input is allowed by the proposed output.
Each output change must have a known supplier among the inputs that pass
this test.

```sh
uv run --with pyganak==2.12.0 python notes/full-cubes/local_attachments.py --partition
uv run python notes/full-cubes/local_suppliers.py
uv run --with pyganak==2.12.0 python notes/full-cubes/local_sums.py --check-suppliers --cross-check
```

To repeat on `cb51b679da`, run the first and third commands with its
content and counting code. Omit `--check-suppliers` since the certificate
records the earlier pool. Use the repository layout for that checkout.
Loading content from a different directory omits some of the checked
implications and named facts.

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
