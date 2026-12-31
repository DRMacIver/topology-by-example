# Products, implications and the remaining ambient profiles

The starting point is the projection at `cb51b679da` onto all 273 counted
properties. The pilot gives 343,022,031,909,038,842 candidate assignments
after imposing [the ambient conditions](ambient.txt). The first 24 signs imply the other 97. This
number includes any existing witnesses. Count every newly excluded
assignment once, irrespective of how many arguments rule it out.

The first targets are checked restrictions with a large effect after
conditioning on that region. Probes use a fixed sample for ranking and
exact projected counts for verification. A single witness for a partial
assignment gives no evidence for all its full extensions.

## Mathematical parcels

* The coordinator checks products and indiscrete doubling, derives
  obstructions from the available operator laws, and examines separation,
  convergence and specialisation. The coordinator owns all counting,
  integration, study and catalogue checks.
* The actions parcel examines the relations among orbits, homeomorphism
  groups and fixed points. Its results need checked topological proofs
  and statements in terms of the existing properties.
* The paths parcel examines local homotopy, paths, homology and dimension.
  The goal is unconditional implications for arbitrary spaces, with all
  required separation conditions stated.
* The covering parcel examines selection principles and refinements of
  open covers, including the non-Hausdorff setting.

A candidate restriction enters the calculation only after its hypotheses
and conclusion have been checked. Each mathematical parcel supplies
independent modules and proposed catalogue entries. The pilot's results
about preservation by operators are separate from the count of exclusions.

## Replaying the pilot

~~~sh
uv run python notes/ambient-products/replay.py --output work/ambient-replay
~~~

The first table, *leaves.csv*, gives 36 disjoint partial assignments
with unconditional witnesses. A question mark leaves a property open.
The script blocks all 36 and checks unsatisfiability under the 24
hypotheses. It checks that those hypotheses imply all 121 signs and
verifies every witness by evaluation and the sparse study recipe checker.

In *effects.csv* each pair gives an input bit followed by an output bit.
The theory rules out every missing pair. A remaining pair may still be
impossible. All four operations retain the 121 signs. Write $H$ for
the product of the Hewitt telophase and a circle.

* For the indiscrete double, 112 of the 152 varying properties retain
  both truth values. The output has countable extent, is collectionwise
  Hausdorff and is limit point compact.
* For $H\times Y$ it suffices that $Y$ is nonempty with open components.
  The product is connected exactly when $Y$ is. The same holds for path
  connectedness, both corresponding local properties, open path
  components, and the separation properties $T_0,R_0,T_1$.
* Multiplying an ambient space by $H$ times the divisor space forces
  the same three positive properties as doubling and retains $T_0$.
  It loses $R_0$. Using the large cofinite cross instead retains all
  three separation properties and forces nowhere local compactness.
  Both operations retain the four connectedness properties above
  and the property of having open path components.

For the middle calculation it matters that a strongly locally homogeneous
product with nonempty second factor would force a connected non-$R_1$
first factor to be strongly connected. For the last two, the obstruction
is basic disconnectedness of the second factor. The script uses the
catalogue's operator clauses throughout.

## A joint forcing certificate

