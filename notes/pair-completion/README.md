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
  exclusion** record evidence for just one direction. The requested count
  accepts each of these. These labels alone make no claim of independence.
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

One-sided conditional results also count. For example, the verified
failure of cozero complementation in [the branch vector space](../../content/spaces/branch-vectors/results/cozero.md)
under Martin's axiom at $\aleph_1$ supplies a negative sign under that
hypothesis. The audit checks the declaration and hypothesis against the
space record before using it.

The two cases for measurable cardinals use
`BelowMeasurable.iff_no_measurable_subset`. Without a measurable cardinal
all spaces satisfy the bound. Given a measurable cardinal, put the discrete
or indiscrete topology on a set of that size. The calculation makes no
claim that ZFC proves the relative consistency of such a cardinal.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
