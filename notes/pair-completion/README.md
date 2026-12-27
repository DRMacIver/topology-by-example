# Single properties and two-property squares

Run the coverage calculation from the root of a checkout with verified content and solutions.

```sh
uv run python -m topology_by_example.pair_coverage --out work/pairs
```

The file `all.csv` lists both signs of every property, followed by all four
entries of every square on two distinct properties. For a singleton the
second property and its truth value are blank. A one means true and a zero
means false. The scope includes the empty space. Restrict the two property
columns to the desired set to study a smaller collection. The calculation
may use intermediate facts from any property. The other file, `gaps.csv`,
contains the entries for which the search found no verified evidence.

## Directed implications, 20 December 2026

For $P\Rightarrow Q$, inspect the cell $P\land\neg Q$. A witness
refutes the implication. An exclusion proves it. Count each orientation
separately and include the empty space.

The [second audit](batch-2/research.md) covers 312 properties at
`15e2cb028`. The [complete conditional and open list](batch-2/conditional-and-open.csv)
includes the assumptions, witnesses, exclusion rules and bounty identifiers.
The [original 98 directions](batch-2/original.csv) and the
[28 gaps involving added properties](batch-2/new-properties.csv)
show how the two groups were settled.

| Outcome | Directions |
| --- | ---: |
| Counterexample in ZFC | 89,558 |
| Implication in ZFC | 7,124 |
| Opposing answers under additional hypotheses | 341 |
| Only a conditional counterexample | 3 |
| Only a conditional implication | 2 |
| Neither side verified | 4 |
| **Total** | **97,032** |

