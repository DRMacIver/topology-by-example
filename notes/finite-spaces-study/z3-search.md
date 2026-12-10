# Solver-guided witness search

`tools/finite_poset_z3.py` searches for finite T₀ spaces realizing signed
property assignments. There is one Boolean order variable per pair of
points in a chosen linear extension. Transitivity and the direction of
the variables make every satisfying assignment a partial order.

Use `--list-properties` to see which properties Z3 encodes and which
the finite-space evaluator checks after solving. The Z3 encodings
include connectedness, semiregularity, covering dimension at most one,
and Euler characteristic zero. The evaluator checks the whole profile,
including homology and the fundamental-group properties it can decide.
If it confirms the target and leaves other coordinates undecided, the
result goes into `partial_witnesses`. The `witnesses` field contains only
complete profiles in the format used by the frontier tool. With
`--known`, the search skips profiles already in that witness report.

```sh
uv run tools/finite_poset_z3.py \
  --min-points 4 --max-points 8 \
  --require 'connected,euler-characteristic-zero,~fixed-point-property' \
  --height 3 --timeout-ms 10000 --model-limit 100 --solutions 2
```

Use `--points` for an exact size. The range includes both endpoints.
`--height` bounds the number of points in a chain and `--min-relations`
bounds the number of strict comparable pairs from below.
`--seed-order` reads a witness with `n` and `covers`. Alternatively,
`--seed-name` selects a named witness in `--known`.
`--seed-placement` holds the seed fixed as an ideal, filter, or disjoint
summand. A known missing assignment can also be selected by its
zero-based `--target-index` in a `--frontier` report.
`--timeout-ms` supplies a budget per point count. The solver checks it
directly, and the evaluator checks it between stages and during the map
and automorphism searches. `--model-limit` counts labelled posets.
`--solutions` limits the number of distinct complete profiles.
`--random-seed` controls Z3's choice of models.

A run marked `exhausted` has visited every model satisfying the encoded
constraints at that size and with the chosen seed restrictions.
Undecided evaluations can still leave a target unresolved. Timeouts and
model limits describe bounded trials.

## Initial trials

The seed was the 31-point face poset of the real projective plane in
`search-with-targeted.json`. Each search used a 6,000 ms budget and a
100-model limit per size.

| Target | Search | Result |
|---|---|---|
| Disconnected with torsion in integral homology | 32 points, disjoint seed | Complete profile |
| Fails semiregularity and has torsion in integral homology | 32 points, seed as a filter | Complete profile |
| Covering dimension at most one and torsion in integral homology | 33 points, seed as a filter, at least 152 strict comparable pairs | Complete profile |
| Rigid with torsion in integral homology | 32–33 points, seed as a filter | A 32-point partial profile |
| Fixed-point property and Euler characteristic zero | 10–11 points, height at most three | Model limit at both sizes |

For example, the third trial is reproducible with the following command.

```sh
uv run tools/finite_poset_z3.py \
  --known work/finite-poset-study/search-with-targeted.json \
  --seed-name projective-plane-face-poset --seed-placement filter \
  --points 33 --min-relations 152 --timeout-ms 6000 \
  --require 'dim-at-most-one,~torsion-free-homology' \
  -o work/finite-poset-study/z3-trial-dimension-one.json
```

The three complete profiles cover 63 of the previous minimal gaps.
Adding only those complete profiles to the existing report gives 231
computed witnesses and leaves 2,090 unwitnessed profiles. The rigid
example confirms the requested pair. Its asphericity, abelian
fundamental group, and torsion-free fundamental group coordinates are
undecided by the evaluator. These are computed witnesses pending Lean
certificates.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
