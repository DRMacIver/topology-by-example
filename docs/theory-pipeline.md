# Finding consequences of the catalogue

The theory pipeline computes consequences of recorded evidence. Run it after
[checking the original claims](verification.md).

```sh
uv run tools/theory_pipeline.py update --audit
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run tools/theory_pipeline.py prove --recipe 'sum(real-line,real-line)' --want separable
```

`update` gathers the profiles of the available spaces, solved existential
questions and selected study recipes. It records the inconsistent goals,
matches, outstanding obligations and changes since the previous run in
`work/theory/report.json`. The reusable SAT state is in `state.sqlite`.
The model index and results are compressed JSON blobs. Plain JSON snapshots
from earlier runs are also readable. The reader checks each stored payload
against its checksum before decoding it.
The optional audit compares incremental results to an independent cold solve.

`prove` checks entailment from signed premises, an unconditional solved
existence question (`--solution ID`) or an evaluated recipe. For a conditional
recipe give each explicit assumption with `--assume`. The command writes
`request.json` with the premises, requested conclusions and any missing
literals. It fails on contradictory premises or an unsupported conclusion.
The result is an external deduction. It does not introduce a Lean theorem.

## Recheck the frontier after adding a theorem

Run `uv run tools/forcing_discovery.py frontier-crossjoin --leads-only`.
Add `--format json` to get the signed requirements, the theorem dependencies
returned by SAT, the hypotheses and their forcing models, and the sides
already recorded. Without `--leads-only` the report includes parsed questions
with no match.

The search reads the original declarations in the frontier modules and
the supplemental mined profiles. For an existence question it tests the
whole conjunction against named spaces and the implication clauses. For a
universal implication it does the same with the premises and negated
conclusion, so a witness is a counterexample. For a question about one
named space it checks that space's unconditional profile. Unsupported
expressions are skipped as a whole. The conditional search tests the
assumptions of individual implication theorems and suppresses a direction
already awarded. It does not enumerate all joint axiom choices or all
possible constructed spaces.

To include unnamed spaces, supply one or more construction expressions.
For example, to repeat the function space and free group search, run the
following once the corresponding operators are in the library.

```sh
uv run tools/forcing_discovery.py frontier-crossjoin --leads-only --format json \
  --construct 'pointwise-function-space(X, real-line)' \
  --construct 'pointwise-function-space(X, finite-discrete)' \
  --construct 'free-topological-group(X)' \
  --construct 'free-abelian-topological-group(X)'
```

Each occurrence of `X` in one expression stands for the same unconditional
named space. For example, `product(X, X)` tests squares. The command validates
operators, arities and fixed arguments. It uses only unconditional Lean-backed
properties of each construction. Matching recipes appear in `zfc_witnesses`.
The named-space and conditional searches still run as usual.

These are leads. Read the original Lean statement and verify the proof and
any required forcing declaration before recording a result. An unsatisfiable
core may use several lemmas and side conditions.

## Investigating a gap

`problem_implications.py` searches for inclusion of hypotheses, projections
of existential statements and dual questions. `literature_witness_search.py`
matches possible witnesses. `theorem_applications.py` ranks declarations
against missing signed properties. All three produce JSON research proposals.
Text matches and past search output cannot establish a new catalogue result.

Inspect the original declaration and its hypotheses before relying on a
proposal. A new claim needs a handwritten proof or a reference to an existing
proof. Check the submitted term against the precise target. After changing an
award, run `uv run tools/check_awards.py`. To select a proved existential
statement as a study witness, see [sparse studies](agents/sparse-studies.md).
