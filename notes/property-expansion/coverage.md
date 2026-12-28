# Pairs and triples involving the additional properties

For later results see the [directed implication audit and compact
Hausdorff projection](sat/README.md).

The [81 properties](properties.md) extend a vocabulary of 313.
The audit at `f5b1a893e` uses all 394, including the properties omitted
from the bounds. The empty space is allowed.

## Two properties

For $P \Rightarrow Q$ the test is whether a space can have $P$ and fail $Q$.
The implication is a theorem if this is impossible and is false if there is
a witness. Count both directions on each pair of distinct properties.

| Outcome | One additional property | Two additional properties | Total |
| --- | ---: | ---: | ---: |
| Counterexample in ZFC | 47,767 | 6,028 | 53,795 |
| Implication in ZFC | 2,621 | 397 | 3,018 |
| Opposite answers under further assumptions | 122 | 11 | 133 |
| Conditional counterexample only | 16 | 7 | 23 |
| Conditional implication only | 7 | 1 | 8 |
| No answer recorded | 173 | 36 | 209 |
| **Total** | **50,706** | **6,480** | **57,186** |

Thus 56,813 directions have unconditional answers. The
[other 373 directions](conditional-and-open.csv) include the assumptions,
witnesses and exclusion rules wherever available. In 81 cases the
conclusion is [having cardinality below every measurable cardinal](../../content/properties/below-measurable.md).
The existence of a measurable cardinal is an extra hypothesis with no
relative consistency certificate here. Opposite conditional answers alone
do not establish independence. The status `missing` describes a gap in this
calculation. It need not be an open problem in the literature.
Many of these directions have short answers that have not been entered. For
example, the [convergence criterion](../../content/theorems/small-diagonal-cocountable-limits.md)
shows that the uncountable Fort space and ω₁ + 1 have no small diagonal, which
refutes most of the 64 directions ending in a small diagonal.

For 44 of the additions every direction has at least some evidence.
The largest group still lacking evidence concerns
[small diagonals](../../content/properties/small-diagonal.md), with 64 directions.

Taking **all four** sign patterns on each pair involving an addition gives
114,372 assignments. There are 110,532 witnesses and 3,332 exclusions in
ZFC. Among the other 508 assignments, 212 have opposing conditional results,
33 have only a conditional witness, 11 have only a conditional exclusion
and 252 lack either kind of evidence.

One sign pattern on the earlier vocabulary had only conditional witnesses at
`bc1c08a36` and now has a witness in ZFC. A [Dowker space of countable
π-character](parcels/neighbourhood-tests.md#a-dowker-space-of-countable-π-character)
is obtained as `attached-lines(marked-balogh)`. Both signs in this pair are
positive, so the gain does not enter the implication counts.

## Three properties

Each of the 5,054,508 sets of three distinct properties that meets the
[additional list](properties.txt) has eight sign patterns. There are
**39,729,761 answers in ZFC out of 40,436,064** (98.25%).
The [breakdown by property](triple-summary.csv) counts a triple once
under each addition it contains. Only the first row counts it once overall.

| Outcome | Signed triples |
| --- | ---: |
| Witness | 35,651,315 |
| A pair of signs is impossible | 3,543,611 |
| All three signs are needed for the exclusion | 534,835 |
| No answer for at least one pair | 338,642 |
| All pairs realised but no answer for the triple | 367,661 |

The direction $P \land Q \Rightarrow R$ corresponds to the sign pattern
$P, Q, \neg R$. Count each choice of conclusion once. There are three
such directions for each set of three properties. A witness refutes the
implication. An exclusion proves it, possibly because the hypotheses
are incompatible or a single hypothesis suffices.

| Additions in the triple | Signed patterns answered | Directions answered | Directions still to settle |
| ---: | ---: | ---: | ---: |
| 1 | 31,117,800 of 31,640,544 | 11,563,298 of 11,865,204 | 301,906 |
| 2 | 7,946,046 of 8,112,960 | 2,938,120 of 3,042,360 | 104,240 |
| 3 | 665,915 of 682,560 | 244,994 of 255,960 | 10,966 |
| **Total** | **39,729,761 of 40,436,064** | **14,746,412 of 15,163,524** | **417,112** |

The calculation uses 72,242 unconditional profiles, including named
spaces, existence theorems and consequences of construction laws.
A witness must be common to all three signs. After testing pair
exclusions, the program computes which signs follow from two fixed
signs and checks whether they contradict the third. A profile satisfying
all three signs and a proof of exclusion cannot both be correct.

In `triple-gaps.csv` each tilde negates a property. The last column gives
the smallest number of supporting profiles for any pair in the triple.
Zero identifies a missing pair. To reproduce the last column of the
table, keep the rows with exactly one tilde and count how many of the
three property names are in the additional list.

## Effect on the 273 counted properties

Projecting away the extra properties keeps the set of questions fixed.
Every realisable assignment to the 273 properties must extend to an
assignment satisfying the enlarged theory. The [sixteen examples](examples.md)
show how deductions through uncounted properties rule out combinations
of counted properties.

The table compares the same projection before and after the additions.
It gives the raw upper bound from the implications, before reductions
using the Kolmogorov quotient. The lower bound here uses named spaces
alone. Two partial profiles are distinguishable as soon as they disagree
on a property settled in both.

| ZFC calculation | `f5e71b497` | `f5b1a893e` |
| --- | ---: | ---: |
| Assignments surviving the implications | 923,163,339,431,280,746 | 922,437,386,710,588,761 |
| Distinguishable profiles of named spaces | 2,571 | 2,585 |

Thus 725,952,720,691,985 fewer assignments survive. The upper count is
exact for the clauses used. Some of the survivors may still have no
realising space. The [bounds calculation](../../src/topology_by_example/scoring.py)
also uses sums and other constructions to obtain stronger lower bounds.

To reproduce the table, run the following at each revision, substituting
its short commit ID for `REV`. Read `u_zfc` and `l_zfc_named` under
`result.bounds` in `all-counts.json`.

```sh
uv run --with pyganak==2.11.0 tools/scoring.py snapshot-part \
    --part all-counts --commit REV --out-dir work/expansion/bounds-REV
```

## Reproduction

From the repository root with the library built, run

```sh
uv run python -m topology_by_example.pair_coverage \
    --out work/expansion/coverage \
    --triples-with notes/property-expansion/properties.txt
```

The default calculation includes the [earlier construction expressions](../pair-completion/recipes.txt)
and the [list of 2,102 expressions](recipes.txt) used in this audit. It writes the triple summary
and gap list before adding any conditional evidence to the pair results.

In `all.csv`, keep the rows with a second property, different signs and at
least one property in the additional list. Put the positive property in
`premise` and the negative one in `conclusion`. Omitting the statuses
`witness` and `impossible` and sorting by these two names gives the list
of 373 directions. The [pair audit guide](../pair-completion/README.md)
explains the evidence columns.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
