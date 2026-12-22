# Cube shattering

A strong cube fixes some properties so that **every** choice of the others
satisfies the full SAT theory. Any theorem excluding even one completion
destroys the strong cube. The first experiments sought cubes of maximum
dimension and tracked how often at least half a cube was excluded.
The [assignment sampling experiment](anchored.md) finds a largest cube
through each sampled assignment and ranks candidate theorems by their
estimated effect on the full ZFC count.

Each experiment uses the full property list at its stated revision.
The initial list had 305 properties. Every count is an external
computation on the Lean-verified implications and clauses induced by
characterisations. A surviving assignment still needs a topological witness.

## Fan tightness and networks on 309 properties

The [six implications](fan-tightness.txt) cut **81,720** of the
148,800 dimension-42 maxima at `5bd6f4c55`. This revision includes
the two fan-tightness properties. It predates the implications about
pointed contractions and point stabilizers.

The largest cut comes from [thinning finite choices to singletons in a
pseudoradial space](../../content/theorems/pseudoradial-countable-fan-tightness-implies-countable-strong-fan-tightness.md).
This removes a quarter of each of 81,640 cubes. In another direction,
[core compactness](../../content/theorems/core-compact-countable-tightness-fan.md)
upgrades countable tightness to countable fan tightness. The remaining
implications concern a σ-locally finite network. They give a
[compact test for a limit](../../content/theorems/network-fan-compact-trace.md),
[cardinality bounds](../../content/theorems/network-cardinality-closed-points.md)
and [subparacompactness](../../content/theorems/pseudonormal-network-d-space-subparacompact.md).

No fixed background alone is excluded. The [saved cube](cube-5bd6f4c55.json)
retains 111/256 of its assignments, with largest intact face of dimension
40. Across all original maxima the number of distinct assignments still
allowed falls from 17,271,656,930,082,816 to 14,330,653,361,307,648.
The **67,080** intact maxima still have dimension **42** and cover
**8,789,461,592,702,976** assignments. The full ZFC count falls from
17,109,689,091,822,377,180 to 14,239,164,806,369,638,236 (0.264949 bits).

To replay at the revision adding this batch, run

```sh
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/fan-tightness.txt --census
```

## Retiring a cube from the search

When searches for exclusions stall, draw five distinct completions of
one maximum cube uniformly without replacement before looking for
examples. If there are fewer than five completions, take all of them.
The following creates one pending record in a fresh file.

```sh
uv run python notes/cube-shattering/search.py --draw work/attempt.jsonl
```

The top-level `true`, `false` and `free` lists partition the property
set. Each sample lists just the free properties set to true. The rest
of the free properties are false. Record each `outcome` and its
`evidence` in the same file. Keep unsuccessful attempts, distinguishing
an `unresolved` search from an `obstructed` assignment with a proof.

* Leave the record `pending` while any sample lacks a witness.
* Set `status` to `provisional` if every preselected sample is
  `realised` with a description of its witness. This is evidence
  for directing further searches. It gives no universal conclusion.
* Use `certified` with a top-level `evidence` reference for a checked
  general construction covering every completion.

Pass records as JSON lines, one cube per line. The search ignores
pending records and checks active ones against the current theory.
A change to the property list or an exclusion cutting a retired cube
requires reviewing that record. The search checks the record format
and SAT conditions. Witnesses need separate mathematical review.

```sh
uv run python notes/cube-shattering/search.py --retirements work/attempt.jsonl --census
```

If $R$ is the set of signed literals fixed in a retired cube, a cube
with fixed literals $F$ is contained in it exactly when $R\subseteq F$.
Add $\bigvee_{r\in R}\neg s_r$ to the optimisation, where $s_r$
selects the literal $r$ as fixed. Other cubes may still overlap this
one. For example, retiring $a$ from $a\lor(b\land\neg c)$ leaves
the cube $b\land\neg c$ with $a$ free. The underlying profile
clauses, replay comparisons and global counts are unchanged.

## The first 45 implications together

Adding the 45 implications to the same baseline, `6e90a6575`, reduces
the maximum dimension from **44 to 43**. The exact ZFC counts before
operator reductions are as follows.

| Quantity | Before | After |
| --- | ---: | ---: |
| Clauses | 19,812 | 19,857 |
| Full profiles | 43,448,424,228,365,754,661 | 34,288,459,336,299,655,162 |
| Profiles in the union of the original maxima | 9,643,575,969,054,720 | 3,374,623,752,192,000 |
| Number of cubes of maximum dimension | 15,040 | 14,400 |

This removes **21.08%** of all profiles and **65.01%** of the union of
the old maxima, counting overlaps once. All 15,040 cubes lose assignments,
and 12,640 lose at least half. The largest subcube surviving inside any
of them has dimension 42. No old maximum contains a new maximum.

