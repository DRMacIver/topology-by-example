# How much of the dispersion experiment is proved?

[The Lean constructions](lean/README.md) realise **34,959 of the 65,536
assignments** (53.34%) without extra set-theoretic assumptions.
The [lower bound](../../content/theorems/dispersion-profile-bound.md)
counts distinct assignments. All nine catalogue families have Lean proofs.

| Source of assignments | Proposed | With a checked witness |
|---|---:|---:|
| [Without a countable dispersion set](lean/prism.md) | 30,720 | 30,720 |
| [With a countable dispersion set](lean/dispersion.md) | 3,392 | 3,392 |
| Earlier examples outside both families | 364 | 364 |
| Additional assignments with a countable dispersion set | 0 | 483 |
| **Total** | **34,476** | **34,959** |

The earlier [3,093 cases](../../content/theorems/dispersion-elementary-profiles.md)
were a partial formalisation. Proving the effects of iterated point replacements,
wedges, and the independent algebraic choices closed most of the gap.
The [ordered spokes](../../content/theorems/ordered-spokes-shift.md) did
invalidate an argument used in 7,168 cases. All of them have checked
witnesses using [the finite-support cube with a vertex](../../content/theorems/finite-support-vertex-fixed-point.md).
Of the 31,383 assignments missing from that partial formalisation, 6,967
used the faulty argument and 24,416 did not. All now have witnesses.

We compare assignments. The spaces used in the proofs can differ from the
original recipes. In particular the constructions give unconditional witnesses
for all 178 cases that previously used CH. No claim of impossibility or
independence is made for any of the remaining 30,577 assignments.

## Reproduce the comparison

Run these commands from the repository root. The first four need only
Python 3.10 or later. Keep assertions enabled.

~~~sh
python3 notes/dispersion-pilot/pilot.py --row 57151
python3 notes/dispersion-pilot/pilot.py --seed 1359
python3 notes/dispersion-pilot/pilot.py --check
python3 notes/dispersion-pilot/lean/checked_rows.py > /tmp/dispersion-verified.csv
uv run python notes/dispersion-pilot/verify.py --catalogue
~~~

Use `--row` or `--seed` for both the original suggestion and the checked
alternative. The `--check` totals describe the original experiment.
The CSV contains every checked row with its Lean theorem and recipe.

The sampler draws uniformly from the 65,536 assignments of the
[sixteen properties](lean/properties.json), in the order fixed at
[PR #1359](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255).
Use the first property as the least significant bit.
The original theory admitted a completion of every assignment. Even
allowing conditional witnesses, the 50% goal would take 32,768 distinct
assignments on that denominator. The two proposed families alone would
give 34,112. No assumption of independence is needed for a conditional
example to count, and a witness under CH does not establish that CH is
necessary.

[The earlier inputs](prior.json) retain the partial profiles used in
the residual cases at that snapshot. For each space or existence theorem,
the two strings list known true and known false properties respectively.
Missing coordinates are unknown. The earlier search used the catalogue,
implications and operator rules, requiring connected ends with closed
points for the [interval joins](lean/bridges.md). Of the 364 residual
assignments, 186 have an unconditional recipe and 178 use CH.

[The comparison](verify.py) reads the recipes back using the informal
rules, checks their combinatorics and compares them with the
[checked index](lean/checked_rows.py). With the catalogue option it also
queries all nine profile families on all 65,536 assignments. The informal
scripts and the earlier inputs play no part in the Lean proof.

This exploratory note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
