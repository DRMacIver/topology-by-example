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

## Interleaving the dichotomy and Miller forcing

[Reaping, grouping and the dichotomy](../../content/axioms/reaping-grouping-dichotomy.md)
are needed in a single extension. The topological implication is
[checked with this joint hypothesis](../../content/theorems/reaping-grouping-dichotomy-markov.md).
Here is the relative consistency argument by combining the cited
iteration and preservation results. This is an application of their
proofs. The precise joint statement is not the conclusion of Theorem 43,
and this calculation does not supply a formal forcing certificate.

Use the iteration in the [proof of Theorem 43 of Raghavan and
Todorčević](https://arxiv.org/abs/1305.5783v1), starting with CH and
a supercompact $\kappa$ with a Laver function. The proof uses proper
posets adding no reals for the individual $P$-ideals. Keep these
stages, replacing the real-adding forcing by Miller forcing. Reserve
the ordinals of ground-model cofinality $\omega_1$ for Miller forcing.
This restriction leaves the Laver bookkeeping argument unchanged.
In the supercompactness embedding, $\kappa$ itself is regular above
$\omega_1$ in the target before forcing, so stage $\kappa$ is available
for the guessed ideal. The required hypotheses at the other stages
are properness, countable supports and initial segments of size below
$\kappa$ using names in $V_\kappa$. These are as in the cited argument.
The dichotomy follows by the same argument. In particular we have
no use for the additional Laver property that gives the cofinality
calculation there.

For reaping take a ground-model $P$-point, which exists by CH. The
stages adding no reals leave its generated filter a $P$-point, since
countable sequences of subsets of $\mathbb N$ are coded by reals.
At the Miller stages use Lemma 1.5 of Goldstern, Judah and Shelah,
and at all limits use Lemma 3.2 and Theorem 4.1 of Blass and Shelah.
Thus the original $\aleph_1$ members still generate an ultrafilter.
They reap every subset of $\mathbb N$.

For grouping use the [reflection and tree argument for the Miller
model](../../content/theorems/miller-model.md). The proper iteration
has the $\kappa$ chain condition, $\kappa$ stays regular, and each
initial segment adds fewer than $\kappa$ reals. The last bound follows
by counting names below $\kappa$ in the ground model. Given at most
$\aleph_1$ families in the extension, close under choices of interval
witnesses and conditions forcing membership for the functions in
each initial segment. This gives a club below $\kappa$. Choose a point
$\alpha$ of this club of cofinality $\omega_1$. It has ground-model
cofinality $\omega_1$ as well, since we may take it to be the supremum of
a ground-model increasing sequence of length $\omega_1$ in a ground-model
subclub, using the chain condition. Every real present at $\alpha$ occurs
earlier. For each family, the old names whose membership is forced by
an initial condition in the generic give a subfamily in the stage
$\alpha$ model witnessing the interval condition there. The strict
record values of the Miller real added at $\alpha$ give the required
infinite set by the tree argument, and almost inclusion is absolute
to the rest of the iteration.

## Counting complete assignments

The catalogue snapshot of the all-properties scope records
427,587,579,247,780,475 candidates that survive all recorded conditional
tests. Of these, the 121 signs select 343,022,031,909,038,842, about
80.22%. The following counts keep the original coordinates and signs
fixed. The last line omits the extra partition principle to isolate the
part of the calculation that does not use its cited consistency result.

| Revision and scope | Surviving candidates | Cumulative exclusions | Fraction excluded |
| --- | ---: | ---: | ---: |
| `cb51b679da` | 343,022,031,909,038,842 | 0 | 0 |
| `ea3aab233d` | 327,265,252,393,574,786 | 15,756,779,515,464,056 | 4.5935% |
| `450c00871f` | 320,609,543,554,546,378 | 22,412,488,354,492,464 | 6.5338% |
| `f636af1ec4` | 309,458,872,779,047,902 | 33,563,159,129,990,940 | 9.7845% |
| `6d26d42c0c` omitting `continuum-partition` | 317,111,254,748,811,790 | 25,910,777,160,227,052 | 7.5537% |
| `cfdc322e4f` | 304,007,588,983,722,598 | 39,014,442,925,316,244 | 11.3737% |
| `48e6892e90` | 301,458,648,590,112,032 | 41,563,383,318,926,810 | 12.1168% |

For each revision, run the current [counting program](count.py) with
the repository root of that revision as the working directory. Keep
`ambient.txt` next to the script.

~~~sh
uv run python notes/ambient-products/count.py
uv run python notes/ambient-products/count.py --omit continuum-partition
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

The starting snapshot credits 804,750,946,729 complete profiles to the
conditional lower bound across all properties. The precise number of
these in the ambient region is unnecessary for a conservative comparison.
If $N$ is the initial count, $E$ the exclusions and $L$ that global
credit, at worst every one of the $L$ profiles occurs in the excluded
part. The proportion removed from the gap after accounting for that
credit is at least $(E-L)/(N-L)$. The total credit is under 0.00024%
of the original region. This calculation uses the recorded lower bound
and makes no assumption about the number of undiscovered witnesses.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
