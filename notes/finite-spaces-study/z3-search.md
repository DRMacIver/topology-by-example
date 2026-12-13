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

## Timing and solver strategy

The worker now counts encoding against the per-size budget and records
time spent building constraints, checking satisfiability, and checking
and refining models. The batch still enforces the outer hard deadline.
In a replay of 19 selected timeouts with Z3 4.16.0, 10 of the original
SMT runs spent most of their budget on the first solver check and returned
no model. Two runs with a positive fixed-point requirement instead spent
most of their time checking and excluding models. Profiling found repeated
searches for a fixed-point-free monotone map among those checks.

The two bit-vector backends encode point images and beat-point deletion
ranks with bounded indices. They evaluate the Euler recurrence modulo
`2^n`, which suffices because the absolute value of the signed chain
count is smaller than `2^n`. The `bitvector` backend uses Z3's
`QF_BV` strategy. The `bitblast` backend expands distinctness, solves
equations, and bit-blasts into SAT. The default `smt` strategy is still
available for targets on which it finds a witness sooner.

| Encoding and strategy | Witnesses in the 19 trials | Sizes exhausted |
|---|---:|---:|
| Integer and function encoding, general SMT | 3 | 1 |
| Finite bit-vector encoding, general SMT | 6 | 0 |
| Finite bit-vector encoding, Z3's QF_BV strategy | 6 | 0 |
| Finite bit-vector encoding, explicit SAT tactic | 10 | 1 |

The four-second trials used the same point counts, targets, known
witnesses, and cap of 150 models. The solver strategies also changed
which models reached the evaluator. Only the original general SMT run
reached a 12-point witness for an H-space of Euler characteristic zero
with an abelian homeomorphism group and a fixed-point-free homeomorphism.

The batch runner accepts the same `--solver bitvector` and
`--solver bitblast` options as the individual worker. In a separate
sweep of the 20 gaps left after the initial run, `bitvector` at 10, 12,
and 14 points with four seconds per attempt found five more witnesses in
50 trials. These covered five gaps and realized four new complete
projections. All workers returned a diagnostic report, including for
attempts that ran out of solver or model-checking time.

The `bitblast` sweep on the remaining 15 gaps used the same sizes and
budgets and found two more witnesses in 42 trials. Across both sweeps
and the diagnostic runs, the new witnesses cover seven of the 20 gaps
left by the initial batch and add seven complete projections. The
updated 23-property frontier has 184 witnessed projections out of 231
allowed by the current theory, with 30 minimal unresolved assignments.
The consolidated report is
`work/finite-poset-study/projected-z3-coverage-after-tactics.json`.

## Fixed-point checks

If a point is comparable with its image under a monotone self-map,
iterating the map from that point gives a monotone sequence. Finiteness
forces the sequence to stabilize at a fixed point. The evaluator uses
this to restrict each image to incomparable points when searching for
a fixed-point-free map. It also propagates forced images before branching.

The median CPU time over three passes through the same 265 posets fell
from 5.660 seconds to 0.023 seconds. Those posets came from six positive
fixed-point targets at 12 and 14 points. The original checker had found
a fixed-point-free map on each, and the optimized checker returned a
valid map in every case. A separate regression test compares the
existence of such maps with exhaustive enumeration on all posets
through five points.

In a profiled SMT run for the 14-point fixed-point and zero Euler
characteristic target, the first 15 map searches took 0.003 seconds
in total. Creating learned exclusions and exact-model blocks took
0.70 seconds, and checking satisfiability took 0.77 seconds.

The optimized checker was used in two sweeps over the 30 previous
minimal gaps. Each strategy tried 10, 12, 14, and 16 points, stopping
on a witness for the individual assignment. The budget was 12 seconds
and 1,000 models per attempt.

| Strategy | Trials | Targets witnessed directly | New complete projections |
|---|---:|---:|---:|
| General SMT | 104 | 11 | 9 |
| Explicit bit-blasting | 105 | 11 | 11 |

Each strategy found four direct targets unique to its sweep. The
collected witnesses cover 16 of the 30 input gaps and add 13 complete
projections. Recomputing minimality leaves 22 gaps and 34 unwitnessed
complete projections out of 231 allowed by the current theory. All
six positive fixed-point targets remain unresolved in these runs.
There were no hard process timeouts or worker errors. The new witnesses
were re-evaluated from their cover relations. (All rows were later certified in Lean; see the
last section.)
The consolidated report is
`work/finite-poset-study/projected-z3-coverage-after-fixed-point.json`.

## Symmetry in the point labels

The Z3 encoding already labels the points in a linear extension.
It allocates a strict-order variable for each pair `i < j` and allows
comparability only from the earlier label to the later label. A poset can
still occur under several labelings that order its incomparable points
differently.

One stronger ordering sorts by the number of strict predecessors. This
preserves a linear extension because if `x < y` in the poset, every
strict predecessor of `x` and `x` itself are strict predecessors of
`y`. Ties can be sorted by decreasing number of strict successors.
For one of the 14-point witnesses, these constraints reduced the number
of linear extensions from 59,819,760 to 28,800, and the second sorting
key reduced it to 576.

