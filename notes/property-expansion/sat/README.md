# Implications and projections for the 81 additional properties

The [implication table](audit/implications.tsv) answers questions in both
directions between the [81 additions](../properties.md) and all 394
properties, and from each pair of additions to every other property.
The [projected CNF](audit/projection.cnf) describes the surviving assignments
to the 81 properties, compactness and Hausdorffness. The empty space is allowed.

The snapshot uses the mathematical inputs at `89cdc4b50f` and the
[recipes](recipes.txt) in this directory. It includes 73,018 profiles.
The tables are static, so [rerun the audit](#checking-and-reproducing-the-results)
before working on an open question. The [research log](research.md)
records intermediate counts and results for existing problems.

## Reading the table

Find a premise in the first column. For a pair use alphabetical order.
An unadorned name means the property is true, and `~` negates it.
In the last two columns a dash means the list is empty.

* A single addition has 393 possible conclusions of each sign. For an
  older property the table gives just the 81 additions as conclusions.
* A pair has 392 possible conclusions of each sign. Take the union of
  the consequences of each premise and the additional consequences on
  the pair's line. Discard the premises themselves. For example, countable
  pracompactness and a regular Gδ-diagonal together imply separability.
* The last column lists **all open conclusions** for the given premises.
  Any eligible conclusion of either sign that is neither forced nor
  listed as open has a counterexample. The counterexample can depend
  on a case split, as recorded in [cases.csv](audit/cases.csv).
* An impossible pair is marked separately. Every other positive pair
  has a common witness. All twelve impossible pairs include a copy of
  the Cantor set as one requirement.

The [summary](audit/summary.json) records counts. The single-premise
positive row counts each ordered pair of distinct properties once.
The two-premise rows exclude the 12 incompatible pairs. For example,
there are $(3240-12)\cdot392=1{,}265{,}376$ positive conclusions to test.

| Premises | Conclusion | Forced | Counterexample | Open in this audit |
| --- | --- | ---: | ---: | ---: |
| One | Positive | 3,072 | 53,930 | 184 |
| One | Negative | 266 | 56,890 | 30 |
| Two | Positive | 99,402 | 1,157,033 | 8,941 |
| Two | Negative | 11,488 | 1,252,660 | 1,228 |

Ten of the paired counterexamples use a split on whether the bounding
number is ℵ₁. This accounts for six positive and four negative conclusions.

The [single-premise](audit/single-open.csv) and
[two-premise](audit/paired-open.tsv) lists record evidence for the
*counterexample* assignment. For example, a conditional exclusion of
that assignment proves the implication under the stated assumptions.
Here is the breakdown for the positive conclusions left open above.

| Premises | Both kinds of evidence | Example only | Exclusion only | Neither |
| --- | ---: | ---: | ---: | ---: |
| One | 140 | 32 | 11 | 1 |
| Two | 4,066 | 1,475 | 765 | 2,635 |

The status `both conditional` does not certify independence. For
example, counterexamples assuming a measurable cardinal need an
existence hypothesis with no relative consistency proof here.
An open entry asks for a proof or an example. Some could be settled
by identifying another property of a known space. Only questions
investigated individually are candidates for the problem catalogue.

## Projected theory

The [DIMACS file](audit/projection.cnf) gives each property ID on a
comment line beside its variable number. A positive integer asserts the
property, a negative integer denies it, and zero ends the disjunction.
All 652 clauses must hold. The listed clauses are prime implicates,
and removing any one enlarges the set of models. Their conjunction
captures every consequence of the counting theory on these coordinates.

| Compact | Hausdorff | Admitted by the clauses | Witnessed in ZFC |
| --- | --- | ---: | ---: |
| Yes | Yes | 439 | 153 |
| Yes | No | 202,699 | 7,009 |
| No | Yes | 39,641,846 | 25,898 |
| No | No | 382,072,095 | 399,605 |
| **Total** | | **421,917,079** | **432,665** |

The final column counts the union of [1,466 direct profiles](audit/witnesses.csv)
and 432,492 profiles obtained by [finite sums](#finding-finite-sums).
Every surviving assignment outside that union remains open in this audit.
A partial profile cannot supply an example for an arbitrary completion.

The [compact Hausdorff table](audit/slice.csv) lists all 439 candidates.
Its `status` field and the [evidence file](audit/slice-evidence.tsv)
describe the direct search, which found 150 unconditional witnesses.
Finite sums supply the following three further witnesses, leaving 286
open. Rows are numbered from one after the header.

| Row | Unconditional example |
| ---: | --- |
| 328 | `sum(sum(double-arrow,double-arrow-square),compact-psi-selecting-branches)` |
| 329 | `sum(sum(torus,TBE-OP-5008),compact-psi-selecting-branches)` |
| 341 | `sum(sum(discrete-three,compact-psi-selecting-branches),compactification-interval-remainder)` |

## Checking and reproducing the results

The audit uses the [pair search](../../../src/topology_by_example/pair_coverage.py)
together with the [counting theory](../../../src/topology_by_example/profile_dag.py).
It takes consequences at every step of a construction. For $P \land Q \Rightarrow R$
it intersects the witnesses for $P$, $Q$ and $\neg R$, so all three
signs must hold on one space. If there is no witness, it checks whether
the three signs together contradict the theory. The follow-up searches
for conditional evidence, keeping distinct consistency hypotheses separate.
It applies guarded implications to ordinary examples as well as spaces
with additional facts under the given hypotheses. To reuse a calculation
for one space in two contexts, discard any extra clause already satisfied
by a known literal of the space. If the remaining clauses coincide, the
two theories have exactly the same completions of that profile. The search
checks these clauses jointly, including deductions that require a case split.

With `--split`, the audit also writes `slice-evidence.tsv`. Each entry
refers to a data row of `slice.csv`, numbered from one after the header.
The search includes all the signs in that row and the positive split
properties together. A partial example or a pair of different examples
covering complementary sets of coordinates does not suffice. A
conditional exclusion applies only under the stated assumptions.
The `status` field of `slice.csv` still records direct witnesses in ZFC.

The [projection](../../../src/topology_by_example/sat_projection.py)
forgets one variable at a time. If its incident clauses are $x\lor A_i$
and $\neg x\lor B_j$, the remaining assignment extends precisely when
every $A_i\lor B_j$ holds. This also works when one list is empty.
Removing redundant clauses along the way preserves the set of extensions.
The tool checks the final clauses against the original theory with
a second solver. It enumerates the compact Hausdorff assignments from
each formula and compares them. As a further check, counting directly
with pyganak on the original variables and counting on the reduced
formula gave the same numbers in all four cases.

The unconditional search covers all the stated questions. For the
conditional follow-up we used earlier runs to select witnesses,
exclusions and both branches of case splits, and checked them again
on the final inputs. The conditional evidence is therefore a lower
bound. In particular, `missing` records a gap in the search, and `open`
marks a conclusion without conditional evidence that has a linked open
problem. The contexts listed in `single-open.csv` are a selection.

From the repository root, after the usual catalogue checks, the
following command searches all the available contexts. It may find
further conditional evidence or case splits. Add `--zfc-only` to
reproduce the unconditional calculation before the ten case splits.

```sh
uv run python -m topology_by_example.implication_audit \
  --properties notes/property-expansion/properties.txt \
  --recipes notes/property-expansion/sat/recipes.txt \
  --conditional-recipes notes/property-expansion/sat/conditional-recipes.tsv \
  --split compact t2 --out work/recent-audit
```

This also produces `signed-pairs.csv` with all four signs for every pair,
`open.csv` with the conditional evidence for every outstanding implication,
and a witness index. For two premises, `paired-open.tsv` groups open
conclusions by status and shows one example and one exclusion when
available, each with its own assumptions. The full list of contexts
is in `open.csv`. To find a space refuting an implication, request
the premises and the negation of the conclusion. For instance,

```sh
uv run python -m topology_by_example.implication_audit \
  --out work/recent-audit --example sigma-discrete-base '~para-lindelof'
```

returns [branches with a common apex](../../../content/spaces/branch-stars/index.md).
The index contains only unconditional profiles. Consult [cases.csv](audit/cases.csv)
for examples obtained by splitting on a hypothesis and its negation.
To compute just the projection, run

```sh
uv run python -m topology_by_example.sat_projection \
  --properties notes/property-expansion/properties.txt \
  --split compact t2 --out work/recent-audit/projection.cnf
```

## Finding finite sums

Use the witness index from the same checkout to look for a space with
any specified signs on the 83 properties. For instance,

```sh
uv run python -m topology_by_example.sum_profiles --audit work/recent-audit \
  --example star-compact nodec '~countably-many-clopen-sets' '~quasi-h-closed'
```

can use the disjoint sum of [apex rows](../../../content/spaces/apex-rows/index.md)
and [tail stars](../../../content/spaces/tail-stars/index.md).
To count all complete assignments obtained directly or by this search,
and export them as bit strings in the order given on the first line, run

```sh
uv run python -m topology_by_example.sum_profiles --audit work/recent-audit \
  --split compact t2 --write work/recent-audit/sums.txt
```

The [search](../../../src/topology_by_example/sum_profiles.py) first
checks rules for binary sums of nonempty spaces. For example, each
summand must be compact to give a compact sum, but **one** noncompact
summand suffices to give a noncompact sum. We can use that fact even
if we know nothing about compactness of the other summands. Some
positive conclusions have an extra hypothesis. To preserve powerful
Lindelöfness it suffices that each summand after the first be compact.

The resulting count is a lower bound on the number of realisable
assignments. The search uses only unconditional examples and these
sufficient rules. A failed search leaves the question open unless
there is a separate proof of impossibility.

All 432,665 assignments were checked against the projection. A second
solver verified the binary sums step by step for every compact Hausdorff
sum and a sample of 1,200 further recipes, 1,351 checks in total.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
