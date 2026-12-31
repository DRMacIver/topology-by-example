# A second tour of the frontier

These are 100 questions left open by the theory at the end of the
[first tour](../frontier-tour/README.md). Each specifies three or four
properties of a space. A tilde means that a property fails.

**50 combinations are impossible. 49 have unconditional examples.
[Question 200](69-bounding-scale.md) has an exact set-theoretic answer.**
An uncountable K-analytic space with only countable compact subsets
exists if and only if $\mathfrak b=\aleph_1$. The two cases count once.
The 50 constructions use distinct spaces. Of these, 27 are added here
and 23 already had entries.

## A route through the examples

Start with [the compactified sequential fan](58-fan-composition.md).
Inversion is continuous on its homeomorphism group, but composition
fails. What breaks if the isolated points can no longer be swapped?
[Replacing them by distinct stars](64-distinct-stars.md) keeps the
inseparable limits and restores continuity of composition.

Another pair of constructions asks how large a first countable
semi-Hausdorff space can be. [Private columns](48-private-columns.md)
give one of size above the continuum with the countable chain
condition. [Tails of graphs](49-graph-tails.md) give another with
a dense set of size continuum.

| Questions | Theme | Chapters |
| --- | --- | --- |
| 101–108 | Symmetry and fixed points | [Moving points](01-moving-points.md) · [Displaced sets](02-displaced-sets.md) · [Rank two](03-rank-two.md) · [Branch histories](04-branch-histories.md) |
| 109–114 | Homotopy and category | [Pole loops](05-pole-loops.md) · [Large fibres](06-large-fibres.md) · [Sphere maps](07-finite-images.md) · [Wide levels](08-wide-levels.md) |
| 115–119 | Games and fixed points | [Selecting covers](09-cover-strategies.md) · [Bernstein stacks](10-split-covers.md) · [Image rays](11-fan-fixed-point.md) |
| 120–129 | Paths and continua | [Path images](12-injective-paths.md) · [Cantor sets](13-cantor-diagonal.md) · [Coarser arcs](14-coarsened-arcs.md) · [Cut points](15-cut-points.md) · [Charts](16-connected-charts.md) · [Split orders](17-split-continuum.md) |
| 130–139 | Order, games and category | [Local compactness](18-ordered-subspaces.md) · [Open orbits](19-open-orbits.md) · [One exception](20-one-exception.md) · [Point games](21-point-strategies.md) · [Dense traces](22-volterra-traces.md) · [Cocountable tree](23-cocountable-tree.md) |
| 140–147 | Multiplications and characters | [Contractions](24-radial-expansion.md) · [Homology](25-characters.md) · [Fibre loops](26-fibre-loops.md) · [Groups](27-group-refinements.md) · [Vector spaces](28-real-vector-topologies.md) · [Ultrafilters](29-shared-open-point.md) |
| 148–158 | Dimension and compact tests | [Clopens](30-clopen-constraints.md) · [Sorgenfrey fibre](31-sorgenfrey-fibre.md) · [CW complexes](32-cell-sequences.md) · [Spheres](33-sphere-necklace.md) · [Top cells](34-top-cells.md) · [Real images](35-analytic-real-images.md) · [Charts](36-compact-charts.md) |
| 159–169 | Separation and compactness | [Meagre pairs](37-meagre-pairs.md) · [Regular opens](38-regular-neighbourhoods.md) · [Double corner](39-double-corner.md) · [Fortissimo](40-doubled-fortissimo.md) · [Wedges](41-wedge-retractions.md) · [Dense colours](42-dense-colours.md) · [Spread](43-right-separated.md) · [Intersections](44-compact-intersections.md) · [Images](45-compact-image-sequences.md) |
| 170–179 | Size and separation | [Counting maps](46-countability-tests.md) · [Stars](47-strong-stars.md) · [Private columns](48-private-columns.md) · [Graph tails](49-graph-tails.md) · [Ordinal plank](50-ordinal-thresholds.md) · [Cozero sets](51-cozero-fringe.md) · [Long ray](52-open-tip.md) |
| 180–188 | Homeomorphism groups | [Pairs](53-invariant-pairs.md) · [Reflections](54-doubled-reflections.md) · [Orbits](55-ordered-orbits.md) · [Chart motions](56-chart-motions.md) · [Local countability](57-small-metric-orbits.md) · [Fan](58-fan-composition.md) · [Scattered spaces](59-scattered-tests.md) |
| 189–195 | Constructions and local structure | [Descending arms](60-descending-arms.md) · [Nodec boundaries](61-nodec-neighbourhoods.md) · [Rational bridges](62-rational-bridges.md) · [Irrational slopes](63-irrational-spikes.md) · [Distinct stars](64-distinct-stars.md) |
| 196–200 | Images, compact sets and scales | [Diagonal](65-diagonal-targets.md) · [Corkscrew](66-corkscrew-line.md) · [Jones graphs](67-jones-compacta.md) · [Connected compacta](68-nodec-compacta.md) · [Bounding number](69-bounding-scale.md) |

## Choosing the questions

What happens if we combine the distinguishing features of two nearly
identical spaces? The [contrast sampler](../../docs/frontier-tour.md#compare-two-near-misses)
pairs two spaces which each miss a different sign, with a proof of its
opposite. With the default settings they agree on at least a hundred properties and differ on just the two signs among properties known on
both sides. Wider comparisons allow more differences.

Four initial draws, each capped at 5,000 questions, gave 4,382
distinct combinations. Of the final 100 questions, 61 occur in this
pool. We also followed up on individual constructions and weakened
familiar theorems. Neither table size nor points enter the selection.

| Seed | Signs | Bias | Random proposals | Minimal gaps |
| ---: | ---: | --- | ---: | ---: |
| 23577 | 3 | proof | 30,000 | 1,446 |
| 102100 | 3 | example | 130,000 | 2,017 |
| 501337 | 4 | proof | 175,000 | 2,060 |
| 4522 | 2 | mixed | 100,000 | 131 |

We screened the whole list a second time with the additional content
on [main through `74cb5ac690`](https://github.com/DRMacIver/topology-by-example/commit/74cb5ac6900638f2768537546c6d4fc2ab7246ff).
A further mixed draw there gave 1,968 three-sign questions from
120,000 proposals and theorem weakenings, with seed 842019 and a
limit of 2,000.

## Checking the answers

The starting theory has 39,386 clauses. The search includes 9,195
spaces and existence results and replays 118,709 construction recipes.
Each assignment must be satisfiable, with no witness even after closing
the known facts under the theory. Deleting any one sign must give
a witnessed assignment. For each question the solver must still find
a model when every other selected assignment is forbidden.

In a checkout of the [starting commit](https://github.com/DRMacIver/topology-by-example/commit/21a1f7e79c711929f155edd83140f90a38400fb5),
save a [snapshot](../../docs/frontier-tour.md) to a path accessible from
both checkouts. Keep the same value of `snapshot` in the next step.

```sh
mkdir -p work/tour2
snapshot="$PWD/work/tour2/base.json"
uv run python -m topology_by_example.frontier_tour snapshot "$snapshot"
```

In the checkout containing the answers, run

```sh
uv run python notes/frontier-tour/audit.py --second --expect 100 "$snapshot"
```

The output contains 71 triples and 29 quadruples, with a named witness
for each of the 329 one-sign deletions. The audit compares each answer
with the recorded implication or space profile. For the paired answer
it checks the implication under one axiom literal and every sign of the
example under its negation. The Lean build and declaration checker
verify the underlying proofs separately.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
