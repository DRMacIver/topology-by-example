# How much of the dispersion experiment is proved?

[The Lean constructions](lean/README.md) realise 3,093 assignments without
extra set-theoretic assumptions. [The lower bound](../../content/theorems/dispersion-profile-bound.md)
and the three profile families use only these proofs.
The proposed recipes for 34,476 assignments in the original experiment
give a research target. Their full mathematical verification remains open.

| Family in the original search | Proposed | With a checked witness | Still to verify |
|---|---:|---:|---:|
| [Without a countable dispersion set](lean/prism.md) | 30,720 | 1,941 | 28,779 |
| [With a countable dispersion set](lean/dispersion.md) | 3,392 | 1,152 | 2,240 |
| Earlier examples outside both families | 364 | 0 | 364 |
| **Total** | **34,476** | **3,093** | **31,383** |

This compares assignments. The proved space can differ from the proposed
one. The most important gap is proving that several modifications of one
prism work simultaneously, with the required fixed points, homology and
fundamental groups. The count of unverified assignments says nothing about
which of them might be impossible.

The [ordered spokes](../../content/theorems/ordered-spokes-shift.md) invalidated
the original fixed-point argument in 7,168 cases. The revised informal recipes
use [the finite-support cube with a vertex](../../content/theorems/finite-support-vertex-fixed-point.md).
There are checked witnesses for 201 of those assignments, leaving 6,967 to
verify. The other 24,416 unverified assignments never relied on that argument.

## Reproduce the comparison

Run these commands from the repository root. The first three need only
Python 3.10 or later. Keep assertions enabled.

~~~sh
python3 notes/dispersion-pilot/pilot.py --row 57151
python3 notes/dispersion-pilot/pilot.py --seed 1359
python3 notes/dispersion-pilot/pilot.py --check
uv run python notes/dispersion-pilot/verify.py --catalogue
~~~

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
queries all three profile families on all 65,536 assignments. The informal
scripts and the earlier inputs play no part in the Lean proof.

This exploratory note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