Of the 341 with opposing answers, 301 turn on the existence of
a measurable cardinal. This calculation gives no relative consistency
proof for the existence of such a cardinal. All nine directions with
at most one side verified have [catalogue bounties](batch-2/research.md#questions-still-requiring-a-proof-or-model).
Two equivalent universal implications share a bounty.

Seven of the eleven remaining gaps in the full squares concern spaces
having *both* properties. These are coexistence questions, including
whether a Dowker space can have pointed contractions. They do not affect
the table.

## Checkpoint on 15 December 2026

The [initial audit](batch-1/research.md) found 3,315 unanswered cells.
With the later catalogue results, proofs, examples and construction search,
17 remain. Each is the sole gap in its square. All 305 properties have
examples of both signs. Of the 610 examples only the negative sign of
[cardinality below every measurable cardinal](../../content/properties/below-measurable.md)
requires an extra hypothesis.

| Properties | Squares | Complete in ZFC | Complete including conditional answers |
| --- | ---: | ---: | ---: |
| Main 68 | 2,278 | 2,271 | 2,278 |
| Curated 100 | 4,950 | 4,935 | 4,950 |
| All 305 | 46,360 | 45,859 | 46,343 |

Of the 185,440 pair assignments, 176,714 have a direct unconditional
witness and 7,941 are excluded in ZFC.
Another 768 have conditional evidence. Among these, 517 have evidence
in both directions, 120 have examples alone, and 131 have exclusions alone.

The following 14 cells occur in open questions. A cell may represent
a variant of a published question. Each entry gives its own scope.

* Four ask whether a [Menger strategy](../../content/problems/two-markov-menger.md)
  or one of [three stronger strategies](../../content/problems/two-markov-menger-variants.md)
  can coexist with the failure of 2-Markov Menger.
* Four ask for Dowker spaces which are
  [contractible](../../content/problems/contractible-dowker.md),
  [symmetrizable](../../content/problems/symmetrizable-dowker.md),
  [uniquely homogeneous](../../content/problems/uniquely-homogeneous-dowker.md)
  or [embeddable in a topological W-group](../../content/problems/w-group-embeddings.md).
* Two ask whether proximal spaces can fail
  [this embedding property](../../content/problems/w-group-proximal.md)
  or [shrinking](../../content/problems/proximal-shrinking.md).
* Two concern [manifolds without CW structures](../../content/problems/manifold-cw-structures.md),
  with or without permission for a boundary.
* Two concern [fundamental groups and small loops in Toronto spaces](../../content/problems/toronto-fundamental-groups.md).

The other two cells have published answers awaiting formalisation.
There is a [Dowker group](../../content/problems/dowker-group.md), and
[monotone normality implies shrinking](../../content/problems/monotonically-normal-shrinking.md).
A [para-Lindelöf Dowker space](../../content/problems/para-lindelof-dowker.md) is
constructed in `OpenProblems/Resolved/DowkerConstruction.lean`. Its cell awaits
a page for the space.

The catalogue comparison also yielded 15 further ZFC resolutions and three negative
consistency results under GCH (TBE-OP-0035, TBE-OP-0359 and TBE-OP-1260).
The ordered sum of the double arrow and an interval also solves TBE-OP-9918.
That question already has an award for a different proof by Deklan Webster.
The [tower of free ultrafilters](../../content/problems/k-menger-k-rothberger.md)
answers questions about selection principles and
[relative hemicompactness](../../content/problems/relatively-hemicompact-not-hemicompact.md)
outside the numbered catalogue.

## Fortissimo square, 19 December 2026

The [square of the fortissimo space on the countable ordinals](../../content/spaces/fortissimo-square/results/separation.md)
settles all four memory questions from the December 15 checkpoint in ZFC.
It is strategically Rothberger and strategically $k$-Rothberger, hence
strategically Menger and strategically $k$-Menger, but fails to be
2-Markov Menger. The table above records the original audit.

## How to read an answer

Each evidence column is a JSON object keyed by hypotheses. The empty string
means no additional hypotheses. A tilde negates a hypothesis. A comma
separates simultaneous hypotheses. Separate keys are alternatives.
A named space, a construction applied to spaces, or an existence theorem
gives a witness. The exclusion column lists sufficient rules for the
contradiction. A characterisation label stands for its induced implications.
A label beginning with `consistent by` points to a signed consistency
award in the problem catalogue. It refers to the model supplied by that
award alone. No two such models are combined.

* **Witness** and **impossible** give unconditional answers. **By cases**
  means the same answer follows in complementary cases. Different spaces
  may serve in the two cases.
* **Both conditional** gives a positive answer under one hypothesis and a
  negative answer under another. **Conditional witness** and **conditional
  exclusion** record evidence for just one direction. The original square
  count accepts each of these. The directed audit keeps one-sided answers
  separate. These labels alone make no claim of independence.
* **Open** means that the exact assignment appears in a recorded open
  problem, listed in the `open_problems` column.
* **Literature only** links an exact assignment to a published answer in
  the `literature` column. It stays in `gaps.csv` alongside open and
  missing entries until there is a verified answer.
* **Missing** means that the search has yet to find an answer. A singleton
  needs an actual example of its sign. In particular an exclusion alone
  would leave the corresponding example request unsatisfied.

## Evidence and limitations

The calculation starts with the Lean-status claims in the current content.
It also reads the checked lemmas and example facts indexed by
[the forbidden triples](../forbidden-triples/README.md) and solutions of
generated single-carrier existence and named-space questions. For older
literature awards without a recorded direction it uses explicit positive
or negative theorem statements, skipping ambiguous signatures. Existence
theorems are kept separate even when some of their hypotheses agree.

Each recipe in the sparse studies and [the additional list](recipes.txt)
is re-evaluated from its operands and the transfer theorems. The list contains
expressions only. To test further constructions, supply a file of expressions
with `--recipes`. Each expression must denote a space under the hypotheses in
force. Named unconditional witnesses are preferred. The example search is
bounded and extending the list may improve it.

For a given space the solver adds a sign only if the opposite sign contradicts
its established facts and the applicable implications. It never treats a
satisfying truth assignment as a space. A second solver extracts and checks
the rule sets for exclusions. The audit is a calculation over formal results.
The CSV itself is not a collection of compiled Lean declarations. Content
entries and open-problem awards require their own checked proofs.

For example, the [branch vector space](../../content/spaces/branch-vectors/results/cozero.md)
has a proof of failure of cozero complementation under Martin's axiom
at $\aleph_1$. The audit checks the declaration and hypothesis against
the space record before using it. For the chosen marking there is now
also a [ZFC proof](../../content/spaces/branch-vectors/cozero-complemented.md).

The two cases for measurable cardinals use
`BelowMeasurable.iff_no_measurable_subset`. Without a measurable cardinal
all spaces satisfy the bound. Given a measurable cardinal, put the discrete
or indiscrete topology on a set of that size. The calculation makes no
claim that ZFC proves the relative consistency of such a cardinal.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