Each implication rules out a profile admitted by the original theory.
Of the 45 implications, 42 still do so when the other 44 are assumed.
Two overlaps are explained [below](#elementary-exclusions). The third
is the countable network conclusion for a connected core-compact
meta-Lindelöf space with a σ-locally finite network. The network gives
[para-Lindelöfness](../../content/theorems/core-compact-network-meta-lindelof-implies-para-lindelof.md),
then [Lindelöfness](../../content/theorems/connected-core-compact-para-lindelof-implies-lindelof.md),
so each locally finite layer of nonempty sets is countable.

The experiments below used successive versions of the library. Their
percentages describe different baselines and cannot be added.

## The first cube

In [the saved assignment](cube.json), 30 properties are true, 46 are free
and the other 229 are false. Every one of the 3,568 unconditional clauses
already has a true literal among those fixed. This is stronger than a
free projection, as investigated in [PR #1017](https://github.com/DRMacIver/topology-by-example/pull/1017).
Here the same 259 choices work for every completion.

Two independent calculations give the surviving fraction.

* The space is weakly locally compact and meta-Lindelöf, but fails to be
  para-Lindelöf. A [σ-locally finite network would make it para-Lindelöf](../../content/theorems/weakly-locally-compact-network-meta-lindelof-implies-para-lindelof.md).
  Indeed, a compact neighbourhood has a countable dense subset that meets
  every open set meeting the neighbourhood. Thus a point-countable open
  refinement is locally countable. The network property must be false,
  leaving **one half**.
* The space is connected and has more than one point. An isolated point
  rules out both [injective path connectedness](../../content/theorems/injectively-path-connected-isolated-implies-subsingleton.md)
  and [its local form](../../content/theorems/connected-locally-injectively-path-connected-isolated-implies-subsingleton.md).
  Its inverse image under an injective path starting there would be the
  non-open singleton $\{0\}$. In the local case every other point has a
  neighbourhood missing the isolated point, making that singleton clopen.
  Of the eight triples, four survive without an isolated point and one
  with an isolated point. This leaves **five eighths**.

Consequently $5/16$ of the cube survives, or **21,990,232,555,520** out
of **70,368,744,177,664**. Fixing both the network and the isolated point
properties false gives a surviving 44-dimensional subcube.

The fourth implication matters on other maxima. A
[$k_1$-space with a σ-locally finite network has countable tightness](../../content/theorems/k1-space-network-implies-countable-tightness.md).
Each compact subspace has a countable network and hence countable tightness.
Testing closedness on compact subspaces transfers the result to the whole
space. On the first cube this gives no further reduction once the network
property is false.

The Lean proofs are in [CompactNetworkTests](../../lean/TopologyByExample/Theorems/CompactNetworkTests.lean)
and [IsolatedInjectivePaths](../../lean/TopologyByExample/Theorems/IsolatedInjectivePaths.lean).
The global path argument uses an existing lemma about nonempty open sets
in a nontrivial injectively path connected space.

## All original maxima

The 7,680 cubes have distinct sets of free coordinates. Exactly 32
coordinates are free throughout. The four implications involve eleven
coordinates whose possible states across the maxima have a short description.

| State | Properties |
| --- | --- |
| True | Connected, $k_1$ |
| False | Para-Lindelöf, at most one point |
| Free | Countable tightness, injectively path connected, locally injectively path connected |
| True or free | Has an isolated point, has a σ-locally finite network, weakly locally compact, meta-Lindelöf |

All 16 patterns in the last line occur. The least restrictive case
leaves all four choices free. The path fraction is then $5/8$. Without
the network the other implications impose no restriction. With the network,
countable tightness is compulsory and at most one of weak local compactness
and the meta-Lindelöf property can hold. The fraction left on these four
coordinates is $1/2 + (1/2)(1/2)(3/4) = 11/16$. Fixing any of the four
optional properties true can only decrease the fraction, since changing
one of them from true to false preserves these restrictions. Thus **every
maximum cube loses at least $73/128$**. In 960 cubes the three hypotheses
of the para-Lindelöf implication are fixed true, eliminating the entire cube.

The union falls from **22,543,424,343,244,800** to **5,635,856,085,811,200**
different assignments. The count takes overlaps into account.

## Repeat after more theorems landed

The theory on `c10162590` already has maximum dimension **44**. The first
optimum found in this run loses 37.5%. Choosing a tied optimum
[with an isolated point](cube-c10162590.json) leaves both path properties
free and forces both false after the proofs. This removes **75%** of the
assignments, leaving $2^{42}$.

All 15,040 maxima here have the network property fixed false. The path
properties remain free in all of them. Of these cubes, 6,560 have an
isolated point fixed true, 6,560 leave it free and 1,920 fix it false.
The last group survives intact, so the maximum is still 44. Counting
overlaps once, the union falls from 9,643,575,969,054,720 to
5,604,545,774,223,360 assignments, a reduction of **41.88%**.
This comparison measures the same four implications against a different
baseline. The reductions cannot be added.

## Effect across all profiles

The following are exact model counts for the full CNFs, before any
reductions by operators. The second row adds all 37 conditional clauses
to the original theory. It tests whether a complete profile survives
each axiom context separately, without asserting joint consistency of
the axioms. There are no hidden property coordinates in this comparison.

| Baseline | Maximum before → after | Profiles before | Profiles after | Removed |
| --- | ---: | ---: | ---: | ---: |
| `915699505`, ZFC | 46 → 44 | 95,721,372,733,945,895,732 | 80,372,940,522,081,924,544 | 16.03% |
| `915699505`, all contexts | 45 → 44 | 39,104,803,159,504,339,589 | 32,760,054,875,645,157,115 | 16.22% |
| `c10162590`, ZFC | 44 → 44 | 43,946,855,888,203,412,361 | 37,757,624,989,422,883,037 | 14.08% |

On the first baseline the union of maximum cubes accounts for only
0.024% of the theory. Nearly all the excluded assignments therefore
lie outside that union. The value of a maximum cube in this experiment
was to expose missing implications that apply much more widely.

## Elementary exclusions

Starting from `0fdca3478`, which already includes the four implications
above, we tested twenty more implications. For each one the original SAT
theory admitted a profile satisfying the hypotheses and denying the
conclusion. Eighteen still pass this test when the other nineteen are
added. The two overlaps have short explanations.

* In a T₀ space a focal point is closed, and the space is ultraconnected.
  Thus the [fixed-point result for closed points](../../content/theorems/ultraconnected-closed-point-implies-homeomorphism-fixed-point.md)
  also covers focal points.
* In the [countable $\pi$-weight result](../../content/theorems/locally-countable-baire-td-ccc-implies-countable-pi-weight.md),
  the countable chain condition gives weak Lindelöfness. Local countability
  then gives [separability](../../content/theorems/weakly-lindelof-locally-countable-implies-separable.md).
  Together with [countable $\pi$-character](../../content/theorems/locally-countable-baire-td-implies-countable-pi-character.md)
  this suffices. Take the union of local $\pi$-bases at a countable dense set.

The first nine concern the two local injective path implications, a
generic point in a $T_D$ space, a one-element $\pi$-base, four fixed-point
criteria and the [$d$-space criterion](../../content/theorems/t0-torsion-finitely-many-orbits-implies-d-space.md).
The other eleven use the same arguments for closed points, isolated
points in Baire spaces, separable neighbourhoods and countable networks.
The table counts all ZFC profiles before operator reductions.

| Theory | Clauses | Profiles | Removed from baseline |
| --- | ---: | ---: | ---: |
| Baseline | 18,868 | 37,757,624,989,422,883,037 | — |
| First nine | 18,877 | 36,932,724,067,973,671,357 | 2.18% |
| All twenty | 18,888 | 35,559,684,155,558,156,614 | 5.82% |

Only the $d$-space criterion cuts any of the 1,920 maximum cubes.
All fix T₀ true. In 960 cubes the torsion, finitely many orbits and
$d$-space properties are free. The combination of the first two with
the negation of the third is impossible, removing one eighth of each
cube. The other 960 fix finitely many orbits false and survive intact,
so the maximum dimension remains 44.

Counting overlaps once, the union drops from 2,504,824,927,027,200 to
2,296,089,516,441,600 profiles, a loss of exactly one twelfth.
The eleven follow-up implications leave that union unchanged but exclude
another 1,373,039,912,415,514,743 profiles elsewhere.

## Shattering the remaining 44-dimensional cubes

On `26f2d88f3`, after eleven further implications, the 18,899 ZFC clauses
admit 960 maximum cubes. We chose [one with para-Lindelöfness free](cube-26f2d88f3.json).
Its 24 positive and 237 negative literals already satisfy every clause.
The space is connected, T₀ and submetacompact. It is neither Lindelöf
nor locally relatively compact.

Ten implications reduce to just four constraints on this cube.

* [Connected core-compact para-Lindelöf spaces are Lindelöf](../../content/theorems/connected-core-compact-para-lindelof-implies-lindelof.md).
  Take a locally countable refinement by nonempty open sets way below
  members of the original cover. Each meets only countably many others.
  Since the intersection graph is connected, the refinement is countable.
  Thus core-compactness rules out para-Lindelöfness here.
* [Pseudonormality and core-compactness give local relative compactness](../../content/theorems/core-compact-pseudonormal-t0-submetacompact-implies-locally-relatively-compact.md)
  under the fixed hypotheses. Each point specialises to a closed point,
  where one can shrink an open neighbourhood to one with compact closure.
  Thus core-compactness also rules out pseudonormality.
* [Pseudonormality makes local injective path connectedness imply its global form](../../content/theorems/pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
  here. The key to splicing paths is that the pairs of points with
  intersecting closures form a closed subset of the square. To see this,
  separate a closed specialisation of the first point from the closure
  of the second, then a closed specialisation of the second from the
  closure of the first neighbourhood.
* [Semiregularity and density at most the continuum force cardinality below every measurable cardinal](../../content/theorems/t0-semiregular-density-at-most-c-implies-below-measurable.md).
  The regular opens distinguish points and are determined by their traces
  on a dense set. The bound follows by taking power sets twice.

On the first five coordinates, core-compactness leaves four choices
for the two path properties and forces both other properties false.
Without core-compactness there are eight choices when pseudonormality
fails and six when it holds. The last constraint independently allows
seven of eight triples. Thus the surviving fraction is
$(4+8+6)/32\cdot 7/8=63/128$. This excludes **8,933,531,975,680**
of $2^{44}$ assignments, or **50.78125%**.

The first, third and fourth constraints use disjoint coordinates, so a
surviving subcube must fix at least three more properties. Fixing
core-compactness, pseudonormality and semiregularity false suffices.
The fixed assignment therefore still has SAT extensions. Whether any
of them is realised by a space remains open in this experiment.

The other implications use the same arguments with alternative sources
of closed points or regular open sets. All ten are individually necessary
in the full theory, as witnessed by SAT assignments violating each one
while satisfying the other nine and all the old clauses.

| Former maxima | Fraction left in each | Largest subcube left |
| ---: | ---: | ---: |
| 240 | $63/128$ | 41 |
| 480 | $77/128$ | 42 |
| 240 | $637/1024$ | 42 |

The maximum dimension is now **43**, so no current maximum is contained
in any of the old maxima. Counting overlaps once, their union falls from
1,669,883,284,684,800 to 945,180,031,057,920 profiles, a loss of **43.40%**.
Across all 305 properties the full ZFC count before operator reductions
falls from 35,381,245,975,625,434,334 to 34,751,598,602,649,724,520,
a loss of **629,647,372,975,709,814** profiles (**1.78%**).

## Scott topology and finite orbits

Starting from `b3c84db49`, [nineteen implications](scott-and-orbits.txt)
reduce the maximum dimension from **43 to 42**. Every one of the 14,400
former maxima is cut. In 8,640 of them, including the
[saved cube](cube-b3c84db49.json), the Scott topology is free. The other
5,760 fix it false.

Each of the 14,400 cubes describes a connected submetacompact space which
is neither compact nor sequential. It is not ultraconnected and its
topology is neither Alexandrov nor a partition topology. Of the 26
properties free in all these cubes, only seven are needed, together
with the Scott coordinate, to account for the entire effect of the batch.

* [An abelian homeomorphism group, finitely many orbits and limit point compactness would imply compactness](../../content/theorems/abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md).
  Swapping two indistinguishable points commutes with every homeomorphism,
  so such a pair is an entire orbit. This leaves only finitely many
  points with an indistinguishable partner. Submetacompactness makes
  singleton closures compact, so every point specialises to one of these
  exceptions or to a closed point. A countable cover with no finite
  subcover would then give an infinite set of closed points without a
  limit point.
* With the Scott topology, [$R_0$ would give a partition topology](../../content/theorems/r0-scott-implies-partition-topology.md),
  [countable tightness would give sequentiality](../../content/theorems/countable-tightness-scott-implies-sequential.md)
  and [subparacompactness would give ultraconnectedness](../../content/theorems/scott-connected-subparacompact-implies-ultraconnected.md).
  Also, [torsion of the homeomorphism group together with finitely many orbits would give an Alexandrov topology](../../content/theorems/scott-torsion-finitely-many-orbits-implies-alexandrov.md).

With Scott false, the first restriction leaves 112 of 128 choices.
With Scott true, $R_0$, countable tightness and subparacompactness are
forced false. Infinitely many orbits then allow eight choices on the
other three coordinates. Finitely many orbits force torsion false and
allow three choices for the abelian and limit point compact properties.
Thus **123 of 256** choices survive when Scott is free. This rules out
4,569,845,202,944 of the $2^{43}$ assignments in each such cube.

| Former maxima | Fraction left in each | Largest subcube left |
| ---: | ---: | ---: |
| 8,640 | $123/256$ | 41 |
| 5,760 | $7/8$ | 42 |

Fixing Scott and finitely many orbits false suffices in both cases.
When Scott is free, losing two dimensions is unavoidable since the
first restriction and the one involving Scott and $R_0$ have disjoint
coordinates. No fixed background has been ruled out in its entirety.

Counting overlaps once, the union falls from 9,935,805,543,874,560
to 6,453,837,976,043,520 assignments (**35.04%** removed). Across
all 305 properties the ZFC count before operator reductions falls from
34,288,459,336,299,655,162 to 31,932,806,390,334,081,940 (**6.87%**
removed). Each implication excludes a profile admitted by the baseline.
Fifteen still do so in the presence of the other eighteen.

## Coherence, cut points and local compactness

At `8f80bafb4` there are 371,096 maximum cubes of dimension 42.
[Five implications](coherence-and-cuts.txt) exclude at least half the
assignments in **129,984** of them. A further 87,432 lose some assignments.
The other **153,680** survive intact, hence these are precisely the
maximum cubes of the enlarged theory. The dimension remains 42.

On [one of the 4,800 hardest-hit cubes](cube-8f80bafb4.json), three
restrictions involve disjoint coordinates.

* The space is $T_1$ and well-filtered but fails to be $k_2$-Hausdorff,
  so [coherence is impossible](../../content/theorems/t1-coherent-well-filtered-implies-k2-hausdorff.md).
  Given two maps from a compact Hausdorff space and a point in the
  closure of their coincidence set, intersect the images of each closed
  neighbourhood under the maps. Coherence gives compactness of these
  intersections, and well-filteredness gives a common point. By $T_1$
  it is the value of both maps. This leaves **one half**.
* [In a cut-point space with torsion homeomorphism group there must be infinitely many orbits](../../content/theorems/cut-point-space-torsion-implies-not-finitely-many-orbits.md).
  Any finite colouring has a point separating two others of its colour.
  If every homeomorphism has finite order, no point separates two others
  in its own orbit. All three properties are free, leaving **seven eighths**.
* The space is paracompact, σ-relatively compact and of second category.
  [If it is locally Hausdorff then some point has a compact neighbourhood](../../content/theorems/locally-hausdorff-paracompact-sigma-relatively-compact-second-category-implies-not-nowhere-locally-compact.md).
  Local Hausdorffness and nowhere local compactness are both free,
  leaving **three quarters**.

Thus $21/64$ survive, leaving **1,443,109,011,456** of the $2^{42}$
assignments. The largest surviving subcube has dimension 39. Each
restriction costs at least one coordinate, and fixing coherence,
the cut-point space property and local Hausdorffness false suffices.

The [σ-compact variant](../../content/theorems/locally-hausdorff-sigma-compact-second-category-implies-not-nowhere-locally-compact.md)
dispenses with paracompactness. The [compactly generated variant of the coherence argument](../../content/theorems/t1-coherent-well-filtered-k2-space-implies-kc.md)
shows directly that compact sets are closed. This last implication also
follows by combining the first one with the existing implications
[to CGWH](../../content/theorems/k2-space-k2-hausdorff-implies-cgwh.md)
and [from CGWH to KC](../../content/theorems/cgwh-implies-kc-space.md).
Each of the five implications separately excludes a profile permitted
by the original theory.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 66,801,245,557,358,592 | 50,734,359,166,058,496 | 24.05% |
| Full profiles before operator reductions | 31,932,806,390,334,081,940 | 26,357,376,833,463,445,696 | 17.46% |

## Relative compactness, strategies and paths

At `0bd37990c`, [the saved cube](cube-0bd37990c.json) has **no realisable
completion**. Its fixed properties include paracompactness, hereditary
Lindelöfness and a winning strategy for the second player in the Menger
game. Together these [imply σ-compactness](../../content/theorems/strategically-menger-paracompact-hereditarily-lindelof-implies-sigma-compact.md),
which the cube fixes false. This happens on 540 of the 153,680 maxima.

After a finite history, intersect the closures of the unions of the
strategy's possible next responses. This intersection is compact.
Given an open cover of it, add its complement and take a locally finite
open refinement. Present the strategy with all open sets meeting only
finitely many members of the refinement. Every refinement member
meeting the intersection meets the response, so only finitely many
do. Hereditary Lindelöfness lets us keep countably many moves at
each history without changing the intersection. The resulting countable
tree gives a compact cover, since a point missed by all these compact
sets could be avoided throughout a play.

The [30 implications](relative-compactness.txt) also use locally finite
refinements to obtain compact closures, distinguish closed points
using collectionwise Hausdorffness, and give sufficient conditions for
regularity, quasi-sobriety and H-space structures. For injective paths
it suffices to have a symmetric relation with closed sections that is
closed along pairs of paths, relates comparable points and supplies a
common specialisation. The two applications use the
[closure of the diagonal](../../content/theorems/t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
and [topological indistinguishability](../../content/theorems/r0-coherent-well-filtered-connected-locally-injectively-path-connected-implies-injectively-path-connected.md).

Every old maximum loses assignments, and **64,520** lose at least half.
The new maximum dimension is **41**, with **378,972** distinct cubes.
The table below groups the old cubes by the largest subcube they retain.

| Largest surviving dimension | None | 38 | 39 | 40 | 41 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Old cubes | 540 | 640 | 44,240 | 70,880 | 37,380 |

Each implication excludes a profile of the old theory. Of the 30,
28 are still needed in the presence of all the others. The two
overlaps are the paracompact weakly locally compact case of the
compact closure argument and the $G_\delta$ variant of the strategy
argument.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 29,951,096,172,576,768 | 16,020,549,666,865,152 | 46.51% |
| Full profiles before operator reductions | 26,357,376,833,463,445,696 | 19,556,704,724,427,527,952 | 25.80% |

## Retractions onto the closed points and countable dispersion sets

At `a258a6c85` the maximum dimension is 41. The [19 implications](closed-points.txt)
shatter **10,752** of the 378,972 maxima and remove some assignments from
another 73,104. All fixed backgrounds survive. Exactly **295,116** cubes
remain intact, so this is the full list of maxima after adding the
implications. Each implication still excludes a profile if the other
18 are assumed.

The [saved cube](cube-a258a6c85.json) is one of 1,560 that retain just
**25/64** of their assignments. Its fixed properties include connectedness,
pseudonormality, $T_0$, local relative compactness and the meta-Lindelöf
property. The space fails to be Lindelöf, compact or countably compact.
Every point specialises to a closed point. Pseudonormality lets us
shrink neighbourhoods of closed points, so choosing such a specialisation
defines a continuous retraction onto a locally compact Hausdorff space.

* If the space is pseudocompact it can be neither
  [metacompact](../../content/theorems/t0-pseudonormal-locally-relatively-compact-pseudocompact-metacompact-implies-compact.md)
  nor [countably paracompact](../../content/theorems/t0-pseudonormal-locally-relatively-compact-pseudocompact-countably-paracompact-implies-countably-compact.md).
  The first would give compactness and the second countable compactness,
  by testing covers on the closed points. Thus five of eight triples
  remain.
* If the space is locally connected, the retraction gives
  [σ-connectedness](../../content/theorems/t0-pseudonormal-locally-relatively-compact-connected-locally-connected-implies-sigma-connected.md).
  Moreover a countable dispersion set would
  [give Lindelöfness](../../content/theorems/locally-connected-has-countable-dispersion-set-connected-meta-lindelof-implies-lindelof.md).
  Again five of eight triples remain.

These restrictions exhaust the additional clauses on this cube and
involve disjoint triples. They leave **858,993,459,200** assignments.
Fixing pseudocompactness and local connectedness false leaves a
39-dimensional subcube, the largest possible here.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 25,721,691,552,350,208 | 23,795,917,136,068,608 | 7.49% |
| Full profiles before operator reductions | 19,556,704,724,427,527,952 | 18,173,060,635,509,546,824 | 7.08% |

## Path components and countable dispersion sets

At `c0d24a887` the theory also incorporates 60 intervening ZFC clauses
from main. These cut 14,816 of the preceding 295,116 maxima. The
remaining **280,300** are the starting point for this comparison.

In the [saved cube](cube-c0d24a887.json) the space is path-connected
and meta-Lindelöf but fails to be Lindelöf. A countable dispersion set
[would force Lindelöfness](../../content/theorems/path-connected-has-countable-dispersion-set-meta-lindelof-implies-lindelof.md).
Indeed, add a representative of each path component to the dispersion
set. Every point outside the closure of the enlarged set specialises
to one of its members. Otherwise the point would be closed and every
path starting there would be constant. Taking the stars of the enlarged
set in a point-countable open refinement now yields a countable cover.

The same proof works for countably many path components. Either finite
generation of integral homology or vanishing Euler characteristic as
defined here gives finitely many, by looking at degree zero. The
[twelve implications](path-dispersion.txt) also bound the extent in
collectionwise Hausdorff spaces, give separability under $R_0$, and
give weak Lindelöfness without extra hypotheses.

On the saved cube the only change is to force the absence of a
countable dispersion set. Exactly **1,099,511,627,776** assignments
remain. In all, **9,840** maxima lose half their assignments and
59,040 more lose a smaller fraction. None loses its entire background.
Each affected cube retains a 40-dimensional face. The **211,420**
untouched cubes are exactly the new maxima.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 20,455,635,371,950,080 | 18,132,945,680,203,776 | 11.35% |
| Full profiles before operator reductions | 15,610,909,048,862,943,232 | 15,176,397,443,344,811,418 | 2.78% |

## Quasi-sobriety and dimension one

At `db944c480`, the [saved maximum cube](cube-db944c480.json) fixes
finite covering dimension and failure of quasi-sobriety. The $R_0$
coordinate appears free. But if it held, the Kolmogorov quotient would
be a finite-dimensional $T_1$ space, hence sober. Generic points lift
back to the original space, giving
[quasi-sobriety](../../content/theorems/r0-finite-dimensional-implies-quasi-sober.md).
This forces $R_0$ false and halves the cube.

Two different homotopy equivalences give further restrictions in
[the same batch](quotient-curves.txt).

* For an $R_0$ space of dimension at most one that is coherent and
  compactly generated, the [Kolmogorov quotient](../../content/theorems/r0-coherent-k2-dimension-one-aspherical.md)
  is weak Hausdorff. Sobriety supplies well-filteredness, so coherence
  and compact generation force compact sets to be closed.
* In a pseudonormal space where every point specialises to a closed point,
  the [closed-point retraction](../../content/theorems/t0-submetacompact-pseudonormal-dimension-one-aspherical.md)
  is a homotopy equivalence. Keep each point fixed until the last instant,
  then move it to its closed specialisation. The closed points are Hausdorff
  and inherit the dimension bound.

In both cases the dimension-one theorems force asphericity and
torsion-free homology and fundamental groups. They also give tests for
finiteness of fundamental groups and semilocal simple connectivity.

Of the **211,420** maxima, **780** lose half their assignments, leaving
1,099,511,627,776 each, and **90,100** lose a smaller fraction. Every
affected cube retains a 40-dimensional face. No background is ruled out.
The maximum dimension stays at 41 with **120,540** cubes. Each of the
30 new clauses excludes some profiles even in the presence of the other 29.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 16,938,704,622,845,952 | 15,020,454,001,508,352 | 11.32% |
| Full profiles before operator reductions | 15,176,397,443,344,811,418 | 14,315,074,325,471,658,682 | 5.68% |

## The Menger game, local Hausdorffness and open refinements

The [saved cube](cube-7f05ba90d.json) at `7f05ba90d` fixes paracompactness,
second category and a winning Menger strategy. After each finite history
the intersection of all possible next response closures is compact.
If all these sets had empty interior, one could build successive dense
unions of disjoint open sets, each missed by a response extending the
previous history. A point in all levels would trace a losing play. Thus
[some compact set has interior](../../content/theorems/paracompact-strategically-menger-second-category-implies-not-nowhere-locally-compact.md).

This halves the cube. It also satisfies the countable chain condition
and fails compactness. In the locally Hausdorff half, continuous bump
functions force [cozero complementation](../../content/theorems/paracompact-locally-hausdorff-ccc-implies-cozero-complemented.md)
and [rule out pseudocompactness](../../content/theorems/paracompact-locally-hausdorff-pseudocompact-implies-compact.md).
Hence the surviving fraction is $(1/2)(1/2+1/8)=5/16$, or
**687,194,767,360** assignments. The largest remaining face has dimension 39.

The [six implications](perfect-covers.txt) also include two consequences
of a $G_\delta$ diagonal for networks and tightness and a refinement
argument giving subparacompactness. Each clause excludes profiles allowed
by the other five. Of **120,540** maximum cubes, **1,890** lose at least
half their assignments and **5,050** lose a smaller fraction. No fixed
background is excluded. The largest surviving faces have dimension 39
in 540 cubes and 40 in 6,400. The other **113,600** remain 41-dimensional.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 12,464,635,043,119,104 | 12,063,708,435,972,096 | 3.22% |
| Full profiles before operator reductions | 14,315,074,325,471,658,682 | 13,387,211,057,995,159,917 | 6.48% |

## Finite path images and closed specialisations

In the [saved cube](cube-2e4a95a57.json) at `2e4a95a57` the existence of
an injective convergent sequence is free. In its absence every path
has finite image. Countable metacompactness makes point closures
countably compact, so a strictly descending sequence of specialisations
would converge to a common specialisation. Thus each point has
[a closed specialisation](../../content/theorems/t0-countably-metacompact-no-converging-injection-closed-point.md).

Either pseudonormality or collectionwise Hausdorffness makes that
specialisation unique. It is constant on every finite path image and
hence on every path component. Jumping to it at the final instant
[contracts each path component](../../content/theorems/t0-countably-metacompact-pseudonormal-no-converging-injection-finite-pi.md).
This contradicts the prescribed failure of finiteness of fundamental
groups. Independently, [pseudoradiality](../../content/theorems/pseudoradial-no-converging-injection-implies-p-space.md)
would make the space a P-space, also forbidden.

Thus the half with an injective convergent sequence survives intact,
while the other half requires all three properties to be false. The
surviving fraction is $1/2+1/16=9/16$, or **1,236,950,581,248** assignments.
This falls short of a shattering. The [19 implications](finite-paths.txt)
also cover D-spaces, a countable-dimensional criterion for closed
specialisations, and a common fixed point for homeomorphisms.

Of **113,600** maxima, **2,080** retain $9/16$, **160** retain $39/64$
and **4,640** retain $29/32$. Every fixed background survives. In 160
cubes the largest remaining face has dimension 39 and in 6,720 it has
dimension 40. The remaining **106,720** cubes still have dimension 41.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 11,178,824,913,911,808 | 10,914,571,682,316,288 | 2.36% |
| Full profiles before operator reductions | 13,387,211,057,995,159,917 | 13,099,481,522,187,679,036 | 2.15% |

## Compact closures and collectionwise Hausdorffness

The [saved cube](cube-efd557876.json) at `efd557876` fixes $T_0$,
submetacompactness and compact coherence. Suppose it also satisfies
collectionwise Hausdorffness. Given a closed discrete set $D$, add
a closed specialisation of $x$ to $D$ and expand the resulting set
by disjoint open neighbourhoods. The neighbourhood at the added point
contains $x$ and its closure meets $D$ at most once. Thus every
relatively compact set has [compact closure](../../content/theorems/t0-submetacompact-cwh-weak-implies-locally-relatively-compact.md).

This rules out weak local compactness and core-compactness in that
half of the cube. The [retraction onto the closed points](../../content/theorems/t0-submetacompact-cwh-k1-dimension-one-aspherical.md)
is continuous by testing on compact sets, so the dimension-one
restrictions on homotopy and homology apply. In particular, when
the dimension is at most one, the space is aspherical with torsion-free
fundamental groups and homology. Its first homology must be nontrivial
since finiteness of fundamental groups is fixed false. In this case
either finite generation of homology or vanishing Euler characteristic
forces semilocal simple connectivity.

Consequently the surviving fraction is
$1/2+(1/2)(1/4)(1/2+(1/2)(1/16)(5/8))=1157/2048$, or
**1,242,319,290,368** assignments. The [30 implications](compact-closures.txt)
include an [orbit bound](../../content/theorems/semiregular-abelian-finite-orbits-countable-pi-character-density-bound.md)
and a [pseudocompactness test](../../content/theorems/connected-limit-point-compact-countable-dispersion-implies-pseudocompact.md)
using a countable dispersion set.

Of **106,720** maxima, **26,240** lose some assignments and retain
a 40-dimensional face. None loses half or has an impossible background.
The other **80,480** are the full list of remaining 41-dimensional cubes.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 10,325,908,833,435,648 | 9,952,376,408,506,368 | 3.62% |
| Full profiles before operator reductions | 13,099,481,522,187,679,036 | 12,426,981,623,326,740,267 | 5.13% |

## Fixed points and closed partitions

In the [saved cube](cube-0ff82a1dc.json) the space is Menger and fails
to be a D-space in the sense of van Douwen. The fixed-point property
would give [a closed specialisation of each point](../../content/theorems/fixed-point-property-closed-specialization.md).
An open family covering the closed points then covers the whole space.
The [Menger theorem on closed points](../../content/theorems/fixed-point-property-menger-implies-van-douwen-d-space.md)
would make this a D-space, ruling out **half** the assignments.

The cube also excludes weak local compactness. In the surviving half
we cannot have hereditary Lindelöfness, coherence, core-compactness and
the $d$-space property together, since
[they imply local compactness](../../content/theorems/hereditarily-lindelof-coherent-core-compact-d-space-implies-locally-compact.md).
These four free bits leave **15/32** of the original cube, or
**1,030,792,151,040** assignments. Its largest surviving face has
dimension 39.

The [13 implications](fixed-points-partitions.txt) also constrain
countable closed partitions in connected spaces. Finite generation of
homology and vanishing Euler characteristic each give finitely many
path components, so such a partition is finite and therefore trivial.
[Local connectedness and the strong Choquet game](../../content/theorems/connected-locally-connected-strongly-choquet-implies-sigma-connected.md)
give a separate proof of σ-connectedness without a bound on the number
of path components.

| Surviving fraction | Original 41-dimensional cubes | Largest surviving dimension |
| ---: | ---: | ---: |
| 15/32 | 1,800 | 39 |
| 1/2 | 4,680 | 40 |
| 19/32 | 5,120 | 40 |
| 5/8 | 7,680 | 40 |
| 15/16 | 1,800 | 40 |
| 1 | 59,400 | 41 |

Of 80,480 maximum cubes, **6,480** lose at least half their assignments.
None loses its entire fixed background. The **59,400** unchanged cubes
are exactly the remaining maxima. Realisability remains open.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 7,890,198,520,135,680 | 6,916,969,668,280,320 | 12.33% |
| Full profiles before operator reductions | 12,426,981,623,326,740,267 | 11,461,930,201,107,493,465 | 7.77% |

## Countable spread and the Kolmogorov quotient

The [saved cube](cube-539142315.json) fixes connectedness,
submetacompactness, failure of $T_0$ and failure of finiteness of the
fundamental groups. Countability, commutativity or torsion of the
homeomorphism group would each force the classes of indistinguishable
points to be countable. Together with pseudonormality this gives
[a Hausdorff retract of the Kolmogorov quotient](../../content/theorems/pseudonormal-countable-classes-retraction.md)
homotopy equivalent to the space. There is also an
[injective path criterion](../../content/theorems/pseudonormal-countable-classes-injective-paths.md)
in the original space.

The probability of pseudonormality and at least one of the three group
conditions under a uniform assignment is $7/16$. In that case only three
out of four choices for local and global injective path connectedness
remain. In dimension at most one we must also have asphericity,
torsion-free fundamental groups, torsion-free homology and nontrivial
first homology. The fraction left is therefore
$9/16+(7/16)(3/4)(1/2+1/32)=1509/2048$, or **1,620,276,412,416**
assignments.

These restrictions affect all 960 non-$T_0$ maxima. The
[countable spread bounds](../../content/theorems/countable-dimensional-countable-spread-implies-density-at-most-c.md)
affect 720 other cubes. A countable-dimensional space of countable
spread has density at most $\mathfrak c$, and under $T_0$ its cardinality
is at most $2^{\mathfrak c}$. The [62 implications](spread-and-quotients.txt)
leave a 40-dimensional face in each of the 1,680 affected cubes. None loses
half its assignments. All **57,720** surviving 41-dimensional cubes
fix $T_0$ to true.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 5,921,127,813,611,520 | 5,839,570,159,534,080 | 1.38% |
| Full profiles before operator reductions | 11,461,930,201,107,493,465 | 10,984,391,959,704,053,879 | 4.17% |

## Locally countable refinements

The [saved cube](cube-801254e91.json) fixes $T_0$ and
submetacompactness. Pseudonormality, the para-Lindelöf property and
subparacompactness are free. The
[covering theorem](../../content/theorems/pseudonormal-para-lindelof-submetacompact-t0-subparacompact.md)
forbids exactly one choice of these three bits. The first two cannot
both hold if the third fails. The same calculation applies to every
affected cube, leaving $7/8$ or **1,924,145,348,608** assignments.

The [nine implications](closed-refinements.txt) affect 13,440 of the
57,720 original maxima. Each affected cube retains a 40-dimensional
face and none loses half its assignments. Exactly **44,280** cubes
remain of dimension 41. All of them fix the para-Lindelöf property.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 5,628,898,238,791,680 | 5,375,284,714,930,176 | 4.51% |
| Full profiles before operator reductions | 10,984,391,959,704,053,879 | 10,964,656,747,828,838,647 | 0.18% |

## Cut points and the size of closed discrete sets

The [saved cube](cube-8e14a5a37.json) fixes a closed discrete set
of size continuum. The
[countably paracompact version of the counting argument](../../content/theorems/weakly-lindelof-small-weight-countably-paracompact-extent.md)
rules out the conjunction of weak Lindelöfness, countable paracompactness
and weight at most $\mathfrak c$. This leaves $7/8$ of the assignments.

Independently, consider having a cut point, having finitely many
orbits, commutativity of the homeomorphism group and failure of the
homeomorphism fixed-point property. This event has probability $1/16$.
It excludes [torsion](../../content/theorems/abelian-torsion-finite-orbits-cut-point-fixed.md).
It also excludes nowhere local compactness in the presence of either
[pseudonormality](../../content/theorems/pseudonormal-finite-orbits-abelian-moving-cut.md)
or [collectionwise Hausdorffness](../../content/theorems/collectionwise-hausdorff-finite-orbits-abelian-moving-cut.md).
The fraction left by these three implications is therefore
$1-(1/16)(1/2+(1/2)(1/2)(3/4))=245/256$.

Together the [four implications](orbits-and-extent.txt) leave
$1715/2048$, or **1,841,467,228,160** assignments, in this cube.
Of the original 44,280 maxima, 1,080 drop to dimension 39 inside
the original cube and 16,200 to dimension 40. None loses half its
assignments. There are **27,000** remaining maxima of dimension 41.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 4,614,444,143,345,664 | 4,446,186,249,388,032 | 3.65% |
| Full profiles before operator reductions | 10,964,656,747,828,838,647 | 10,864,985,237,907,423,839 | 0.91% |

## Finite dimension and torsion

Suppose a locally path connected, semilocally simply connected
aspherical space has finite covering dimension. If every singular
simplex has image with compact closure, the
[fundamental group is torsion-free](../../content/theorems/aspherical-compact-simplex-closures-torsion.md).
The [covering argument](../../content/theorems/acyclic-covering-dimension-torsion.md)
only needs an acyclic total space. A finite cyclic subgroup would
give chains in all degrees with alternating boundary equations.
After subdivision a cover of bounded multiplicity forces the images
of these chains in the periodic resolution to terminate, contradicting
the augmentation of the initial vertex.

The fifteen specialisations use three direct compactness criteria
and six sources of closed specialisations paired with two separation
properties. They affect 19,800 of the 27,000 maximum cubes. In the
remaining 7,200, local path connectedness is fixed false in 3,240
and the compactness criteria are unavailable in the other 3,960.

The [saved cube](cube-3c25c8c1e.json) is in this second group. It fixes
the Baire property and denies density at most the continuum. The
[density bound](../../content/theorems/baire-countable-dimension-pi-character-density.md)
therefore rules out the conjunction of countable dimension, countable
π-character and the countable chain condition. This leaves $7/8$, or
**1,924,145,348,608** assignments, the strongest cut in this batch.

Together the [sixteen implications](dimension-and-torsion.txt) lower the
dimension inside 20,760 of the original cubes from 41 to 40. They leave
**6,240** maximum cubes of dimension 41 intact. No fixed background is
eliminated and no individual cube loses half its assignments.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 3,064,235,827,396,608 | 2,868,923,489,845,248 | 6.37% |
| Full profiles before operator reductions | 10,864,985,237,907,423,839 | 10,683,493,849,722,381,817 | 1.67% |

## Compact bounds from k-cover games

Take a strategically $k$-Menger, $k$-Rothberger space. For a sequence,
the sets of indices whose images lie in compact sets form an ideal.
The strategy covers this ideal by countably many hereditary families
of finite character. The selection principle lets us choose one index
from each of countably many positive sets with positive range. The
[ideal argument](../../content/theorems/tall-ideal-positive-selections.md)
then gives a [compact bound on the entire sequence](../../content/theorems/compact-bounds-sequences-k-games.md)
if every infinite subsequence has an infinite part with a compact bound.

In both [$k_1$-spaces](../../content/theorems/compact-bounds-k1.md) and
[pseudoradial spaces](../../content/theorems/compact-bounds-pseudoradial.md)
this puts each relatively compact set inside a compact set. The
[saved cube](cube-01f4fac51.json) fixes the two game properties,
compact coherence and σ-relative compactness. It denies weak local
compactness and hemicompactness. This forces three choices.

* A countable relatively compact cover gives a **σ-compact** space.
* Core compactness would give compact neighbourhoods, so it fails.
* A Markov strategy would give a countable family of relatively compact
  sets cofinal among compact sets, so no such strategy exists.

Exactly **274,877,906,944** assignments remain, one eighth of the
original cube. The [eight implications](compact-games.txt) also include
a weight bound for semiregular core compact spaces and sequential
compactness for countably compact pseudoradial spaces.

Of the 6,240 original maxima, **1,060** lose at least half their
assignments, including **500** that lose seven eighths. No fixed
background is ruled out. The largest surviving subcube has dimension
38 in 620 cases, 39 in 860 and 40 in 1,520. The other **3,240** remain
maximum cubes of dimension 41.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 921,218,945,384,448 | 755,825,123,524,608 | 17.95% |
| Full profiles before operator reductions | 10,683,493,849,722,381,817 | 9,679,277,954,984,467,629 | 9.40% |

## Refined path components

All 3,240 surviving 41-dimensional cubes deny local path connectedness.
The [refined path argument](../../content/theorems/aspherical-refined-path-torsion.md)
extends the finite-dimensional torsion obstruction to this case. The
universal path cover is taken over a finer topology on a path component.
By choosing a return path for each local path component, we obtain labels
over opens of the original space. This lets us use the original covering
dimension and compactness hypotheses.

The [thirty implications](refined-paths.txt) pair the fifteen compactness
criteria with either semilocal contractibility or weak local simple
connectivity. They cut **every** maximum cube. Each now contains a
40-dimensional cube and no larger one. The new maximum dimension is
therefore **40**, with **148,810** maximum cubes.

In the [saved cube](cube-e0ab73627.json), $T_0$ and submetacompactness
are fixed. A forbidden assignment has finite dimension, asphericity and
torsion in the fundamental group, together with at least one of the
two neighbourhood hypotheses and at least one of pseudonormality and
collectionwise Hausdorffness. This removes
$(1/8)(3/4)(3/4)=9/128$ and leaves **2,044,404,432,896** assignments.
This is the strongest cut, attained in 2,160 cubes. No cube loses
half its assignments or has an impossible background from these rules.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 489,832,430,174,208 | 456,067,846,766,592 | 6.89% |
| Full profiles before operator reductions | 9,679,277,954,984,467,629 | 9,649,821,010,678,109,725 | 0.30% |

## Compact closures and finite exceptions

The [forty implications](compact-closures-40.txt) include three ways
to extend the torsion obstruction. Countable paracompactness gives
[countably compact closures](../../content/theorems/countably-paracompact-compact-closure-countably-compact.md)
of compact sets, enough in the presence of any of three covering
conditions. A [retraction in the Kolmogorov quotient](../../content/theorems/pseudonormal-countable-classes-compact-closures.md)
gives compact closures in the pseudonormal case. Finally,
[finitely many exceptions](../../content/theorems/aspherical-torsion-finite-exceptions.md)
to the closed specialisation hypothesis cost only a fixed number of
extra neighbourhoods in the chain comparison.

Three independent groups of restrictions apply in the
[saved 40-dimensional cube](cube-b643b7654.json).

* Asphericity forces a torsion-free fundamental group, leaving $3/4$.
* Hereditary paracompactness and well-filteredness would give
  [quasi-sobriety](../../content/theorems/hereditarily-paracompact-well-filtered-quasi-sober.md),
  fixed false. This leaves $3/4$.
* Collectionwise Hausdorffness together with a countable homeomorphism
  group would force strong paracompactness and rule out pseudocompactness.
  On the quarter where both hypotheses hold, only one of four choices
  remains. This leaves $13/16$ overall on these four coordinates.

Thus **502,511,173,632** assignments survive, a fraction $117/256$.
This happens in **520** cubes, exactly those losing at least half.
The largest surviving dimension is 37 in 1,040 cubes, 38 in 5,400,
39 in 27,200 and 40 in **115,170**. No fixed background is eliminated.

| ZFC count over all 305 properties | Before | After | Removed |
| --- | ---: | ---: | ---: |
| Union of the original maxima | 6,704,861,634,625,536 | 6,370,087,724,384,256 | 4.99% |
| Full profiles before operator reductions | 9,649,821,010,678,109,725 | 9,253,318,243,978,400,121 | 4.11% |

## Compact Hausdorff tests and isolated points

Four of the [nine implications](compact-tests.txt) apply to the
[saved 40-dimensional cube](cube-5d75a8a24.json). In a compactly
generated space, either countable dimension or the conjunction of
well-filteredness and locally closed singletons gives a closedness
criterion. Under these hypotheses countable spread forces countable
tightness, and hereditary Lindelöfness forces sequentiality.
The two arguments use [compact intersections](../../content/theorems/countable-closures-compact-intersections.md)
and [subsequences](../../content/theorems/sequentially-closed-compact-intersections.md).

Compact generation is free, and the further hypotheses hold on $5/8$
of the choices of their three coordinates. Since sequentiality is
fixed false, these cases force countable tightness and exclude
hereditary Lindelöfness. Thus $1-(1/2)(5/8)(3/4)=49/64$ survive,
or **841,813,590,016** assignments. This is the greatest proportional
loss in the batch, attained by **840** cubes.

The other implications concern [cozero sets missing an isolated point](../../content/theorems/cozero-closure-isolated-point.md),
[periodic homeomorphisms](../../content/theorems/periodic-homeomorphisms-compact-open-basis.md)
and [pseudocompact submetacompact spaces](../../content/theorems/pseudocompact-submetacompact-weakly-lindelof.md).
All 115,170 fixed backgrounds survive. The largest remaining subcube
has dimension 38 in 480 cases, 39 in 4,770 and 40 in **109,920**.
The union of the old maxima falls from 5,106,615,183,212,544 to
5,024,572,986,359,808 assignments. The full ZFC count falls from
9,253,318,243,978,400,121 to **8,707,657,430,125,556,783**.

## Frequent itemsets and compact neighbourhoods

Treat each maximum cube as a transaction listing its free coordinates.
The **support** of a set of coordinates is the family of cubes in
which they are all free. Two sets with identical support retain
identical support when extended by the same coordinate. This lets
[the search](itemsets.py) keep only one shortest representative for
each support. It reports the full intersection of the free sets
in that family, together with all shared positive and negative literals.
The intersection is a closed frequent itemset, even when the size
limit on the generating set is small.

On the **109,920** maximum cubes at `d59f08f0c`, 14 properties are
always free. The 20 most frequently free properties are jointly free
in 79,200 cubes. Starting with up to three properties and requiring
support of at least 30,000 gives 1,854 distinct families including
the whole census.

At lower support one useful pair is core-compactness and nowhere
local compactness. Both are free in 17,080 cubes. Among these, 4,160
already require both submetacompactness and second category.
In fact [every nonmeagre open set has a nonempty open subset with compact closure](../../content/theorems/submetacompact-core-compact-nonmeagre-open.md)
in a core-compact submetacompact space. In the [saved cube](cube-d59f08f0c.json)
this leaves three choices for the two free coordinates, hence
**824,633,720,832** assignments.

Score a proposed implication by summing $2^{-k}$ over all cubes
admitting a violation, where $k$ counts distinct free properties
in the implication on that cube. An impossible fixed background
therefore contributes one. The compact neighbourhood implication
scores $4160/4+4800/8+1360/16=1725$. The other
[implication](compact-regions.txt), about splicing injective paths,
scores zero on the maxima but excludes further profiles globally.
These scores count overlapping cubes separately and measure no
joint effect of distinct implications.

Counting the union exactly, the two proofs reduce it from
4,812,800,765,460,480 to **4,717,402,159,841,280**. No cube loses half.
The largest remaining subcube has dimension 39 in 10,320 cases
and 40 in **99,600**. The full ZFC count falls from
8,707,657,430,125,556,783 to **8,630,806,282,177,740,635**.

Run the following with a census and property list from the same
revision. The default search uses the support and size limits above.
Use `--min-support` and `--max-seed` to change them. Repeat `--score`
to rank several proposals. A tilde negates a property. Rank first by
the number of maximum cubes cut and break ties by the mean fraction
excluded on those cubes. The output retains the sum of those fractions
as `score` and reports how many cubes have a contradictory fixed
background. A zero-hit rule has no mean loss. Only pursue a separate
search target if it cuts at least one current unretired maximum cube.

```sh
uv run python notes/cube-shattering/itemsets.py work/maxima.jsonl > work/families.jsonl
uv run python notes/cube-shattering/itemsets.py work/maxima.jsonl --family core-compact nowhere-locally-compact
uv run python notes/cube-shattering/itemsets.py work/maxima.jsonl \
  --score 'core-compact second-category submetacompact => ~nowhere-locally-compact'
```

## Closed discrete kernels

At `9899fa165`, **9,290** of the **99,600** maximum cubes leave
meta-Lindelöfness, core-compactness and the D-space property of
van Douwen jointly free. Under $T_0$ and countable metacompactness,
the first two imply the third. Refine the cover by opens way below
the whole space to a point-countable one and build a
[sticky kernel](../../content/theorems/point-countable-way-below-kernel.md).
Including cubes where some of these properties are fixed, this
implication scores $2180/4+4130/8+5390/16=1398.125$.

A different [refinement argument](../../content/theorems/submetacompact-closed-subspaces-kernel.md)
applies to submetacompact $T_0$ spaces with compact neighbourhoods.
It scores $460/2+3900/4+1720/8=1420$. In the
[saved cube](cube-9899fa165.json) all three hypotheses already hold,
so the D-space property is forced.

Together the [nine implications](discrete-kernels.txt) halve **460**
cubes, leaving **549,755,813,888** assignments in each. No fixed
background is ruled out. The other affected cubes retain $5/8$,
$23/32$, $3/4$, $55/64$, $29/32$ or $15/16$ of their assignments.
In all **11,700** affected cubes the largest surviving subcube has
dimension 39. The remaining **87,900** are still strong in dimension
40. The union of the original 99,600 cubes shrinks from
4,511,439,016,427,520 to **4,262,833,692,868,608** assignments,
counting overlaps once. The full ZFC count falls from
8,630,806,282,177,740,635 to **8,431,439,545,730,613,118**.

## Countable local π-bases and covering games

At `d74915338` there are **87,900** maximum cubes. In **3,040** of
them countable π-character, strategic $k$-Mengerness, $k$-Rothberger
and nowhere local compactness are jointly free, as is pseudoradiality.
Under the first three hypotheses a nonempty pseudoradial or
compactly coherent space has a compact neighbourhood somewhere.
The key [selection lemma](../../content/theorems/strategic-k-menger-escaping-selection.md)
uses a winning strategy on every subsequence of a sequence of covers.

The two implications score $3040/32=95$ and
$1040/16+2000/32=127.5$. On the [saved cube](cube-d74915338.json)
compact coherence is fixed true. Both implications together leave
$15/16$ of this cube, or **1,030,792,151,040** assignments. This
happens in 1,040 cases. Where both compact coherence and pseudoradiality
are free, three of their four settings exclude the same choice of the
other four properties, leaving $61/64$ in each of 2,000 cubes.

The other two [implications](choquet-games.txt) use a least point
in each irreducible closed subset of a strongly Choquet subparacompact
space. Neither affects the maximum cubes. Among the 87,900 cubes
no background is excluded and no cube is halved. In all 3,040
affected cubes the largest surviving subcube has dimension 39,
leaving **84,860** intact cubes of dimension 40.
The union of the original cubes falls from 3,595,931,303,804,928 to
**3,583,619,176,071,168** assignments. The full ZFC count falls from
8,431,439,545,730,613,118 to **8,097,958,556,166,533,990**.

### Following the original 40-dimensional cubes

A cube drops out of the maximum census as soon as it loses even
one assignment. To track the halfway threshold separately, take the
**148,810** cubes at `b643b7654`. Restrict each successive batch of
clauses to each original cube and count the assignments satisfying
all the restrictions so far. Here “halved” includes any larger loss.

| Last batch included | Intact | Halved so far | Newly halved |
| --- | ---: | ---: | ---: |
| [Compact closures](compact-closures-40.txt) | 115,170 | 520 | 520 |
| [Compact tests](compact-tests.txt) | 109,920 | 520 | 0 |
| [Compact regions](compact-regions.txt) | 99,600 | 520 | 0 |
| [Discrete kernels](discrete-kernels.txt) | 87,900 | 1,850 | 1,330 |
| [Choquet and covering games](choquet-games.txt) | 84,860 | 1,870 | 20 |

Of the 1,330 cubes newly halved by discrete kernels, 870 had already
left the maximum census. The final 20 had also left it. Ten retained
$8463/16384$ and ten retained $8645/16384$ before the games batch.
Multiplication by $15/16$ takes both fractions below half.

Across the five batches, 64 clauses reduce the union of the original
cubes from **6,704,861,634,625,536** to **5,814,810,905,149,440**
assignments, counting overlaps once. No fixed background of an
original cube becomes inconsistent.

## Small based loops

At `f2d3c5232` the **84,860** maximum cubes still have dimension 40.
In **10,560**, semilocal simple connectivity, finite dimension,
asphericity and torsion-freeness of the fundamental group are jointly
free while local path connectedness is fixed false. This suggests
revisiting the use of local path connectedness in the torsion proof.

The [based loop argument](../../content/theorems/aspherical-based-loops-closed-specialisations.md)
uses the path component with the topology generated by path components
of open sets. The dimension bound need only control refinements over
finitely many simplex images. Closed specialisations let us transfer
covering charts on these compact supports back to the original space.

In the [saved cube](cube-f2d3c5232.json), $T_0$ and submetacompactness
give closed specialisations. The forbidden combination has semilocal
simple connectivity, finite dimension, asphericity and nontrivial
torsion, together with either pseudonormality or collectionwise
Hausdorffness. This removes $(1/16)(3/4)=3/64$, leaving
**1,047,972,020,224** assignments.

Together the [twelve implications](based-loops.txt) cut all 10,560 of
these cubes, with the maximum loss of $3/64$ attained in 7,040.
Each affected cube retains a 39-dimensional face. No fixed background
is excluded. **74,300** maximum cubes remain intact in dimension 40.
The union of the original cubes falls from 3,439,379,745,865,728 to
**3,403,822,701,477,888** assignments. The full ZFC count falls from
8,097,958,556,166,533,990 to **8,088,562,874,167,297,928**.

## Closed points, compact neighbourhoods and paths

At `bd1b86ca5`, **74,300** maximum cubes have dimension 40.
The [eight implications](closed-point-bumps.txt) affect two disjoint
families.

* In the [saved cube](cube-bd1b86ca5.json), $T_0$ holds and limit point
  compactness fails. [Bump functions at closed points](../../content/theorems/pseudocompact-bumps-limit-point.md)
  exclude pseudonormality and pseudocompactness together with either
  core compactness or weak local compactness. The four properties are
  free, so the loss is $(1/4)(3/4)=3/16$, leaving **893,353,197,568**
  assignments. This happens in 780 cubes. In another 60 the loss is
  $3/32$.
* A [Menger strategy in a space of second category](../../content/theorems/second-category-strategic-menger-region.md)
  yields a nonempty open region on which each cover admits a finite
  selection with dense union. In a semiregular space, hereditary
  Lindelöfness or cardinality $\aleph_1$ then gives a countable local
  $\pi$-base somewhere. Applying the compact neighbourhood arguments
  for $k$-covers cuts 960 cubes, with losses from $3/256$ to $9/256$.

Two further implications in this batch give injective paths in
pseudoradial spaces and affect only assignments outside these maximum
cubes. All 1,800 affected cubes retain a 39-dimensional face. No fixed
background is excluded. **72,500** maximum cubes remain intact.
The union of the original cubes falls from 2,770,498,719,055,872 to
**2,739,473,787,912,192** assignments. The full ZFC count falls from
8,088,562,874,167,297,928 to **8,028,957,634,554,967,864**.

## Compact injections and finite orbits

At `9a77e8b92` the maximum dimension is 40 with **72,500** cubes.
In 2,160 of them all eight properties in the
[exclusion](radial-orbits.txt) are free. The [saved cube](cube-9a77e8b92.json)
is one of these. Each loses exactly $1/256$ of its assignments,
leaving **1,095,216,660,480** and a 39-dimensional face. None of
the fixed backgrounds is excluded.

The [underlying theorem](../../content/theorems/compact-injections-finite-commuting-orbits.md)
applies to a continuous injection into a pseudoradial compactly
generated coherent well-filtered $T_D$ space whose homeomorphisms
commute and have finitely many orbits. If the domain is infinite
compact Hausdorff, it has a nontrivial convergent sequence. This rules
out a copy of $\beta\mathbb N$.

There are **70,340** intact maximum cubes. The union of the original
cubes falls from 2,513,058,379,333,632 to **2,512,288,909,099,008**
assignments. Full ZFC counts fall from 8,028,957,634,554,967,864 to
**8,028,648,075,616,962,928**.

## Cut points, compact tests and sequences at cardinality $\aleph_1$

Starting at `a3ea2d512`, the [fourteen implications](aleph-one-and-compact-tests.txt)
reduce the full ZFC count from 8,028,648,075,616,962,928 to
**7,678,593,155,418,047,243**. This is **0.06432 effective bits**,
the base-two logarithm of the ratio. We used sampled global reach to
prioritise candidates, then counted exactly with all clauses together.

* An [isolated point in a cut-point space](../../content/theorems/isolated-cut-two-closed-specialisations.md)
  has two distinct closed specialisations. This forces $T_1$ under
  several different separation or covering hypotheses.
* Compact tests give sequentiality from a $\sigma$-locally finite
  $k$-network. A [countable dispersion set](../../content/theorems/compact-tests-countable-dispersion.md)
  also gives a criterion for sequentiality and countable tightness.
* At cardinality $\aleph_1$, thinning through the countable ordinals
  gives a [strong Choquet strategy](../../content/theorems/aleph-one-coherent-core-compact-choquet.md)
  in semiregular coherent core-compact $d$-spaces, and gives compact
  bounds under two $k$-cover hypotheses.

Only the strong Choquet implication cuts any of the 70,340 maximum
cubes. In the [saved cube](cube-a3ea2d512.json) strong Choquet is
fixed false and the five hypotheses are free. This excludes $1/32$
of its assignments, leaving **1,065,151,889,408**. In total 1,120
cubes lose $1/32$ and 560 lose $1/64$. All retain a 39-dimensional
face. No fixed background is excluded. **68,660** cubes of dimension
40 remain intact. The union of the original cubes falls from
2,488,435,331,825,664 to **2,483,977,961,078,784** assignments.

## Cut-point spaces and compact exhaustions

The [five implications](cut-points-and-games.txt) leave all **68,660**
maximum cubes at `175eed5e4` intact. Their dimension stays 40.
Nevertheless the full ZFC count falls from 7,678,593,155,418,047,243
to **7,033,220,728,931,399,271**, a reduction of **8.405%** or
**0.12666 effective bits**. This illustrates why we also look for
exclusions outside the maximum cubes.

* Every $T_1$ cut-point space is semi-Hausdorff. Under the countable
  chain condition, the [endpoints of an injective path](../../content/theorems/cut-point-space-ccc-path-endpoints.md)
  have disjoint open neighbourhoods. This gives Hausdorff and locally
  Hausdorff criteria.
* In a hereditarily Lindelöf countably paracompact space, a winning
  $k$-Menger strategy gives a countable family cofinal in the compact
  subsets.
* In a $W$-space the $k$-Menger selection property alone gives compact
  neighbourhoods.

## Compact subspace tests and the $k$-Menger game

Starting from `2a0e6a391`, the
[eleven implications](network-and-fan-tests.txt) leave all 68,660
dimension-40 cubes intact. The full ZFC count goes from
**7,033,220,728,931,399,271** to **6,880,484,819,782,652,472**,
a drop of **2.172%** or **0.03168 effective bits**.

* The [compact subspace criterion](../../content/theorems/compact-subspaces-hereditarily-lindelof-tests.md)
  only needs hereditary Lindelöfness on compact subspaces. This gives
  sequentiality tests using local countability, $G_\delta$ closed
  sets or a $\sigma$-locally finite network. Applying these eight
  implications first removes 43,734,557,306,647,696 assignments.
* In a Fréchet–Urysohn space with $\alpha_4$, a winning strategy in
  the $k$-Menger game gives [relatively compact neighbourhoods](../../content/theorems/relative-k-game-frechet-alpha-four.md).
  The three consequences for covering and local compactness remove
  another 109,001,351,842,099,103 assignments.

## Countable networks and dense sets

Starting from `6999363d2`, the
[seven implications](diagonal-and-dense-sets.txt) reduce the ZFC
count from **6,880,484,819,782,652,472** to **6,587,208,967,611,407,204**.
This is **4.262%** or **0.06284 effective bits**. All 68,660
dimension-40 cubes survive.

* With a $G_\delta$ diagonal, $\sigma$-relative compactness gives a
  [countable network](../../content/theorems/sigma-relative-diagonal-countable-network.md).
  Compact subspaces therefore have countable networks, giving
  countable tightness under compact coherence and two consequences
  of having compact neighbourhoods.
* A countable dense set supplies a network in a locally connected
  cut-point space by [taking pairs](../../content/theorems/cut-point-network-dense-pairs.md).
  Conversely, in a weakly Lindelöf Baire space a $\sigma$-locally
  finite network supplies a countable dense set.
* In a nondegenerate injectively path connected space every
  dispersion set is dense.

## Star-finite refinements and closed networks

From `a5fc2d464`, the [six implications](star-finite-covers.txt)
reduce the ZFC count from **6,587,208,967,611,407,204** to
**6,449,682,729,743,765,196**, a drop of **2.088%** or **0.03044
effective bits**. The 68,660 dimension-40 cubes remain intact.

* A winning $k$-Menger strategy gives [eventual coverage](../../content/theorems/eventual-compact-selections.md)
  of each compact set. With countable paracompactness this yields
  star-finite open refinements under compact coherence or pseudoradiality.
* Submetacompactness, compact neighbourhoods and a $G_\delta$ diagonal
  give a [closed network in locally finite layers](../../content/theorems/submetacompact-diagonal-closed-network.md).
  In particular every closed set is $G_\delta$.
* With local injective path connectedness, a countable dispersion
  set together with the isolated points is dense. Either countable
  extent or weak Lindelöfness makes this a countable dense set.

## Commuting homeomorphisms, paths and compact bounds

Starting from `38c071ece`, these
[eight implications](orbits-and-path-covers.txt) reduce the full
ZFC count from **6,449,682,729,743,765,196** to
**6,245,833,970,693,898,614**, a drop of **3.161%** or **0.04633
effective bits**. All 68,660 dimension-40 cubes remain intact.

* If homeomorphisms commute, each orbit meets
  [at most two quasicomponents](../../content/theorems/abelian-orbit-quasicomponents.md).
  Either open orbits or finitely many orbits give open components.
* In a cut-point space any dense connected subset is the whole space.
  When the space is path connected, [paths to a dense set](../../content/theorems/cut-point-path-cover.md)
  give cardinality, network and compactness bounds.
* In a $k$-Menger space a $\sigma$-locally finite $k$-network gives
  [hemicompactness](../../content/theorems/sigma-locally-finite-k-network-k-menger-hemicompact.md)
  by taking finite unions and intersections and enlarging the
  compactly bounded members.

## Compact closures from strategies and the H-space unit

From `83eb6c492`, the [five implications](strategy-closures-and-h-spaces.txt)
reduce the full ZFC count from **6,245,833,970,693,898,614** to
**6,127,196,893,214,141,040**, a drop of **1.899%** or **0.02767
effective bits**. The 68,660 dimension-40 cubes remain intact.

* In a collectionwise Hausdorff D-space, a closed set is compact if
  every open cover of the space has a finite subfamily whose union
  has [closure containing the set](../../content/theorems/collectionwise-d-compact-finite-closures.md).
  This applies to the Menger and $k$-Menger games.
* The [fundamental group at the unit](../../content/theorems/h-space-abelian-unit.md)
  of an H-space is abelian. Homogeneity transports commutativity
  to all basepoints, even in different path components.

## Weak bases and convergence

From `3f9d1ff7f`, the [eight implications](alpha-network-limits.txt)
reduce the full ZFC count from **6,127,196,893,214,141,040** to
**5,824,696,292,814,454,887**, a drop of **4.937%** or **0.07304
effective bits**. All 68,660 dimension-40 cubes survive intact.

* With a σ-locally finite $k$-network, $\alpha_4$ gives a decreasing
  sequence of sets at each point that [absorb converging sets](../../content/theorems/alpha-4-sigma-locally-finite-k-network-implies-alpha-1.md).
  This gives $\alpha_1$, weak first countability in sequential spaces
  and first countability in Fréchet–Urysohn spaces.
* In a $T_1$ space, failure of a weak basic set to absorb a converging
  set leads to [arbitrarily many simultaneous limits](../../content/theorems/weak-base-many-limits.md).
  Finite covering dimension rules this out. A local version of the
  argument works in Hausdorff neighbourhoods.
* A Baire countably paracompact strategically Menger space with open
  orbits has open neighbourhoods with compact closure at every point.

## Cozero sets, weak bases and compactness on orbits

From `8e81c98b7`, the [thirteen implications](compact-orbit-bounds.txt)
reduce the full ZFC count from **5,824,696,292,814,454,887** to
**5,709,363,486,980,589,307**, a drop of **1.980%** or **0.02885
effective bits**. All 68,660 dimension-40 cubes survive intact.

* In an F-space, cozero sets are closed under either
  [pseudoradiality](../../content/theorems/pseudoradial-f-space-closed-cozeros.md)
  or [local connectedness](../../content/theorems/locally-connected-f-space-closed-cozeros.md).
* On a countable space a [countable weak base gives a countable
  $k$-network](../../content/theorems/countable-weakly-first-countable-implies-countable-k-network.md).
  Apply this on countable open neighbourhoods in $\alpha_4$ spaces.
* In a pseudonormal space, a countably infinite set without accumulation
  points yields a [locally finite open expansion](../../content/theorems/pseudonormal-locally-finite-open-limit-points.md).
  Pseudocompactness precludes this under either extremal disconnectedness
  or complete regularity.
* In strategically $k$-Menger spaces with countable $\pi$-character,
  compact coherence or pseudoradiality gives [open sets with finite
  subcover bounds](../../content/theorems/open-relative-region-pi-character.md).
  Open orbits make these available at every point.

## Strategic covers and compact coherence

From `34e201b91`, the [five implications](compact-coherence-games.txt)
reduce the full ZFC count from **5,709,363,486,980,589,307** to
**5,366,756,019,914,359,915**, a drop of **6.001%** or **0.08928
effective bits**. All 68,660 dimension-40 cubes survive intact.

The [strategic $k$-Menger bound for $k_1$-spaces](../../content/theorems/k1-strategic-k-menger-sigma-relative.md)
alone removes 286,681,268,440,615,296 assignments. Failure of σ-relative
compactness would let the first player force the strategy to miss
successive points of an uncountable family. Some compact set contains
infinitely many of these points, giving a losing play. The same argument
works for [countably tight pseudoradial spaces](../../content/theorems/tight-pseudoradial-strategic-k-menger-sigma-relative.md).

For $k$-Menger spaces with a σ-locally finite network, apply the
compact bound lemma at singletons to obtain σ-compactness.
Separately, pseudocompactness and closed cozero sets give open
components, covering P-spaces and pseudoradial F-spaces.

## Compact tests for cozero sets in F-spaces

From `09f0167c5`, the [eleven implications](compact-f-space-tests.txt)
reduce the full ZFC count from **5,366,756,019,914,359,915** to
**5,335,416,822,472,420,186**, a drop of **0.584%** or **0.00845
effective bits**. The 68,660 dimension-40 cubes remain intact.

A nonclosed cozero set detected by a compact test yields a
[compact subspace mapping onto $\beta\mathbb N$](../../content/theorems/f-space-cozero-compact-surjection.md).
For a compact Hausdorff test the map has a continuous section. This
gives basic disconnectedness and open components under several
hypotheses ruling out the surjection or the embedding. The countable
spread implication for basic disconnectedness is also a consequence
of the other implications together with the earlier theory. The
count measures their joint effect.

## Finite orbits and neighbourhood games

From `ca40af095`, the [nineteen implications](orbit-minima-and-w-spaces.txt)
reduce the full ZFC count from **5,335,416,822,472,420,186** to
**5,265,315,119,086,357,808**, a drop of **1.314%** or **0.01908
effective bits**. The 68,660 dimension-40 cubes survive intact.

* With finitely many orbits and periodic homeomorphisms, each point
  has a [minimal specialisation](../../content/theorems/torsion-finite-orbits-minimal-specialisation.md).
  Pseudonormality gives compact point closures. With commuting
  homeomorphisms, only finitely many points have an indistinguishable
  partner.
* In a well-filtered $W$-space, [simultaneous neighbourhood games](../../content/theorems/w-space-irreducible-simultaneous-limits.md)
  yield a generic point of each nonempty irreducible closed set.
  The Hausdorff conclusion from unique sequential limits also follows
  from the other results and the earlier theory.
* In a pseudoradial $G_\delta$ space, countably many open sets defining
  a point closure let us [extract a sequence](../../content/theorems/gdelta-space-pseudoradial-sequential.md)
  witnessing failure of closedness.

## Compact trace selectors

From `ac778ae5b`, the [nineteen implications](compact-trace-selectors.txt)
reduce the full ZFC count from **5,265,315,119,086,357,808** to
**4,964,003,133,882,067,694**. This removes **301,311,985,204,290,114**
assignments, or **5.723%** and **0.08502 effective bits**. The countable
tightness corollary follows jointly from the other rules and the earlier
theory.

For a sequence, call an index set positive when its image has no compact
bound. The key step is that the [$k$-Menger property alone](../../content/theorems/compact-traces-select-k-menger.md)
lets us choose one index from each of a sequence of positive sets with
the chosen indices still positive. This replaces a $k$-Rothberger
hypothesis in the argument [bounding sequences](../../content/theorems/compact-bounds-strategic-sequences.md)
from a winning strategy. In particular a strategically $k$-Menger
$k_1$-space is $\sigma$-compact. A Markov strategy gives hemicompactness
in a $k_1$-space or a pseudoradial space.

Of the 68,660 maximum cubes, **680** are cut and **67,980** remain
of dimension 40. The table counts cubes separately, including overlaps.

| Fraction left | Cubes | Largest surviving dimension |
|---:|---:|---:|
| 3/32 | 140 | 36 |
| 27/128 | 120 | 37 |
| 41/128 | 80 | 38 |
| 19/32 | 140 | 39 |
| 83/128 | 120 | 39 |
| 89/128 | 80 | 39 |

In the [saved cube](cube-ac778ae5b.json), strategically $k$-Menger
and $k_1$ hold, while hemicompactness and weak local compactness fail.
This forces $\sigma$-compactness and rules out both Markov $k$-Menger
and core compactness. Countable $\pi$-character and nowhere local
compactness cannot both hold. Exactly **103,079,215,104** assignments
survive. Counting the entire old union without multiplicity, the number
of assignments falls from **2,374,790,497,173,504** to
**2,320,776,585,805,824**.

## Relative compactness and single choices

Starting at `1f7e6a24d`, the [seven implications](compact-trace-extensions.txt)
reduce the full ZFC count from **4,964,003,133,882,067,694** to
**4,855,618,722,319,982,224**. This removes **108,384,411,562,085,470**
assignments, or **2.183%** and **0.03185 effective bits**. All 67,980
dimension-40 cubes remain intact.

* In a $\sigma$-compact space, every sequence in a relatively compact
  set has [infinitely many terms in a compact set](../../content/theorems/sigma-compact-infinite-compact-traces.md).
  Hereditary Lindelöfness gives a [convergent subsequence](../../content/theorems/hereditarily-lindelof-relative-subsequence.md).
  Applying the compact trace argument gives hemicompactness for Markov
  $k$-Menger spaces under either hypothesis. The hereditary Lindelöf
  consequences for Markov strategies and core compactness also follow
  jointly from the other implications and the earlier theory.
* Countable paracompactness or the collectionwise Hausdorff property
  together with van Douwen's D-space property allows a winning
  $k$-Menger strategy to be [converted to single choices](../../content/theorems/k-cover-strategy-finite-closures.md).
  Each turn simulates a finite history. The compact intersection of
  response closures determines what the chosen open set must contain.
  Lindelöfness then leaves only countably many continuations to schedule.

## Minimal specialisations and covers

From `307def604`, [three implications](minimal-specialisations-and-covers.txt)
reduce the full ZFC count from **4,855,618,722,319,982,224** to
**4,818,352,920,019,526,356**, a reduction of **0.767%** or **0.01112
effective bits**. All 67,980 maximum cubes survive.

In a pseudonormal Lindelöf space it suffices that each point specialise
to a point whose closure is a [countable class of indistinguishable
points](../../content/theorems/countable-minimal-specialisations-paracompact.md).
Pseudonormality then lets us shrink a cover at the class, obtaining
paracompactness. Closed specialisations work for van Douwen D-spaces
and for spaces with the fixed-point property. Finitely many orbits
and periodic homeomorphisms give the more general condition.

## Local bases and sequential orbits

From `5876155fd`, [seven implications](local-bases-and-sequential-orbits.txt)
reduce the full ZFC count from **4,818,352,920,019,526,356** to
**4,709,038,037,527,375,250**, a reduction of **2.269%** or **0.03311
effective bits**.

The [local π-base theorem](../../content/theorems/core-compact-semiregular-tightness-pi-character.md)
cuts **120 of 67,980** maximum cubes. All four properties in that clause
were free in each affected cube, including the [saved cube](cube-5876155fd.json).
Each retains 15/16 of its assignments (1,030,792,151,040) and has largest
surviving dimension 39. The other 67,860 remain strong cubes of dimension
40. Counting overlaps only once, the union of the old maximum cubes
falls from 2,306,371,668,148,224 to 2,304,632,206,393,344 assignments.

A [somewhere dense compact set](../../content/theorems/compact-somewhere-dense-local-pi-base.md)
suffices to get a countable local π-base at one point, which gives two
applications to the $k$-Menger game. The remaining exclusions bound
[density from countable spread](../../content/theorems/countable-spread-exteriors-density.md)
and [cardinality from density and the action of homeomorphisms](../../content/theorems/sequential-semiregular-abelian-finite-orbits-density-bound.md).

## Covering and character bounds

From `fae0b4a5a`, [fifteen implications](covering-and-character-bounds.txt)
reduce the full ZFC count from **4,709,038,037,527,375,250** to
**4,460,933,048,153,677,686**, a reduction of **5.269%** or **0.07809
effective bits**. All 67,860 maximum cubes of dimension 40 survive.

* In a [hereditarily separable space](../../content/theorems/hereditarily-separable-cardinality-at-most-c-weight-at-most-c.md)
  each closed set is the closure of a countable set. At cardinality at
  most the continuum this bounds the number of open sets by the continuum.
  This implication alone excludes 88,305,909,717,184,322 assignments.
* [Hereditary Lindelöfness](../../content/theorems/countable-dimensional-hereditarily-lindelof-small-classes.md)
  or [countable spread and the Fréchet–Urysohn property](../../content/theorems/countable-dimensional-frechet-spread-small-classes.md)
  bound the size of a countable-dimensional space with countable classes
  of topologically indistinguishable points. Eleven implications give
  sufficient conditions on the classes.
* A [diagonal argument](../../content/theorems/gdelta-diagonal-countable-extent-cardinality.md)
  uses countable extent. With only $G_\delta$ points, we use
  [a network of exterior samples](../../content/theorems/semi-hausdorff-exterior-network.md)
  or [a chain of closed sets](../../content/theorems/hausdorff-lindelof-tight-gdelta-cardinality.md).

## Sequential and radial layers

From `393358e50`, [sixteen implications](sequential-and-radial-layers.txt)
reduce the full ZFC count from **4,460,933,048,153,677,686** to
**4,410,498,373,959,213,680**, a reduction of **1.131%** or **0.01640
effective bits**. All 67,860 maximum cubes remain intact.

* To [count a Hausdorff subspace](../../content/theorems/sequential-hausdorff-subspace-continuum.md)
  of a sequential space, apply the sequential covering argument in
  its closure. This avoids assuming the subspace itself is sequential.
* In a [pseudoradial space of countable spread](../../content/theorems/pseudoradial-spread-r1-tightness.md),
  either $R_1$ or local Hausdorffness gives countable tightness.
  On a zero-dimensional subspace of a radial space this gives the
  Fréchet–Urysohn property when the spread is countable.
* For [compactly generated well-filtered $R_0$ spaces](../../content/theorems/compact-tests-well-filtered-r0.md),
  compact intersections suffice to prove that a sequentially closed
  set is closed. This yields two sequentiality criteria and a
  countable tightness criterion.

## Light factorisation with a countable dispersion set

The [five implications](light-factorisation.txt) came from a census
combining the 309-property theory at `f18054784` with the additions
through `5e987e1a7`, `810bd18b1` and `73b8e9be9`. The combined theory
has 312 properties. The [saved cube](cube-2c7aefea2.json) is named after
the first nine digits of its theory digest. The base alone has 148,800
dimension-42 cubes, none of which are cut.

In the combined census, the five implications affect the same 25,920
of 179,800 dimension-41 cubes. Each affected cube loses $61/256$ of
its assignments and has largest surviving faces of dimension 40. None
has a contradictory fixed background. Of 11,886,437,955,796,992
assignments in the original union, 11,408,955,704,082,432 survive.
The 153,880 intact cubes cover 10,634,025,492,283,392 assignments.

The key observation is that in a hereditarily paracompact space any
[set of pairwise inseparable points](../../content/theorems/pairwise-contact-hereditarily-paracompact.md)
is Noetherian. With a countable dispersion set this forces such sets
to be countable. For $T_1$ targets this controls the limits of continua
in fibres, so maps from compact Hausdorff spaces admit a
[light factorisation](../../content/theorems/hereditarily-paracompact-light-factorisation.md).
Its middle space has [dimension at most one](../../content/theorems/light-map-countable-dispersion-dimension.md),
giving restrictions on homotopy groups and homology.

## Lindelöf cardinal constraints

From `74ec23044`, [three implications](lindelof-cardinal-constraints.txt)
reduce the full ZFC count from **4,410,498,373,959,213,680** to
**4,349,888,928,502,387,354**, a reduction of **1.374%** or **0.01996
effective bits**. All 67,860 maximum cubes on that branch survive.

For comparison, the same batch applied to `0f53b4391` reduces
**3,870,642,493,574,945,299** to **3,821,586,164,479,303,396**.
All 67,320 maximum cubes there survive. The difference of 540 cubes
comes from the implication from pseudoradiality and σ-compactness to
compact coherence in `75da15626`.

A [countably complete ultrafilter](../../content/theorems/lindelof-gdelta-points-below-measurable.md)
on a Lindelöf space converges, so it is principal if every point is
a $G_\delta$. In a hereditarily Lindelöf space the least closed
$G_\delta$ containing a point is connected. Applying this in the
complement of a [countable dispersion set](../../content/theorems/hereditarily-lindelof-countable-dispersion-continuum.md)
bounds the cardinality of the whole space by the continuum.

## Pytkeev selections, point-countable covers and small bases

At `d0ae0289b` the [eight implications](pytkeev-and-covers.txt) cut
5,760 of the 11,520 maximum cubes. All these cuts come from
[thinning finite selections in a Pytkeev space](../../content/theorems/pytkeev-countable-fan-tightness-strong.md).
Each affected cube, including the [saved cube](cube-d0ae0289b.json),
loses one quarter of its assignments and has largest surviving faces
of dimension 41. The other 5,760 cubes keep the maximum dimension at 42.
Counting overlaps once, 1,502,894,956,216,320 of the original
1,690,756,825,743,360 assignments in maximum cubes survive. The union
of the intact maxima has size 1,127,171,217,162,240.

The other seven implications came from the next dimension. To measure
them, add the compact sequence tests at `5e01a9f93`, the groupable
cover and arc results at `73b8e9be9` and the light factorisation results
at `59a4cd9e5` to the same starting theory. On this combined theory
the eight implications cut 52,280 of 153,880 dimension-41 cubes.
The Pytkeev implication reaches 46,440. The remaining implications
use [networks from exterior samples](../../content/theorems/meta-lindelof-exterior-network.md),
[bounds on point-countable stars](../../content/theorems/gdelta-countable-order-below-measurable.md)
and [shrinking neighbourhoods modulo Noetherian subspaces](../../content/theorems/hereditarily-paracompact-shrinking.md).
No fixed background alone is excluded.

Of the 10,634,025,492,283,392 assignments in this second union,
9,712,439,327,195,136 survive. The 101,600 intact maximum cubes
cover 7,371,143,132,479,488 assignments.

## Cellularity and irreducible sets

From `937f09073`, [eight implications](cellularity-and-irreducible-sets.txt)
reduce the full ZFC count from **4,349,888,928,502,387,354** to
**4,283,621,575,826,674,813**, a gain of **1.523%** or **0.02215
effective bits**. All 67,860 maximum cubes survive. On the combined
theory of `0f53b4391` and the preceding batch the count falls from
**3,821,586,164,479,303,396** to **3,763,491,459,287,994,577**.
The 67,320 maximum cubes there also survive.

A weakly Lindelöf extremally disconnected space satisfies the countable
chain condition if it has open components, countable π-character or
[countable tightness](../../content/theorems/weakly-lindelof-extremally-disconnected-tightness-ccc.md).
The open components case alone rules out 37,978,981,601,532,016
assignments on the branch.

In a hereditarily Lindelöf quasi-sober space, at most continuum many
[point closures](../../content/theorems/quasi-sober-hereditarily-lindelof-point-closures.md)
suffice to cover the space even if one first intersects each closure
with an assigned neighbourhood of its point. This bounds density by
the continuum and gives the same bound on cardinality for $T_D$ spaces.

## π-bases and extent

From `9642a4abe`, [four implications](pi-bases-and-extent.txt) reduce
the full ZFC count from **4,283,621,575,826,674,813** to
**4,260,462,550,219,529,337**. This removes **0.541%** of assignments
or **0.00782 effective bits** while preserving all 67,860 maximum cubes.
Including the additional clauses on `0f53b4391`, the same batch takes
**3,763,491,459,287,994,577** to **3,743,139,776,015,456,485**,
again preserving all 67,320 maximum cubes on that theory.

In a space of countable π-character satisfying the countable chain
condition, normality or [countable paracompactness](../../content/theorems/ccc-pi-character-countably-paracompact-extent.md)
rules out a closed discrete subset of size continuum. Countably many
members of local π-bases suffice to encode the relevant traces of open
sets on such a subset.

For an abelian homeomorphism group, [commuting translates](../../content/theorems/abelian-countable-orbits-invariant-opens-separable.md)
of countably many local π-bases give separability when the orbits
are open and the space is Lindelöf, or when there are finitely many
orbits and the space is hereditarily Lindelöf.

## Density and measurable bounds

From `0c3e86a10`, [fourteen implications](density-and-measurable-bounds.txt)
reduce the full ZFC count from **4,260,462,550,219,529,337** to
**4,236,404,499,949,294,929**, a reduction of **0.565%** or **0.00817
effective bits**. Each implication excludes additional assignments in the
order of the sorted clauses. All 67,860 maximum cubes remain. Including
the additional clauses from `0f53b4391`, the count falls from
**3,743,139,776,015,456,485** to **3,723,328,481,394,493,749** with
all 67,320 maximum cubes intact.

[Normality and disjoint neighbourhoods](../../content/theorems/normal-weakly-lindelof-collectionwise-hausdorff-extent.md)
give countable extent in weakly Lindelöf collectionwise Hausdorff spaces.
That clause removes 8,970,080,994,050,410 assignments on its own.

Given a dense subset of size at most the continuum, neighbourhood
traces on it distinguish points up to finite ambiguity in
[finite-dimensional $T_1$ spaces](../../content/theorems/t1-finite-dimensional-density-below-measurable.md).
This bounds the cardinality below every measurable cardinal.
[Countable fibres](../../content/theorems/below-measurable-countable-fibres.md)
let us lift bounds of this kind from the Kolmogorov quotient.

## Periodic translates

From `e07cc3e9a`, [eight implications](periodic-translates.txt) take the
full ZFC count from **4,236,404,499,949,294,929** to
**4,232,154,132,942,873,403**, a gain of **0.1003%** or **0.00145
effective bits**. All 67,860 maximum cubes survive. Including the
additional clauses on `0f53b4391`, the count falls from
**3,723,328,481,394,493,749** to **3,719,387,824,410,739,807** with
all 67,320 maximum cubes intact.

In a space of countable spread whose homeomorphisms commute and have
finite order, countably many translates of any open neighbourhood cover
the [orbit of its point](../../content/theorems/abelian-torsion-spread-orbit-cover.md).
With countably many orbits, countable π-character then gives
[separability](../../content/theorems/abelian-torsion-spread-countable-orbits-separable.md).
[Local covering conditions](../../content/theorems/abelian-torsion-spread-relative-lindelof-neighbourhoods.md)
give Lindelöfness by the same orbit argument.

## Dimension one and torsion

The [nineteen implications](dimension-one-fundamental-groups.txt) reduce the
full ZFC count on `2c9c1b8af` (#1171) from 4,232,154,132,942,873,403 to
4,156,114,619,440,787,899. This removes 1.79671% of the assignments
(0.026157 effective bits). All 67,860 maximum cubes of dimension 40 survive.

For [dimension at most one](../../content/theorems/dimension-one-refined-path-torsion.md)
we need only three chains in the periodic comparison. A path joining a
vertex to its translate gives a cycle on summing over the cyclic group.
Simple connectivity of the path cover makes that cycle a boundary, and
a refinement of multiplicity at most two makes the degree-two comparison
vanish. There is also a [based loop version](../../content/theorems/dimension-one-separated-specialisations.md)
using separation of closed specialisations.

As a sensitivity check, adjoining the clauses on the integration branch
at `0f53b4391` to both counts gives 3,719,387,824,410,739,807 before and
3,653,451,660,590,299,213 after (0.025805 bits). All 67,320 maximum cubes
in that comparison survive too.

## Choquet games and selection principles

The [ten implications](choquet-cover-selections.txt) reduce the full ZFC
count on `05bcaa459` (#1175) from 4,156,114,619,440,787,899 to
4,057,084,826,277,305,016, a gain of 2.38275% or 0.034792 effective bits.
All 67,860 maximum cubes of dimension 40 survive. Including the clauses
of the integration branch at `0f53b4391` on both sides gives a reduction
from 3,653,451,660,590,299,213 to 3,573,740,426,755,743,818 (0.031825 bits),
again with all 67,320 maximum cubes intact.

The key is to [choose from covers that depend on earlier choices](../../content/theorems/adaptive-open-cover-selection.md).
In a strongly Choquet Menger space every nonempty subset has a
[nonempty relatively open part](../../content/theorems/choquet-relative-selection-region.md)
contained in the ambient closure of the union of finitely many members
of each open cover. Under the Rothberger hypothesis one member suffices.
Applications give compact neighbourhoods, isolated points and countable
π-bases. A separate [second category argument](../../content/theorems/second-category-strategic-rothberger-region.md)
uses a winning Rothberger strategy.

## Winning strategies from relatively open pieces

The [three implications](choquet-winning-strategies.txt) take the full
ZFC count on `76277d29f` (#1176) from 4,057,084,826,277,305,016 to
4,021,227,131,233,396,389. This removes 0.88383% or 0.012808 effective bits.
All 67,860 maximum cubes of dimension 40 survive. Together with the
additional clauses of `0f53b4391` the comparison is 3,573,740,426,755,743,818
to 3,539,188,974,604,004,033 (0.014016 bits), with all 67,320 maximum
cubes intact.

The [strategy criterion](../../content/theorems/cover-strategies-from-relative-pieces.md)
uses the previous relative selection argument. Countable metacompactness
lets us combine strategies over increasing open sets by covering each
closed subset of their union with countably many closed pieces.
In particular, a [strongly Choquet paracompact Menger space](../../content/theorems/choquet-paracompact-menger-strategic.md)
is strategically Menger.

## Compressing finite responses into single choices

The [two implications](rothberger-compression.txt) reduce the full ZFC
count on `c846dcd80` (#1179) from 4,021,227,131,233,396,389 to
3,454,367,334,150,343,210, a reduction of **14.09669%** or **0.219214 bits**.
The ordinary open cover result alone leaves 3,514,085,546,681,618,781
assignments. All 67,860 maximum cubes of dimension 40 survive both results.

In [each of three games](../../content/theorems/strategic-single-targets.md),
a winning strategy for finite selections and the single-selection principle
together give a winning strategy for single selections. At any history,
the player can [collect a whole finite response](../../content/theorems/adaptive-compression.md)
in a finite block of turns. Otherwise the opponent could keep this from
happening forever, contrary to adaptive selection. For finite or compact
targets, [adaptive selection](../../content/theorems/adaptive-target-cover-selection.md)
follows by playing on the space of targets with its upper Vietoris topology.

Adding the extra clauses of `0f53b4391` on both sides gives a reduction
from 3,539,188,974,604,004,033 to 3,071,548,305,916,740,802 (0.204453 bits).
All 67,320 maximum cubes in that comparison survive.

## Aspherical spaces with torsion-free abelian fundamental groups

This [implication](aspherical-abelian-homology.txt) takes the full ZFC
count on `6030a1e9b` (#1181) from 3,454,367,334,150,343,210 to
3,319,793,857,007,543,772, removing 3.89575% or 0.057328 effective bits.
All 67,860 maximum cubes of dimension 40 survive. Including the additional
clauses now on main at `555552869`, the counts are 3,071,548,305,916,740,802
and 2,951,563,431,829,190,386 (0.057487 bits), with all 67,320 maximum
cubes intact.

The [proof](../../content/theorems/aspherical-torsion-free-abelian-homology.md)
uses marked singular simplices to handle spaces with no local connectivity
assumptions. The marked chains admit a contraction and a free action on
the generators by the fundamental group. Passing to orbits preserves
torsion-freeness in homology by [adjoining independent generators one at
a time](../../content/theorems/abelian-acyclic-chains-torsion-free-homology.md).

## Rothberger selections on compact sets

The [five implications](rothberger-compact-tuples.txt) reduce the full ZFC count from
3,319,793,857,007,543,772 to 3,279,982,300,230,210,760, a gain of 0.017406 effective
bits. All 67,860 maximum cubes of dimension 40 on this branch survive.

Combining Rothberger and k-Rothberger gives ω-Rothberger by
[selecting on compact tuples](../../content/theorems/rothberger-compact-tuples.md).
A [compact set on which selections fail](../../content/theorems/compact-small-rothberger-selections.md)
can be split recursively to witness at least continuum many points. Below that
cardinality, either σ-compactness or k-Rothberger suffices for Rothberger.
[Playing in blocks](../../content/theorems/strategic-rothberger-compact-selections.md)
also upgrades strategic Menger to strategic Rothberger at this cardinality under
countable paracompactness or in collectionwise Hausdorff D-spaces.

## Homology ranks and Euler characteristic

The [four implications](aspherical-abelian-ranks.txt) remove
143,373,847,325,358,969 assignments, reducing the full ZFC count from
3,279,982,300,230,210,760 to 3,136,608,452,904,851,791. This is a gain of
0.064483 effective bits. All 67,860 maximum cubes of dimension 40 on this
branch survive.

For aspherical spaces, [odd homology](../../content/theorems/aspherical-odd-homology-detects-torsion.md)
detects torsion in finitely generated abelian fundamental groups. In the
path connected case, [binomial ranks](../../content/theorems/aspherical-abelian-binomial-cycles.md)
also give finite generation of total homology for torsion-free groups and
vanishing Euler characteristic for infinite groups. Separately, the
[trace argument for H-spaces](../../content/theorems/path-connected-h-space-fg-homology-euler-zero.md)
applies with finitely generated total homology and a nonzero positive
rational homology group.

## Finite path components and prime coefficients

The [three implications](finite-path-component-homology.txt) reduce the
full ZFC count from 3,136,608,452,904,851,791 to 3,111,933,497,768,371,999.
They exclude 24,674,955,136,479,792 assignments (0.011394 effective bits).
All 67,860 maximum cubes of dimension 40 on this branch survive.

The [path component decomposition](../../content/theorems/finite-path-components-generated-homology.md)
extends the finite generation result for aspherical spaces with finitely
generated free abelian fundamental groups to finitely many components.
Euler characteristic zero guarantees this finiteness, as does
pseudocompactness when the path components are open.

For a rationally acyclic H-space with finitely generated total homology,
the [coefficient calculation](../../content/theorems/homology-modulo-integer-two-degrees.md)
gives Euler characteristic one over each prime field. The trace argument
then rules out positive-degree homology over each of these fields,
which forces integral acyclicity.

## Compact tests with closed specialisations

The [56 implications](compact-curve-tests.txt) reduce the full ZFC
count from 3,111,933,497,768,371,999 to 3,054,346,193,626,743,286.
They remove 57,587,304,141,628,713 assignments (0.026948 effective bits).
All 67,860 maximum cubes of dimension 40 on this branch survive.
Including the extra clauses on main at `f41c45cf7`, the same batch
removes 35,995,073,309,686,147 assignments (0.018899 bits), again
leaving all 67,320 maximum cubes intact.

The [compact support argument](../../content/theorems/compact-curves-aspherical.md)
works for a single based sphere, a loop together with a contraction of
a power, or a homology class together with a torsion relation. In each
case the closure of the image retracts to a compact Hausdorff space of
dimension at most one. This works even with a countable dispersion set
in place of the dimension bound. It gives 54 implications across the
different hypotheses supplying separation and closed specialisations.

The other two implications concern copies of the Stone–Čech compactification
of the natural numbers. In a coherent $R_0$ space, a sequence in a compact
set that has an ambient convergent subsequence also has
[a subsequence converging in that set](../../content/theorems/coherent-r0-subsequence-in-compact.md).
This excludes such a copy under either pseudoradiality or sequential
compactness.

## Compact tests at small cardinalities

On the 310-property theory at `db92c3930` the
[nine implications](compact-sequence-tests.txt) remove 18,180 of 118,880 maximum
cubes. The [saved cube](cube-db92c3930.json) retains one eighth of its
assignments, with largest surviving faces of dimension 39. Each of the
nine implications reaches a maximum cube. None contradicts the fixed
background of any of these cubes.

The union of the original maximum cubes contains 17,071,618,828,271,616
assignments. Of these, 15,767,167,467,257,856 still satisfy the theory.
The 100,700 intact cubes keep the dimension at 42 and their union
contains 13,743,448,670,601,216 assignments. The full ZFC count falls
from 17,434,863,855,289,971,524 to 16,621,605,077,294,341,492
(0.068915 effective bits).

One recurring obstruction is that at cardinality $\aleph_1$, compact
subsets are sequentially compact. When limits of sequences are unique
their intersections remain sequentially compact. A
[compactness criterion](../../content/theorems/aleph-one-gdelta-separated-compact.md)
lets us promote this to compactness under a local separation hypothesis.
For [subparacompact spaces](../../content/theorems/aleph-one-us-subparacompact-coherent.md)
apply it to the diagonal in a product of compact sets. A related
[countable intersection argument](../../content/theorems/countable-intersections-us-well-filtered.md)
handles filtered families of compact sets.

## Groupable covers and embedded arcs

On the theory at `5e01a9f93` the [two implications](groupable-arcs.txt)
reduce the number of maximum cubes from 100,700 to 76,280 at dimension 42.
The [selection theorem](../../content/theorems/strategically-menger-implies-omega-choose-groupable.md)
cuts 12,420 cubes in half, including the [saved cube](cube-5e01a9f93.json),
and removes one quarter of another 12,000. It uses the coarser topology
generated by a countable ω-subcover, where a winning Menger strategy
gives a relatively compact exhaustion. The
[arc theorem](../../content/theorems/coherent-connected-locally-arc-connected-implies-injectively-path-connected.md)
arose on a larger theory with additional properties. On this base it
strengthens the theory outside the maximum cubes.

Counting overlaps once, 12,551,337,547,923,456 of the original
13,743,448,670,601,216 assignments in maximum cubes remain consistent.
The intact maximum cubes cover 10,930,159,192,375,296 assignments.
The full ZFC count falls from 16,621,605,077,294,341,492 to
14,001,777,277,450,365,996 (0.247450 effective bits).

## Refining covers on compact sets in dimension one

The [nine implications](order-two-refinements.txt) remove
90,241,663,915,172,702 assignments. The full ZFC count falls from
3,054,346,193,626,743,286 to 2,964,104,529,711,570,584
(0.043267 effective bits). All 67,860 maximum cubes of dimension 40
on this branch survive. Including the additional clauses from
`f41c45cf7`, the count falls from 2,729,831,102,461,274,958 to
2,648,982,417,874,295,624 (0.043373 bits). All 67,320 maximum cubes
there also survive.

The [compact support criterion](../../content/theorems/order-two-compact-support-torsion.md)
gives torsion-free fundamental groups under three local conditions on
paths and three covering hypotheses. In the meta-Lindelöf case it
suffices to assume countable metacompactness. In the submetacompact
and D-space cases the dimension bound and the local condition suffice.

The key step is to [shrink twice](../../content/theorems/dimension-one-two-shrinkings.md)
on a compact set whose closure need not be compact. The
[decreasing family argument](../../content/theorems/dimension-one-bounded-core.md)
works with finite subsets of an arbitrary cover as indices. This
removes the need for a countable subcover on the closure.

## Finite fundamental groups and unbounded homology

The [two implications](finite-fundamental-homology.txt) remove
39,788,005,102,297,811 assignments, reducing the full ZFC count from
2,964,104,529,711,570,584 to 2,924,316,524,609,272,773
(0.019497 effective bits). All 67,860 maximum cubes of dimension 40 on
this branch survive.

A [finite nontrivial fundamental group](../../content/theorems/aspherical-finite-group-unbounded-homology.md)
at any point of an aspherical space forces nonzero integral homology
in arbitrarily high degrees. The argument compares marked singular
chains with the cellular chains of products of polygons. This rules
out finitely generated total homology. If all the fundamental groups
are finite, rational homology vanishes in positive degrees, so the
integral homology cannot be torsion-free either.

## Strong Choquet plays at cardinality $\aleph_1$

On the theory at `96e5e2394` the [two implications](aleph-choquet.txt)
cut 480 of 67,860 maximum cubes. Each cuts 360 cubes and 240 are common
to both. The [saved cube](cube-96e5e2394.json) loses $3/64$ of its
assignments. Each affected cube still contains a surviving face of
dimension 39. The other 67,380 cubes keep the maximum dimension at 40.

Counting overlaps only once, the union of the original maximum cubes
contains 2,299,413,821,128,704 assignments, of which 2,297,674,359,373,824
still satisfy the strengthened theory. The union of the surviving
maximum cubes contains 2,243,751,044,972,544 assignments. The full ZFC
count falls from 2,924,316,524,609,272,773 to 2,921,851,831,721,301,787
(0.001216 effective bits).

The common idea is to play open neighbourhoods way below the opponent's
moves. In a coherent core-compact $d$-space of size $\aleph_1$,
a play with empty intersection forces all replies to be dense in some
one of them, ruling out the [Baire case](../../content/theorems/aleph-one-baire-coherent-core-compact-choquet.md).
Such a play would also make every union of finite selections from the
replies compact. In a [$k$-Menger space](../../content/theorems/aleph-one-k-menger-coherent-core-compact-choquet.md)
some reply would then lie in a compact set, ruling out nowhere local
compactness.

## Controlling weight with Hausdorff subspaces

At `31063a49e` the theory has 307 properties. The two new coordinates,
pointed contractions and nontrivial point stabilizers, are free in every
maximum cube. There are 67,160 maxima of dimension 42, with a union of
8,863,678,627,577,856 assignments.

The [weight bound](hausdorff-layers-weight.txt) cuts 20 cubes, each by
$1/64$. In the [saved example](cube-31063a49e.json) and the other
19 affected cubes all six coordinates of the clause are free. Each
contains a surviving 41-dimensional face. There are **67,140** intact
maxima of dimension 42, covering **8,826,570,110,140,416** assignments.
The old union retains 8,863,098,806,992,896 consistent assignments.
The full ZFC count decreases by 3,834,944,374,455,868, from
9,360,563,588,801,705,644 to 9,356,728,644,427,249,776.

For a coherent core-compact $d$-space of size $\aleph_1$, countable
dimension provides a cover by [countably many Hausdorff subspaces](../../content/theorems/aleph-one-hausdorff-layers-weight.md).
If a suitable family of at most continuum many open sets fails to be
a basis, eliminate these subspaces in turn by shrinking open and closed
sets. The [sequence argument](../../content/theorems/aleph-one-way-below-stability.md)
forces the closed sets to stabilise in the shrinking neighbourhoods.
This contradicts the failure of the basis condition.

## Pointed contractions and the return to dimension 41

The [five implications](pointed-contractions.txt) halve every one of
the 67,140 maximum cubes at `68881dfba`. As in the
[saved example](cube-68881dfba.json), every cube fixes nonemptiness
and failure of contractibility. A contraction fixing each prescribed
point would in particular [give a contraction](../../content/theorems/nonempty-pointed-contractions-contractible.md).
The remaining half of each cube is intact.

The new maximum is **41**. Forcing pointed contractions gives maximum
dimension 34. Requiring the coordinate to be free gives maximum dimension
35, computed by deleting that literal in both signs from all clauses
while keeping the coordinate. If it is fixed false, releasing it in
the old theory gives a strong cube one dimension larger, since the old
clauses never mention it. Thus the **67,140** surviving faces are
exactly the new maxima. Their union has **4,413,285,055,070,208**
assignments, down from 8,826,570,110,140,416.

The full ZFC count goes from 9,356,728,644,427,249,776 to
4,681,717,051,332,456,614 (0.998966 effective bits). Each assignment
to the other coordinates allowed by the old theory still has at least
one extension. Exactly 3,352,729,118,831,726 have two. This large change
measures how much freedom disappears from a newly introduced coordinate.

## Point stabilizers, clopen sets and cut points

At `601316c44`, all 67,140 maxima leave nontrivial point stabilizers
free. The [twelve implications](point-stabilizers.txt) cut 15,120
of them in two families.

* In a disconnected space, a clopen set missing a point with trivial
  stabilizer [meets each orbit at most once](../../content/theorems/trivial-stabilizer-clopen-orbit-intersection.md).
  If the point’s orbit crosses the partition, the
  [group has at most two elements](../../content/theorems/trivial-stabilizer-crossing-clopen.md).
  This rules out a quarter of each of the 10,260 disconnected cubes.
  In 1,620 of them we can also use finitely many orbits, bringing the
  loss to three eighths, as in the [saved example](cube-601316c44.json).
* In the 4,860 connected cubes allowing finitely many orbits, a cut
  point and [torsion](../../content/theorems/torsion-cut-stabilizers.md)
  suffice. For a [globally fixed cut point](../../content/theorems/fixed-cut-point-stabilizers.md)
  we can patch maps across the cut. If it moves, torsion ensures
  that one side misses its orbit and every homeomorphism moving
  the cut point takes that side off itself. Further
  restrictions for abelian groups include a
  [semiregular case](../../content/theorems/semiregular-abelian-finite-orbits-cut.md)
  which increases the loss in 2,025 cubes.

No fixed background alone gives a contradiction here. Every affected
cube retains a 40-dimensional face. The old union falls from
4,413,285,055,070,208 to 4,065,321,736,470,528 assignments. The
**52,020** intact maxima, still of dimension **41**, cover
**3,045,217,712,209,920** distinct assignments. They all require
connectedness and infinitely many orbits.

The full ZFC count falls from 4,681,717,051,332,456,614 to
4,136,116,633,152,692,212 (0.178761 effective bits).

## How to repeat the experiment

Run from the repository root.

```sh
uv run python notes/cube-shattering/search.py
uv run python notes/cube-shattering/search.py --combined --census
uv run python notes/cube-shattering/search.py --replay
uv run python notes/cube-shattering/search.py --census
uv run python notes/cube-shattering/search.py --census --all-contexts
uv run python notes/cube-shattering/search.py --elementary --census
uv run python notes/cube-shattering/search.py --shatter-44 --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/scott-and-orbits.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/coherence-and-cuts.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/relative-compactness.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/closed-points.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/path-dispersion.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/quotient-curves.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/perfect-covers.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/finite-paths.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-closures.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/fixed-points-partitions.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/spread-and-quotients.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/closed-refinements.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/orbits-and-extent.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/dimension-and-torsion.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-games.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/refined-paths.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-closures-40.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-tests.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-sequence-tests.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/groupable-arcs.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-regions.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/discrete-kernels.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/choquet-games.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/based-loops.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/closed-point-bumps.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/radial-orbits.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/aleph-one-and-compact-tests.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/light-factorisation.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/cut-points-and-games.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/network-and-fan-tests.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/diagonal-and-dense-sets.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/star-finite-covers.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/orbits-and-path-covers.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/strategy-closures-and-h-spaces.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/alpha-network-limits.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-orbit-bounds.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-coherence-games.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-f-space-tests.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/pytkeev-and-covers.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/orbit-minima-and-w-spaces.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-trace-selectors.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-trace-extensions.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/minimal-specialisations-and-covers.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/local-bases-and-sequential-orbits.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/covering-and-character-bounds.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/sequential-and-radial-layers.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/lindelof-cardinal-constraints.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/cellularity-and-irreducible-sets.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/pi-bases-and-extent.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/density-and-measurable-bounds.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/periodic-translates.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/dimension-one-fundamental-groups.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/choquet-cover-selections.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/choquet-winning-strategies.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/rothberger-compression.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/aspherical-abelian-homology.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/rothberger-compact-tuples.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/aspherical-abelian-ranks.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/finite-path-component-homology.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/compact-curve-tests.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/order-two-refinements.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/finite-fundamental-homology.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/aleph-choquet.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/hausdorff-layers-weight.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/pointed-contractions.txt --census
uv run python notes/cube-shattering/search.py --batch notes/cube-shattering/point-stabilizers.txt --census
```

The default prints one maximum cube for the current checkout. Add
`--save-maxima work/maxima.jsonl` with a fresh file name to record every
current maximum, one JSON object per line. Unlisted properties are false.
Use `--current-census` to count the maximum cubes and the distinct
assignments in their union without replaying a batch. This also works with
`--retirements`. An assignment shared with a retired cube still counts
if an unretired maximum contains it.

In a batch replay, `--census` reports both how many assignments in the
old union satisfy the new clauses and the size of the new union of
maxima. If the dimension stays the same, only intact old maxima
contribute to the latter count. If it falls, the search enumerates
the new maxima afresh. Some can lie outside the old union.

`--batch` takes a list of implication IDs to remove and restore. The
Scott and orbits comparison uses the 19,876-clause theory and a baseline
with fingerprint
`b6b978742583a1cd140edfff62163ca19f73383632e848185fcec190aa24d0fa`.

Use `--combined --census` with the content at `77d1e3dbf` for the combined
result. It removes all 45 records in memory and restores them together.
The baseline fingerprint is
`b705da9ea212c050516780b58af04f130f548d55a96eb344b3715e99d3f8e643`.
Add `--patterns` to see each pattern of affected coordinates.

The original `--replay` mode
removes the four records in memory, recomputes the induced clauses, and
measures the effect of restoring the records. It prints the baseline
fingerprint and checks the corresponding saved cube when it recognises
the input. Use the content at `3fa5d5fbd` for the first comparison and the
content at `c10162590` with the four records added for the second. The
script uses the checkout's own loader. Use `--elementary` with the content
at `6f2288a14` to remove and restore the twenty follow-up implications
instead. Its baseline fingerprint is
`fc28cd9424aee05d5a15a71f8fbd3d3c4f48a44ef8537e16bda45f6c37b0cd3f`.
Use `--shatter-44` with the content at `fe03a41cf`. The baseline
fingerprint is
`c5ba9569c35a4c805832d87acd302defafc664df8da66c686dc3ccd022d3bdb0`.

The coherence and cut points comparison uses the 19,881-clause theory
and baseline fingerprint
`82b86b2c9d703489fe6d30b67a7b33c9d7751983c5cc05a1d95b6886ba5b631a`.

The relative compactness comparison uses the 19,911-clause theory
and baseline fingerprint
`863dd415ad2cd8f6b9ac39f377cc200b76ffa94b9c8315a619ed8d92366ebe3e`.

The closed points comparison uses the 19,930-clause theory and baseline
fingerprint
`4ca157e7c282bb47d967742c0a30569af761a7ba2a4699334e346fc364e4dc83`.

The path components comparison uses the 20,002-clause theory and
baseline fingerprint
`5f03f9681b5d9c0ecf6b828c0f60c6c0b43d192e678e497e49118409af68e92d`.

The quasi-sobriety and dimension one comparison uses the 20,032-clause
theory and baseline fingerprint
`b105eb73786fd6d00d6450e7ad23d2120e12d062b81b53029083d456de16c020`.

The Menger game and refinements comparison uses the 20,038-clause theory
and baseline fingerprint
`42756bf21429cdba466ec30f58965b6a5464294094589cf56276d454bdb8c917`.

The finite path images comparison uses the 20,057-clause theory
and baseline fingerprint
`e39746cee34d9f89e7aab5f8e3dadd2b0c060484834dc3b91f63f3e5e184175b`.

The compact closures comparison uses the 20,087-clause theory
and baseline fingerprint
`aff2f39851ebef01f59445ec16fe8d3b2c90f577d242c77beae233e59b94e495`.

The fixed points and partitions comparison uses the 20,100-clause theory
and baseline fingerprint
`578afbec2a55171cda60add637c5c5c3a7e02a235a856fc1b63cfea04c3ba196`.

The spread and quotient comparison uses the 20,162-clause theory
and baseline fingerprint
`553cf315b0e16c13026f36dbf8e34b1e379edbb064368fc3a9a50b674b1ceddb`.

The locally countable refinement comparison uses the 20,171-clause
theory and baseline fingerprint
`673eef86c98cfdadfb1578ada1a3a089c6db7ebd807bcf2b9c6bbcf0bbd6fac7`.

The orbits and extent comparison uses the 20,175-clause theory and
baseline fingerprint
`888f107825f28d330f499af9945f3b9c53f981bba36e682ccf9d05f53d4a8ecf`.

The compact tests comparison uses the 20,269-clause theory and baseline
fingerprint
`31dfa8cfe4e56c6cf695b05cb73c1e76562bdfdc3e2df4ea6a69605cf6301b9e`.

The compact regions comparison uses the 20,278-clause theory and baseline
fingerprint
`4a7bf59827dcbff0fd21bf432d2da13662a4f58ab4ac46106c9e103c3fbe55d7`.

The solver introduces two selectors per property, fixing it true or
fixing it false. At most one may be selected. Each non-tautological
clause must have a selected literal, since otherwise its free literals
can all be falsified at once. Conversely this condition suffices.
RC2 minimises the number of selected literals. Each reported cube is
checked directly against every input clause.

Replay blocks successive patterns of fixed and free choices on the
properties in the selected clauses until the optimum worsens or the search is
exhausted. It counts the remaining assignments by enumerating only the
affected free bits. The census blocks whole cubes instead. It also
minimises the number of additional fixed literals needed to satisfy the
new clauses inside each surviving pattern. When some optima survive
intact, filtering the original list gives the complete new census.
Otherwise the solver finds the lower optimum and enumerates its cubes.

To count a union without double counting, first group cubes by the values
of the coordinates fixed in every cube. Distinct groups are disjoint.
Inside each group remove common literals, then split on one remaining
coordinate at a time. The two branches count disjoint assignments, even
when a cube with that coordinate free appears in both. Each extra clause
forbids one partial assignment which can be restricted in the same way.
Cache the counts of repeated subproblems within a group.

For the global counts use the optional exact counter, as in the bounds
workflow. Add `--combined` for all 45 implications together,
`--all-contexts` for the conditional comparison or
`--elementary` for the three counts in the elementary exclusions table.

```sh
PYTHONPATH=src uv run --no-project --python 3.13 --with pyganak --with python-sat \
  --with pyyaml --with jinja2 --with markdown --with latex2mathml \
  python notes/cube-shattering/search.py --global-count
```

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
