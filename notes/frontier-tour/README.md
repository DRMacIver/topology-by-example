# A tour of minimal gaps

Start with the unconditional theory at
[`efc3048a7e`](https://github.com/DRMacIver/topology-by-example/commit/efc3048a7e4aedc474346ac9b23afc6e9fdc6748).
Which combinations of properties can a space have? The numbered notes
record the questions in signed form. A tilde means that the property
fails. Each question links to an implication ruling it out or to a space
realising all its signs.

## How to read the count

Each assignment passes three tests against the same starting evidence.

* It has a Boolean model of the theory.
* None of the screened spaces, existence results or constructions gives a witness.
* Omitting **any** one sign leaves a list with a named witness. This proves
  minimality, since every proper sublist omits at least one sign.

For each negative answer, its assignment is still satisfiable after
adding **all the other negative answers**. Thus the count excludes
consequences that SAT alone would give us from the other answers. A
mathematical argument may still do several jobs. For instance, in the
[first stop](01-compact-regions.md) the same nested sets explain a category
conclusion and a statement about countable character.

The [sampler](../../docs/frontier-tour.md) describes the finite scope of
the search for witnesses. The starting screen covered 9,186 spaces and
existence results, 118,709 additional recipes and 39,296 clauses. It
cannot rule out a construction elsewhere in the literature.

## How to reproduce the checks

The [sampler revision](https://github.com/DRMacIver/topology-by-example/commit/0ff98434cdd66f88e4d082069efc887afb98eadc)
contains the original mathematical data and the sampling code. Run the
following from the repository root, with a fresh path for the worktree.
Keep the snapshot for every subsequent check.

```sh
mkdir -p work/tour
git worktree add --detach work/tour/initial-checkout 0ff98434cdd66f88e4d082069efc887afb98eadc
snapshot="$PWD/work/tour/base.json"
(cd work/tour/initial-checkout && uv run python -m topology_by_example.frontier_tour snapshot "$snapshot")
uv run python notes/frontier-tour/audit.py "$snapshot" >work/tour/answers.jsonl
```

The audit checks the whole numbered series. Add `--expect N` with the
expected total to check its length. Each line of output gives the
assignment, the answer and the witnesses after each deletion. The
audit matches an excluded assignment exactly to the hypotheses and
negated conclusion of a checked theorem. For an example it requests
each sign from the unconditional verified profile. The separate
[claim checks](../../docs/verification.md) check the proofs themselves.

## Choosing questions

I drew triples with seeds 61172 (18,000 random proposals, proof bias)
and 7177 (50,000, example bias), quadruples with seed 85382 (90,000,
proof bias) and pairs with seed 958 (45,000, mixed). I also considered
weakenings of known implications and related questions suggested by the
arguments. I looked for hypotheses that could be pulled apart, examples
that exploit the difference, and proofs with uses beyond the initial
question. Scores and numbers of affected rows have no part in the draw.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
