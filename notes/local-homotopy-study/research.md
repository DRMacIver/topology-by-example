# Local homotopy and small neighbourhoods

## Starting point

Use the theory at `bc1c08a36`, with no separation or nonemptiness
assumptions. The [bounds survey](../bounds-grand-plans/README.md)
identified the eight local homotopy properties as a group with few
recorded restrictions. The distinction between contracting inside a
larger neighbourhood and contracting inside the set itself is already
visible in the [descending circles](../../content/spaces/descending-circles/index.md).
This example has no simply connected neighbourhood at one point.
The next test is to keep a basis of simply connected open sets and
ask whether a single contractible neighbourhood has to exist.

## First pass

Project the clauses, collect all named and previously selected examples,
then look for examples by applying operators. Work with the maximal
allowed sets of positive properties for each fixed negative property.
If disjoint sum takes conjunction in each coordinate, examples at those
maxima suffice. For each missing coordinate of a requested profile choose
a maximal extension keeping it negative. A finite sum of these extensions
has exactly the requested profile. The all-positive profile needs its own
witness.

## Projection and first checks

The property order is

```
locally-contractible lc locally-simply-connected lc-one
weakly-locally-contractible weakly-locally-simply-connected
semilocally-contractible semilocally-simply-connected
locally-connected locally-path-connected locally-injectively-path-connected open-path-components
compact locally-compact first-countable t0 separable paracompact sigma-compact sequential
```

At the starting revision, pass these ids to
`topology_by_example.rows.open_engine().project`. Its 6,384 candidates
include 395 unconditional profiles from the named and selected witness
pool, eight more with only conditional witnesses and 5,981 with neither.
Thus 5,989 need unconditional witnesses. This is a count of complete
profiles on these coordinates. Separately, the bounds calculation
`SnapshotMeasurement._measure_bounds(properties, main=True)` gives
a lower bound of 223 from named spaces, including distinctions between
partial profiles. A time-limited discovery pass over the initial
unconditional gaps found a further 772 recipes. This last figure is a
search result and depends on the time available.

For each coordinate, form the list of candidates with that coordinate
false and keep only its inclusion-maximal members. The union has 22
members. Thirteen have witnesses at the start. Open extensions of
countable powers of the circle and of the two-sphere give two more.

The [sum rules](parcels/sums.md) and [product rules](parcels/products.md)
give three more by taking cylinders. Using just these 18 generators
and the one-point space, the first breadth-first search through finite
sums gives 22 local patterns times 114 patterns on the last eight
properties. All 2,508 constructions passed `recipe_pattern` on their
twenty signs. The rules passed the catalogue checks and an independent
review.

The [descending two-spheres](parcels/spheres.md) have simply connected
basic neighbourhoods and admit no contractible neighbourhood at the
limit point. Their product with the right order interval and its open
extension bring the local count to 32. All 3,648 combinations passed
the same replay. The 21 catalogue claims for these two spaces and the
three general lemmas passed against the compiled library. An independent
pass checked the proofs and statements, including the choice of one
height valid on a whole retract of an arbitrary neighbourhood.

The [descending circles parcel](parcels/circles.md) supplies the last
two maximal profiles. The four-point retract lifts at a single height
in the same way. The ten original claims passed against the compiled
module, and a separate review checked the five pages and the study.

## Result

The [study](../../content/slices/local-homotopy.md) has 6,384
unconditional examples. Run
`uv run python -m topology_by_example.study_replay local-homotopy` to
project from the catalogue and check each construction. This gave
6,384 candidates, 6,384 unconditional, zero conditional only and zero
without a recipe. The other 1,042,192 assignments are excluded.

The implications split into two independent parts. The first twelve
properties give 56 choices. On the last eight there are 19 choices for
compactness, local compactness, separability, paracompactness and
σ-compactness, three for first countability and sequentiality, and
two for T₀. Each maximal example for one part has every property in
the other part. This explains why all 56 × 114 pairs occur.

For each part, start with all properties true. At each step take the
intersection of every newly found set of positive properties with
each maximal example's set, retaining only first appearances.
Combining the two searches gives the following lengths. They are
minimal within this collection of summands, counting the one-point
space once for the all-positive case. An independent check recovered
both the 22 maxima and these distances.

| Summands | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| Profiles | 23 | 178 | 697 | 1,496 | 1,867 | 1,383 | 594 | 134 | 12 |

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
