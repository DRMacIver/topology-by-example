# A minimum clause basis for the projected rules

Start with the [signed rules checked against Lean](../universe-theorems.yaml).
Give truth values to some of the [27 properties](../universe-properties.md).
Can one assign all remaining properties and auxiliary principles so that
every rule holds? This is a finite Boolean question. A positive answer
leaves the set-theoretic existence question to the model constructions.

The following counts use no informal rules. A prime implicate is a
disjunction forced by the rules from which no literal can be dropped.
Equivalently, its negation is a minimal excluded combination of signs.

| Properties retained | Allowed assignments | Binary primes | Ternary primes | Four-literal primes | Five-literal primes | Minimum clauses |
|---|---:|---:|---:|---:|---:|---:|
| 13 exact | 101 | 46 | 0 | 0 | 0 | 18 |
| 14 further | 5,440 | 3 | 4 | 0 | 0 | 6 |
| All 27 | 47,360 | 85 | 85 | 54 | 1 | 50 |

There are no prime implicates of larger arity. This is a calculation on
the available rules. Additional theorems could rule out more assignments.
For the exact properties, all 101 assignments have Lean witnesses.

## The six clauses on the fourteen further properties

* F implies J.
* A and J together imply B.
* Al and Mp cannot both hold.
* T and V together rule out Al.
* T and V together rule out Mp.
* [F implies Hp](first-countable.md).

For example, the first two also give the seventh prime implicate, that A
and F imply B. Deriving the first clause uses E, which is among the
thirteen properties eliminated from this projection. Merely dropping
the rules mentioning E would lose it.

## The 50 clauses on all 27 properties

A tilde means negation. Every entry on the right is a separate conclusion
from the conjunction on the left. These clauses suffice to reconstruct
all the restrictions in the first table by propositional deduction and
projection.

| Hypotheses | Conclusions |
|---|---|
| Al | ~C, Hu, ~Mp |
| BN | I, ~M, Pa, T, ~Tr |
| C | ~D, ~E, Hu, N, R |
| Co | C, Hp, K, L |
| ~D | M, Me |
| E | J |
| F | E, Hp |
| X | E, T |
| Hu | M, Me |
| K | Hu, O |
| Z | Hu |
| L | M, O |
| Me | ~Pa |
| Mp | Me |
| R | Me, ~Z |
| V | ~X |
| A, C | B |
| A, J | B |
| A, X | O |
| Al, T | ~V |
| D, I | BN |
| D, T | X |
| Hp, ~E | M, O |
| T, ~Hu | X |
| Mp, T | ~V |
| N, X | O |
| A, E, Hu | O |
| K, L, X | B |
| E, Hu, N | O |

The last three clauses are necessary even if all the exclusions of pairs
and triples are given for free. Each has a Boolean counterexample to
itself satisfying all 224 other prime implicates.

The only five-literal prime is $D ∧ K ∧ L ∧ T ⇒ B$. It follows by
combining $D ∧ T ⇒ X$ with the
[countable spread argument](conditional.md#separability-and-countable-spread)
for $K ∧ L ∧ X ⇒ B$. Dropping any premise gives a Boolean assignment
satisfying the rules with the remaining premises true and $B$ false.

## Checking both bounds

The [projection](../../../src/topology_by_example/universe_basis.py)
eliminates an auxiliary variable by resolving every pair of clauses
containing opposite signs of it, then dropping clauses containing it.
Indeed, an assignment has no extension to that variable exactly when
two clauses demand opposite signs. Resolving on the retained variables
until saturation and removing subsumed clauses yields the prime
implicates. Test clauses for redundancy in order of decreasing length.

To check the resulting upper bound independently, first ask a SAT solver
to refute the negation of each retained clause from the original rules.
Then compare the two counts of allowed assignments, projecting the
original rules onto the selected variables. Inclusion and equal
cardinality give equality.

For the lower bound, find 50 excluded assignments such that for each
pair the signs on which they agree extend to an allowed assignment.
Any clause violated by two of them would use only those common signs
and hence would exclude the allowed extension too. Thus each clause
in any equivalent conjunction can eliminate at most one of these 50.
The same check works for the bounds 18 and 6. The minimum is over
conjunctive normal forms on **the retained variables alone**, counting
clauses of any length. It need not be a minimum number of mathematical
theorems.

## Reproduction

Run the following at the repository root. Each command checks the two
bounds. The CSV includes the original named Lean theorems supporting
every prime implicate. The obstruction lists consist of excluded
Boolean assignments.

```sh
uv run python -m topology_by_example.universes basis
uv run python -m topology_by_example.universes basis --exact
uv run python -m topology_by_example.universes basis --further
uv run python -m topology_by_example.universes basis --csv
uv run python -m topology_by_example.universes basis --obstructions
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
