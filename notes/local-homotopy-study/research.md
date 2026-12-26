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

The [descending circles parcel](parcels/circles.md) addresses the last
two maximal profiles.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