The number of extensions does not predict time to the first witness.
The table records witnesses in 16 matched assignment-size trials per
strategy and ordering, with five seconds and 350 models per trial.
These were unseeded trials. A fixed seed placement can constrain which
linear extensions are available.

| Label ordering | General SMT | Explicit bit-blasting |
|---|---:|---:|
| Linear extension | 6 | 2 |
| Predecessor count | 2 | 3 |
| Predecessor count with successor tie-break | 1 | 2 |
| Minimal points first, nonminimal maximal points last | 4 | 1 |

The linear-extension runs found seven distinct targets across the two
strategies. Every witness from a stronger ordering hit one of those
same targets. Packing the minimal and maximal points at the ends
contributed two complete projections beyond the longer fixed-point
sweeps, including the projections found by the count-based orderings.
The updated frontier has 199 witnessed
projections out of 231 and 20 minimal gaps. The production search
retains the linear-extension constraints. The new frontier is in
`work/finite-poset-study/projected-z3-coverage-after-symmetry.json`.

## Explicit constructions

`tools/finite_poset_constructions.py` builds eight finite spaces by hand
and evaluates them. They witness 17 of the 20 minimal gaps above. Gaps are
numbered in the order of `GAPS` in the tool, which is the order of
`minimal_unwitnessed_assignments` in the symmetry report.

```sh
uv run tools/finite_poset_constructions.py -o work/finite-poset-study/constructions.json
W=work/finite-poset-study
uv run tools/finite_poset_constructions.py --frontier $W/frontier-after-z3-expanded.json \
  --known $W/search-before-fixed-point-sweep.json $W/projected-z3-coverage-after-fixed-point.json \
  $W/projected-z3-coverage-after-symmetry.json -o $W/constructions-coverage.json
```

The building blocks are posets of sets ordered by reverse inclusion, so
the facets of a complex are its closed points.