The [joint model](../../content/theorems/reaping-grouping-dichotomy-model.md)
supplies all three hypotheses of the
[Markov Menger implication](../../content/theorems/reaping-grouping-dichotomy-markov.md).
The iteration underlying the proof of Theorem 43 of
[Raghavan and Todorčević](https://arxiv.org/abs/1305.5783v1) suggested
the construction. The joint statement needs an additional argument.

Starting with a countable transitive model with a supercompact cardinal,
first force diamond and fix a $P$-point in the resulting model of CH.
Use the supercompact iteration to obtain a forcing axiom for proper
orders preserving generation of a $P$-point by that fixed family.
This yields a small reaping family. Apply the axiom to Miller forcing
for grouping, and to the totally proper ideal forcing for the dichotomy.
Both applications take place in the same model.

The [certificate](../../lean/TopologyByExample/Axioms/Independence/ReapingGroupingDichotomy.lean)
gives a first-order sentence, its agreement in the universe with
the three hypotheses, and the model construction relative to a
supercompact. In particular the ideal quantifier ranges over
arbitrary sets.

## The partition model and the Cohen model

The [partition model](../../content/theorems/continuum-partition-model.md)
starts with a countable transitive model with a weakly compact cardinal.
The argument uses countable domains and finite partial binary functions
at the coordinates, allowing only finitely many old coordinates to change
in an extension. Countable covering and a partition argument on triples
give the two alternatives needed for bounding the number of regular open
sets. The [certificate](../../lean/TopologyByExample/Forcing/ContinuumPartition/Consistent.lean)
checks the sentence as well as the model. The
[specialisation to a supercompact](../../lean/TopologyByExample/Axioms/Independence/ContinuumPartition.lean)
lets the award checker use the result. Its
[applications](../../lean/TopologyByExample/OpenProblems/Resolved/SmallBases.lean)
give the negative direction for TBE-OP-2547, 8057, 8164, 9001, 9485,
9492, 11332 and 11358. All eight now have the positive direction as well.
For [9485](../../data/open-problems/solutions/TBE-OP-9485.yaml),
Deklan Webster's construction in the FinalRows model supplies the
positive direction. It reached the main branch during this calculation.

For 11332, the bound on regular open sets combines with a
[short closed cover argument](../../content/theorems/continuum-partition-theta-opens.md)
in the same partition model. This bounds all relatively open sets on
each zero-dimensional piece. The previous conditional projection already
removed the complete assignments in question using hereditary Lindelöfness
as an intermediate property in two separate models. The single-model
proof also settles the partial assignment.

The [Cohen trace model](../../content/theorems/cohen-row-traces-extension.md)
uses ordinary finite conditions. It has a different purpose. A countable
collection of possible traces gives a small set of representatives
for any countable family of open sets in a Rothberger space with bounded
selections. The covering number of the meagre ideal in this same model
then gives [single selections from ω-covers](../../content/theorems/cohen-groupable-omega-rothberger.md).
Its [certificate](../../lean/TopologyByExample/Axioms/Independence/CohenRowTraces.lean)
requires no large cardinal.

## Selecting points from a countable set

For a point in the closure of a countable set enumerate that set without
repetitions. Its subsets whose closure misses the point form an ideal on
the integers. In a $T_1$ space the ideal contains the finite sets. A
failure of the Pytkeev property makes it $\omega$-hitting. Countable
strong fan tightness gives positive selections, one point per positive
set in an arbitrary sequence. The
[block argument](../../content/theorems/schreier-strong-fan-pytkeev.md)
uses these selections twice. The first use, when the ideal fails to
capture certain tests on finite blocks, allows restriction to a positive
set with arbitrarily large gaps. The second contradicts a bound on the
possible growth of positive selections.

Unlike the two principles considered in the comparison counts below,
the [Schreier set principles](../../content/axioms/schreier-principles.md)
have a [formal forcing argument](../../content/theorems/schreier-laver-model.md)
using the Laver iteration. The implication concerns one model. In
particular, the counts do not identify countable strong fan tightness
and the Pytkeev property in ZFC.

## Finite intersections and compact traces

In the [Laver extension](../../content/theorems/laver-intersections-model.md)
one can pass from bounds on the membership patterns of individual points
in a sequence of open sets to simultaneous bounds for finite sets of
points. This gives [Hurewicz finite powers](../../content/theorems/laver-hurewicz-powers.md)
for Hurewicz spaces with the $\omega$-Lindelöf property. In this same
model the Schreier argument gives the
[Hurewicz property for Rothberger spaces](../../content/theorems/schreier-rothberger-hurewicz.md),
so the finite intersection argument applies to them as well.

Under PFA a [compact trace](../../content/theorems/bisequential-trace.md)
on a countable subset of a $k$-Menger space is bisequential. Given an
ultrafilter avoiding the compact sets, a decreasing countable family
in it already suffices to avoid them. This gives an infinite
compact-finite subset of any countable set without a compact bound.
In a $k_1$-space or a pseudoradial space this leads to
[compact bounds for relatively compact sets](../../content/theorems/bisequential-compact-bounds.md).
With countable fan tightness we obtain
[compact neighbourhoods](../../content/theorems/bisequential-compact-neighbourhoods.md).

For a $k$-Lindelöf space with countable fan tightness in which
compact-finite sets are locally finite, PFA also gives a
[compact witness for each closure point](../../content/theorems/bisequential-compact-witness.md).
In particular the [pseudoradial case](../../content/theorems/pfa-pseudoradial-fan-k-lindelof-coherent.md)
is compactly coherent. Countable tightness alone does not suffice.
The [one-point Lindelöf extension of a Bernstein set](../../content/theorems/lindelof-bernstein-tightness.md)
is a pseudoradial KC space with a countable $k$-network where the
added point is isolated in every compact set containing it, but is in
the closure of the original subspace. The example tests the hypothesis
and is outside the fixed ambient conditions.

## Countable spread and strong Choquet games

Under PFA the simultaneous play of strong Choquet games gives a
[countable family of open sets](../../content/theorems/pfa-choquet-spread-open-closures.md)
refining the closures of all nonempty open sets in a strongly Choquet
space of countable spread. Semiregularity turns this into a countable
$\pi$-base. In countable dimension, use the Baire property to work
in the interiors of the closures of the zero-dimensional pieces.
Choosing points on each of these pieces gives
[separability](../../content/theorems/pfa-choquet-spread-dimensional-separable.md).

The [Baire version](../../content/theorems/pfa-baire-spread-open-closures.md)
uses a class of families of open sets and a proper forcing to get the
same conclusion without a winning strategy for the second player. For
spaces of countable spread this gives separability in countable dimension
and countable π-weight under semiregularity or quasi-regularity.

## Playing against prescribed sets

A winning Menger strategy and a $G_\delta$-diagonal give a countable
family of closed sets separating ordered pairs. A filter argument
using this family gives
[hereditary Lindelöfness](../../content/theorems/strategic-diagonal-hereditarily-lindelof.md).
To [count the open sets](../../content/theorems/strategic-diagonal-open-sets.md)
close the family under finite intersections. Given an open set $U$,
record the labels $N$ for which the second player can be made to
select sets with union in $U\cup(X\setminus N)$. Pick one such move
for each label and repeat after that move. A point belongs to $U$ if
and only if there is a branch on which every label contains that point.

The [Hurewicz argument](../../content/theorems/hurewicz-finite-dense-region.md)
uses a sequence of covers, one for each test open set, with repetitions.
Second category gives a nonempty open set in the closures of the finite
selections at all late stages. In a paracompact space this leads to a
compact neighbourhood if there is a countable π-base or, under PFA,
if the space has countable spread.

## Two applications of closed points

For a point-countable open refinement choose a maximal set of closed
points meeting each member at most once. This set is closed discrete.
Under countable extent only countably many members meet it and they
cover all closed points. A countable homeomorphism group leaves only
finitely many points with an indistinguishable partner. Under
[countable metacompactness](../../content/theorems/countable-homeo-meta-metacompact-extent.md)
one can therefore cover all singleton closures by adding only finitely
many members. The same argument works with compact local closures.

In the [PFA argument for countable paracompactness](../../content/theorems/pfa-closed-points-countably-paracompact.md)
the closed points give a different kind of test. From decreasing closed
sets with empty intersection one can choose a sequence of closed points
which eventually misses every compact set. Separability supplies a common
countable set on which to compare tests by compact sets and by open sets.

## Two coarsenings of the countable ordinals

The questions about unique sequential limits and hereditary separability
led to [two examples](../../lean/TopologyByExample/Spaces/OrdinalRaysCompact.lean)
in ZFC. Call a set sparse if, outside any open neighbourhood of a fixed
finite set in the order topology, only finitely many of its points remain.
Use order-open sets which at each of their points omit only a sparse set
of predecessors. Additionally require a neighbourhood of each designated
point to contain a final segment.

In every uncountable subset find countably many pairwise disjoint bounded
clopen intervals each containing infinitely many of its points. The part
up to a common bound is countable and dense in the subset. Indeed, a
sparse exception cannot contain all these intersections. Convergent
sequences in the order topology, together with their limits, remain closed.
Every sequence has an order-convergent subsequence, so the coarsening has
unique sequential limits.

Any order-closed set containing a designated point is compact. A single
member of its open cover leaves at most a bounded part to cover. With all
points designated, the nonempty compact final segments have empty
intersection, answering TBE-OP-9695. Designating just the first two
ordinals makes each of their complements compact. The intersection has
an open cover by bounded initial segments relative to it with no finite
subcover, answering TBE-OP-10456. Neither witness is counted as a complete
ambient assignment.

## Compact bounds under PFA

In a radial $\alpha_4$ space the countable subspaces are strongly
Fréchet–Urysohn. In a $k$-Menger space under PFA, apply this to a
countable set approaching a compact set. If no neighbourhood cuts
out a compactly bounded part of the countable set, the compact trace
theorem supplies decreasing subsets approaching a common point of the
compact set but eventually avoiding each compact set. A convergent
diagonal contradicts this. The ultrafilter test for compact bounds
gives a single compact enlargement that works for every countable
set. Every countable intersection of open supersets of this enlargement
is a neighbourhood of the original compact set. Thus a sequence of
$k$-covers has a common open $k$-cover refinement. In particular we
can make single selections.

For a relatively compact sequence in finite dimension with compact point
closures, consider the limits of its image along each ultrafilter on the
indices. Each set of limits is nonempty and compact. Keep a minimal
closed set meeting all these sets for extensions of a countably generated
free filter. Under PFA, countable spread or countable tightness with
$\mathfrak c=\aleph_2$ allows successive refinements to force a
subsequence to converge in a Lindelöf space. The obstruction to
continuing the refinements indefinitely is the finite bound on the
number of limits with disjoint point closures. Together with the
compact trace theorem this gives compact bounds for relatively compact
sets in the corresponding $k$-Menger spaces.

For a hereditarily separable finite-dimensional space, PFA gives a
[criterion for countable metacompactness](../../content/theorems/pfa-separable-tests-criterion.md).
It suffices, and is necessary, that each singleton have countably compact
closure. Given an increasing open cover, call a set bounded if some
member contains it. If countably many bounded closed sets do not cover
the space, the intersection theorem gives countably many tests with
unbounded closures. Repeatedly choosing point closures that escape
the cover and avoid the earlier choices produces $d+2$ disjoint closed
sets in dimension at most $d$. Their open expansions must have a common
point by the tests, contradicting the dimension bound.

Two further arguments use Hausdorff neighbourhoods. Almost hereditary
Lindelöfness gives [a countable intersection isolating each point](../../content/theorems/locally-hausdorff-almost-hereditarily-lindelof-imply-gdelta-points.md)
within such a neighbourhood. Pseudoradiality gives
[sequential compactness of compact Hausdorff images](../../content/theorems/locally-hausdorff-pseudoradial-images.md)
in a locally Hausdorff space. This rules out a copy of $\beta\mathbb N$.
For pseudoradial spaces the same exclusion follows from either
[uniqueness of sequential limits](../../content/theorems/pseudoradial-us-no-beta-nat.md)
or [finite dimension and $R_0$](../../content/theorems/pseudoradial-finite-dimensional-r0-no-beta-nat.md).

## Counting complete assignments

The catalogue snapshot of the all-properties scope records
427,587,579,247,780,475 candidates that survive all recorded conditional
tests. Of these, the 121 signs select 343,022,031,909,038,842, about
80.22%. The following counts keep the original coordinates and signs
fixed. The comparison runs omit the continuum partition and reaping
grouping principles to measure their contribution to the reduction.
From the Laver calculation onwards both runs retain the Schreier
principles and their checked model. The series ends at `85cb79f555`,
before integrating changes from the main branch, so that unrelated
changes to the catalogue do not enter the comparison.

| Revision and scope | Surviving candidates | Cumulative exclusions | Fraction excluded |
| --- | ---: | ---: | ---: |
| `cb51b679da` | 343,022,031,909,038,842 | 0 | 0 |
| `ea3aab233d` | 327,265,252,393,574,786 | 15,756,779,515,464,056 | 4.5935% |
| `450c00871f` | 320,609,543,554,546,378 | 22,412,488,354,492,464 | 6.5338% |
| `f636af1ec4` | 309,458,872,779,047,902 | 33,563,159,129,990,940 | 9.7845% |
| `6d26d42c0c` omitting `continuum-partition` | 317,111,254,748,811,790 | 25,910,777,160,227,052 | 7.5537% |
| `cfdc322e4f` | 304,007,588,983,722,598 | 39,014,442,925,316,244 | 11.3737% |
| `48e6892e90` | 301,458,648,590,112,032 | 41,563,383,318,926,810 | 12.1168% |
| `31e764fba5` | 291,084,625,097,671,296 | 51,937,406,811,367,546 | 15.1411% |
| `31e764fba5` omitting both additional principles | 310,113,053,471,917,890 | 32,908,978,437,120,952 | 9.5938% |
| `66d8aa4ef4` | 286,882,583,768,591,756 | 56,139,448,140,447,086 | 16.3661% |
| `a390949844` | 276,929,846,438,038,198 | 66,092,185,471,000,644 | 19.2676% |
| `a390949844` omitting both additional principles | 299,009,542,719,522,662 | 44,012,489,189,516,180 | 12.8308% |
| `52469316b2` | 265,600,465,522,742,774 | 77,421,566,386,296,068 | 22.5704% |
| `70855c0ec0` | 264,348,434,237,289,258 | 78,673,597,671,749,584 | 22.9354% |
| `70855c0ec0` omitting both additional principles | 285,562,684,290,186,230 | 57,459,347,618,852,612 | 16.7509% |
| `8c45050aa7` | 259,994,496,217,894,486 | 83,027,535,691,144,356 | 24.2047% |
| `671454d9cb` | 240,239,827,172,104,894 | 102,782,204,736,933,948 | 29.9637% |
| `3341a37f1e` | 237,243,999,060,208,162 | 105,778,032,848,830,680 | 30.8371% |
| `5550c5884d` | 232,799,446,833,980,638 | 110,222,585,075,058,204 | 32.1328% |
| `600dc512f0` | 231,763,325,496,521,006 | 111,258,706,412,517,836 | 32.4349% |
| `dced858201` | 230,013,407,596,028,302 | 113,008,624,313,010,540 | 32.9450% |
| `900313ba11` | 228,004,664,249,617,766 | 115,017,367,659,421,076 | 33.5306% |
| `cfda5899e4` | 225,694,076,528,719,132 | 117,327,955,380,319,710 | 34.2042% |
| `ad63afabbe` | 223,728,282,307,503,864 | 119,293,749,601,534,978 | 34.7773% |
| `85cb79f555` | 222,434,428,778,977,144 | 120,587,603,130,061,698 | 35.1545% |

For each revision, run the current [counting program](count.py) with
the repository root of that revision as the working directory. Keep
`ambient.txt` next to the script.

~~~sh
uv run python notes/ambient-products/count.py
uv run python notes/ambient-products/count.py --omit continuum-partition
uv run python notes/ambient-products/count.py --omit continuum-partition --omit reaping-grouping-dichotomy
~~~

The conditional count tests the existence of an extension to the
auxiliary properties separately for each context. It never requires two
different extensions of set theory to assign their auxiliary properties
in the same way. A failure in one context suffices to exclude a candidate
from this count. This is a conditional resolution of the row and does
not in general establish a ZFC exclusion. The option `--unconditional`
instead uses only the unconditional clauses, giving a different starting
population.

After substituting literals forced by the ambient conditions over ZFC,
the program eliminates the uncounted properties by resolution. For a
variable $p$, delete the clauses containing it in either polarity and
add each non-tautological resolvent unless already implied. This gives
exactly the assignments that extend to at least one value of $p$.
Constraints on the counted properties can be added before this projection
or afterwards with the same result. The program uses this observation
to carry forward the intersection as it processes the contexts. Finally
it splits the result into disjoint cases, counts each projected formula
and adds the counts. Sampling helps choose the next proof to attempt.
It plays no part in this total.

The starting snapshot records a conditional lower bound of
804,750,946,729 profiles globally. This is a separate statistic.
A profile witnessed in one model can fail the test in another, and the
lower bound does not identify every witnessed profile in the region.
Following the [counting conventions](../model-counting.md), the table
reports the change in the number of candidates surviving all tests.
It does not measure the fraction of genuinely unwitnessed profiles
resolved. No partial witness contributes to the exclusions.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
