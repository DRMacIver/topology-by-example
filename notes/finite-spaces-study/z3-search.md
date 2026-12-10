# Solver-guided witness search

`tools/finite_poset_z3.py` searches for finite T₀ spaces realizing signed
property assignments. There is one Boolean order variable per pair of
points in a chosen linear extension. Transitivity and the direction of
the variables make every satisfying assignment a partial order.

Use `--list-properties` to see which properties Z3 encodes and which
the finite-space evaluator checks after solving. The Z3 encodings
include connectedness, semiregularity, covering dimension at most one,
dispersion points, H-spaces, and Euler characteristic zero. For rigidity,
abelian homeomorphism group, and the two fixed-point properties, failure
is an existential map constraint. To search for the property itself, the
tool checks each candidate for an obstructing map and tells Z3 to exclude
all orders admitting that particular map. The evaluator checks the whole profile,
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
summand. `beat-filter` requires each added point to be an upper beat point when
removed in ascending label order, so the seed is a deformation retract.
`--seed-copies` fixes several disjoint copies of the same seed before the
extension. A known missing assignment can also be selected by its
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

## Trials with the expanded encodings

Searching with rigidity as a positive map constraint and the projective
plane as a beat filter produced a complete 33-point profile with rigidity
and torsion in both integral homology and the fundamental group. At 32
points, five learned map exclusions exhausted that seeded search.

```sh
uv run tools/finite_poset_z3.py \
  --known work/finite-poset-study/search-with-z3-trials.json \
  --seed-name projective-plane-face-poset --seed-placement beat-filter \
  --min-points 32 --max-points 35 --timeout-ms 12000 --model-limit 500 \
  --require 'rigid,~torsion-free-fundamental-group' \
  -o work/finite-poset-study/z3-expanded-rigid-torsion.json
```

| Further target | Seed and point counts | New complete profiles |
|---|---|---:|
| Abelian homeomorphism group, nonrigid, with homology torsion | Projective plane as a beat filter, 32–34 | 1 |
| Fixed-point-free homeomorphism and homology torsion | Two disjoint copies of the projective plane, 62 | 1 |
| Euler characteristic zero and fundamental-group torsion | Projective plane as a disjoint summand, 36 | 1 |
| H-space, covering dimension at most one, and homology torsion | Disjoint extensions of the 33-point dimension-one witness, 34–36 | 1 |
| H-space, fails semiregularity, and has fundamental-group torsion | Disjoint extension of the 32-point nonsemiregular witness, 33 | 1 |
| Fails the H-space property, covering dimension at most one, and has homology torsion | Disjoint extensions of the dimension-one witness, 37–38 | 2 |
| Fails the H-space property and semiregularity, with homology torsion | Disjoint extension of the nonsemiregular witness, 36 | 1 |

The fixed-point property with Euler characteristic zero remained
unwitnessed in an unseeded trial at 10–13 points with height at most three.
Allowing 500 models and 12 seconds per size produced map exclusions but
reached the model or time limits.

The nine distinct profiles cover 87 previously listed minimal gaps,
including 12 pairs. The new report has 240 computed witnesses and 2,081
unwitnessed profiles.

## Batch trials over the projected frontier

The batch runner accepts a projected report with a
`minimal_unwitnessed_assignments` list, a frontier report with a
`minimal_frontier` list, or a plain JSON list of lists of signed
property names.

```sh
uv run tools/finite_poset_z3_batch.py \
  work/finite-poset-study/projected-z3-coverage.json \
  --sizes 10 12 14 --timeout-seconds 2 --jobs 6 --model-limit 150 \
  --known work/finite-poset-study/search-with-z3-expanded.json \
  -o work/finite-poset-study/projected-z3-batch.json
```

Each assignment and size runs in its own process. The wall-clock limit
covers encoding, solving, and evaluation. An attempt stops being needed
at larger sizes once the evaluator confirms every requested literal.
Use `--all-sizes` to try every selected size for every assignment.
The runner saves a JSON checkpoint after each attempt. Rerun the same
command with `--resume` to finish unrecorded attempts. The report includes
the witnesses, elapsed times, and search status. Exhaustion applies only
to the specified size and search constraints. Attempts that hit a budget
leave the assignment undecided.

The two-second sweep tried all 40 minimal gaps across the specified
sizes. It returned 16 witnesses in 95 attempts, with 48 hard timeouts
and no worker errors. The witnesses realize 11 previously missing
complete projections of the 23 properties and cover 20 of the 40
minimal gaps. These are computational results pending Lean certificates.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