* **Circle model.** Take an eight-point model of the circle and two
  four-point models. Glue the non-Hausdorff mapping cylinders of a degree-one
  map to the first and a degree-two map to the second along their common
  source. Removing beat points leaves 14 points. Barmak's Lemma 10 gives a
  14-point finite model of the circle with the fixed-point property, drawn in
  his Figure 2. He obtains it, following G. Kun, as a core of a space glued
  from mapping cylinders of degree-one and degree-two maps from an eight-point
  model to a four-point model. Whether our space is isomorphic to the one in
  the figure has not been checked.
  [Barmak](https://arxiv.org/abs/1307.1722)
* **Decorated suspension.** Three stellar subdivisions of facets of the
  six-vertex projective plane give a triangulation with 9 vertices and 16
  facets and a rigid face poset. One more subdivision gives a second rigid
  triangulation with 18 facets. Add two points below every face, each with
  one beat point above it, and one further beat point that tells the two
  apart. The result has 54 points. Up to beat points it is the non-Hausdorff
  suspension, which is rationally acyclic with Euler characteristic one.
  Without the distinguishing point (53 points) the two suspension points can
  be exchanged.
* **Rooted tree.** A tree with arms of lengths 1, 2 and 3 from one vertex,
  plus one point below all of its faces. It has 14 points and a least point,
  so it is contractible.
* **Bicycle.** A triangle and a square sharing a vertex, with two pendant
  edges. It has 17 points and Euler characteristic −1.

| Construction | Points | Gaps witnessed |
|---|---:|---|
| Circle model | 14 | 1 |
| Decorated suspension | 54 | 2–6 |
| Two rooted trees | 28 | 8, 9, 15, 17 |
| Two decorated suspensions | 108 | 10 |
| Decorated suspensions of the two triangulations | 114 | 11–13 |
| Two rooted trees and two bicycles | 62 | 18 |
| Three decorated suspensions and three bicycles | 213 | 19 |
| Suspension without the distinguishing point, and a bicycle | 70 | 20 |

The last three combine pieces of Euler characteristic 2, 1 and −1 so that
the total is zero. In the doubled and tripled constructions, permuting the
copies cyclically gives a homeomorphism without fixed points.

A second checker, written separately from the evaluator, recomputed all 23
projected coordinates for each construction. It works from the cover
relations and the definitions in the Lean profile. It agreed with the
evaluator on every coordinate and on the gaps each construction witnesses.
The checker enumerates automorphisms by its own backtracking and computes
the Euler characteristic by alternating chain counts. It finds beat-point
cores by its own deletion. A SAT solver decides whether a fixed-point-free
order-preserving map exists and returns one when it does. For the two
positive fixed-point claims there are further checks.

* For the circle model, a plain backtracking search over all
  order-preserving self-maps without a fixed point finds none. Its order
  complex has Betti numbers 1, 1, 0 modulo a large prime.
* For the 54-point decorated suspension, the SAT search finds no
  fixed-point-free map. The reduced Betti numbers of its order complex
  vanish modulo a large prime, hence also rationally. Finite-poset Lefschetz
  then gives the fixed-point property. That theorem was used as cited and
  not re-proved.

Adding the eight constructions gives 207 witnessed complete projections.
They cover 17 previously listed minimal gaps and add eight complete
projections. Gaps 7, 14 and 16 are not witnessed; they are excluded by the
symmetry rule below.

| Gap | Assignment |
|---:|---|
| 7 | abelian homeomorphism group, completely normal, semiregular, not extremally disconnected, fails the homeomorphism fixed-point property |
| 14 | not discrete, abelian homeomorphism group, completely normal, semiregular, fails the homeomorphism fixed-point property |
| 16 | not uniquely homogeneous, abelian homeomorphism group, completely normal, semiregular, fails the homeomorphism fixed-point property |

All three have one unwitnessed complete projection in common, and it is
excluded by a finite-space rule: a completely normal, semiregular finite T₀
space with an abelian homeomorphism group and a fixed-point-free
homeomorphism is discrete. The rule is proved in Lean as
`TopologyByExample.FinitePoset.discreteTopology_of_not_homeomorphismFixedPointProperty`
in `TopologyByExample.Slices.FiniteT0.Symmetry`, and is the sixteenth
unconditional rule of the exclusion audit (`exclusion-audit.md`). Gaps 7,
14 and 16 are therefore excluded rather than open.

The minimal gaps are recomputed from the unwitnessed complete projections
that remain. With the rule, the figures at that stage were 207 witnessed
projections out of 230 allowed and 17 minimal gaps. Before the rule was
added the theory allowed 231 projections, and there were 20 minimal gaps:
gaps 7, 14 and 16, and 17 longer assignments replacing the gaps that the
constructions settled. With the rule, those 17 longer assignments are the
only minimal gaps.

The two counts of 17 are a coincidence. Settling a gap means that some
witness satisfies its assignment. Other complete projections extending the
assignment can still lack a witness. For example, the circle model has the
fixed-point property and Euler characteristic zero, but it is not rigid.
"Rigid, fixed-point property, Euler characteristic zero" is now a minimal gap.
Twelve of the 17 new gaps extend the six fixed-point targets. The other
five extend the disconnected targets 10–13.

| Minimal gaps at that stage |
|---|
| covering dimension at most one, fixed-point property, Euler characteristic zero |
| rigid, fixed-point property, Euler characteristic zero |
| semiregular, fixed-point property, Euler characteristic zero |
| nonabelian homeomorphism group, fixed-point property, Euler characteristic zero |
| abelian homeomorphism group, semiregular, covering dimension above one, fixed-point property, not an H-space |
| abelian homeomorphism group, not semiregular, covering dimension at most one, fixed-point property, not an H-space |
| rigid, semiregular, covering dimension above one, fixed-point property, not an H-space |
| rigid, not semiregular, covering dimension at most one, fixed-point property, not an H-space |
| nonabelian homeomorphism group, semiregular, covering dimension at most one, fixed-point property, not an H-space |
| not rigid, abelian homeomorphism group, covering dimension at most one, fixed-point property, not an H-space |
| not rigid, abelian homeomorphism group, semiregular, fixed-point property, not an H-space |
| not rigid, semiregular, covering dimension at most one, fixed-point property, not an H-space |
| abelian homeomorphism group, covering dimension above one, disconnected, fails the homeomorphism fixed-point property, not an H-space, nonzero Euler characteristic |
| abelian homeomorphism group, not semiregular, disconnected, fails the homeomorphism fixed-point property, not an H-space, nonzero Euler characteristic |
| rigid, semiregular, covering dimension at most one, disconnected, not an H-space, Euler characteristic zero |
| rigid, semiregular, covering dimension above one, disconnected, not an H-space, nonzero Euler characteristic |
| rigid, not semiregular, covering dimension at most one, disconnected, not an H-space, nonzero Euler characteristic |

The constructions were computed witnesses, checked twice in Python.

## Current state

The [gap diagnosis](gap-diagnosis.md) closed all 17 gaps above with
decorations of existing witnesses. All 230 allowed projections are now
witnessed, and every witness has a Lean certificate. The generator
`tools/gen_finite_t0_witnesses.py` writes
`lean/TopologyByExample/Slices/FiniteT0/Witnesses/`, which proves all 23
values of each witness by kernel computation. The fixed-point and
automorphism coordinates use search-tree certificates from
`tools/finite_t0_certificates.py`.

Fifty-two clauses are proved valid for all finite T₀ spaces in
`Slices/FiniteT0/UpperBound*.lean`. A decision-tree certificate checks
that only the 230 witnessed rows satisfy them. So exactly 230 projections
are realised (`TopologyByExample.FinitePoset.UpperBound.ncard_realisedProjections`).

The Lefschetz fixed-point theorem for finite posets, used as cited for the
54-point decorated suspension above, is now proved in Lean
(`TopologyByExample.FiniteT0.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`).

---

This note was written by Codex (OpenAI's AI model), with the section on explicit constructions written by
Claude (Anthropic's AI model), working under the direction of David R. MacIver, who reviews it and is
responsible for it.
