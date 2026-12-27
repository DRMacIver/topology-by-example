# Counting profiles of inclusions

Here the object being counted is a *complete assignment* on the chosen coordinates,
up to equality of the assignment. Spaces with the same signs contribute only once.
On the default 553 coordinates the estimates are

| Method | Number of profiles | Base-two logarithm |
| --- | ---: | ---: |
| Explicit inclusions, greedily separated | 38,998 | 15.251 |
| Sums with marked components | 9,627,991,436,308,450,481 | 63.062 |
| Products of projected ordinary cells | 8,973,721,190,027,048,993,350,704,389,007,329,609 | 122.755 |
| Blocks of at most 160 coordinates | see `Block bound` in the output | 213.296 |

The first two numbers are lower bounds and the last two are upper bounds.
Use the larger lower and smaller upper. The [small classification](core.md)
is a separate calculation. The estimates depend on the library at this checkout,
the arguments here and in [examples](examples.md), and the external computations.
There is no claim that Lean certifies these numbers. In particular none is an
input to ordinary scoring.

## Distinguishing explicit examples

Each row has a set of known signed properties of one inclusion. Its unspecified
coordinates can have any actual values. For each sign, index the rows known to
have that sign. Take rows in decreasing order of number of known signs. After
taking one row, keep only rows that disagree with it on at least one counted
coordinate. Inductively the chosen rows are pairwise different under every
completion. This gives a lower bound even if many of the spaces are homeomorphic.
Reordering can change its size. Consistency of partial information is checked
separately and contributes no new examples.

## A family of proper embeddings

Start with the single-space [marked cube](../full-cubes/orbit-h34.json).
Of its 34 coordinates, 33 are counted by default. The omitted one is the
cardinality bound by $2^{\mathfrak c}$. Reserve the homeomorphism fixed
point property and vanishing Euler characteristic for the end. The other
31 coordinates each have a *neutral sign* such that a finite nonempty
disjoint sum has that sign exactly when every summand does. We call the
opposite sign a change. Thus the change set of a sum is a union. The two
homeomorphism group laws concerning orbits and the compact-open topology
are used only for spaces with finitely many clopen subsets.

The [replay](../../src/topology_by_example/subspaces/paired_sums.py) uses the
ordinary [cube checker](../../src/topology_by_example/cube_recipes.py).
It checks the original single changes, sum laws, Euler corrections, marker
and additional summands against the library. The [pair theorem](../../lean/TopologyByExample/Wip/Subspaces/MarkedSums.lean)
is `IndependentProjection.SumCoordinates.realise_pairs`. Its hypotheses are
abstract. Applying it to this matrix, matching the space names to the maps
and counting assignments are external steps.

### Changing the subspace alone

Let $S$ be the desired set of changes in $Y$ and $T$ the desired set in $X$.
If $S$ is contained in $T$, the shared changes can all come from identities
on summands. For each $i$ in $S$ but outside $T$ we need an embedding
$A_i$ into $B_i$ which changes $i$ on the source, keeps all other source
coordinates neutral, and has all target changes in $T$. Each summand must
be nonempty, have finite rational homology and finitely many clopens, and
avoid any clopen copy of the connected marker $M=\mathbb{CP}^2$.

An ordinary source changing one coordinate already differs from the marker.
A connected space differing on any homeomorphism invariant cannot contain
a clopen copy of $M$. A totally disconnected space cannot contain this
nontrivial connected space either. The other certificate used here is a
product with a connected factor admitting a fixed-point-free homeomorphism.
Every clopen subset is a union of whole fibres in that direction, so the
homeomorphism acts without a fixed point on each such subset. The marker
has the homeomorphism fixed point property.

The extra maps come from these constructions.

* Embed a space in its open extension, its closed extension, or as the closed
  base of its uniform cone. This works in either factor of a product, including
  nested products. The product with an identity retains open or closed range.
* In the product of the open extension with the pointed sign triples, use a
  closed point in the latter space. A closed subset of an open subspace is
  locally closed.
* The vertical interval in the sphere cylinder is closed. The closed infinite
  broom embeds in the unit square by its defining coordinates, and taking a
  product with the sphere gives the second special closed inclusion. Finally,
  the added point and an old closed point of the open extension of the nonzero
  sign triples form a closed Sierpiński space. Take the product with the sphere.

See the [map proofs](../../lean/TopologyByExample/Wip/Subspaces/PairSeeds.lean).
For every candidate, require a target change on *every* axis for which a neutral
target sign cannot be confirmed. This includes unknown signs. Discard candidates
requiring $i$ itself, and for each $i$ discard alternatives dominated by another
map with at least the same image guarantees and fewer or equal prerequisites.
The command `--sums-only --sums work/moves.tsv` writes the 52 retained maps.

### Fixing the image signs

There are five possibilities for openness, closedness and local closedness.
Start with a neutral inclusion of the chosen type. Use the identity of the
sphere, the slice over an old isolated point of the nonzero sign triples in
their open extension, the slice over a nonisolated point of the interval,
the sum of these last two slices, or the slice over one point of the
indiscrete pair. The first factor of each slice is the sphere. In the second
case the slice is open and its closure meets the fibre over the added point.
In the third case it is closed and fails openness. The sum is locally closed
and neither open nor closed. In the last case the slice is dense and nonopen,
so it fails local closedness.

By the [sum formulas](../../lean/TopologyByExample/Theorems/Subspaces/Sums.lean)
each new summand need only have the chosen *positive* signs. The seed preserves
the failures. Sum the seed with the maps for $S$ outside $T$ to obtain an
embedding of $A$ in $B$. The source changes all the required unshared
coordinates and no forbidden ones. The target changes only coordinates in $T$.
Adding matching clopen summands, duplicating the pair or placing the target
as a clopen summand preserves the three signs, as proved in
[Placement](../../lean/TopologyByExample/Wip/Subspaces/Placement.lean).

### Independent fixed point and Euler signs

For any change set $U$ and integer $z$ there is a nonempty sum $D(U,z)$
avoiding the marker with precisely these changes and Euler characteristic
$z$. Take ordinary single-change suppliers along with a neutral Euler
correction, then two more neutral corrections. One sufficiently large
positive and one sufficiently large negative characteristic make the total
exactly $z$, while avoiding 0, 1 and the characteristic of the marker.
This uses [MarkedEuler](../../lean/TopologyByExample/Theorems/MarkedEuler.lean)
and finite rational homology throughout.

Add $D(S\cap T,z)$ on both sides by the identity, obtaining $C$ inside $J$.
For the positive fixed point sign take $Y=M+ C$, and for the negative take
$Y=C+C$, where $+$ denotes disjoint sum. The marker is invariant under
homeomorphisms in the first case and exchanging copies has no fixed point
in the second. Choose $z$ so the characteristic of $M+C$ or of $C$,
respectively, is 0 or 1 as desired. Doubling preserves exactly the
vanishing test.

In the first case put $Y$ in $M+J+D(T,w)$, in the second put it in
$M+J+J+D(T,w)$. The ambient space has the desired changes and a unique
marker. The last block makes the image proper and allows an independent
choice of Euler characteristic 0 or 1. Double the entire ambient space
if its fixed point sign is to be negative, keeping the image in the first
copy. This explains the factor $2^4$ for the four independent signs.

### Counting without overlap

For a fixed image pattern let $P$ be the union of prerequisites of all usable
maps. Enumerate the possible intersections of $T$ with $P$. This decides,
for each coordinate, whether a map permits a change only in $Y$. For a
coordinate in $P$ the ambient choice is fixed. There are two subspace
choices if the ambient is changed or a map is available, one otherwise.
For a coordinate outside $P$ there are four choices of the two signs if a
map is available, three otherwise. Multiply these factors, then sum over
the intersections. Thus several usable maps for one coordinate are counted
only once. Up to 15 prerequisite coordinates suffice here. An
[exhaustive small test](../../tests/test_subspaces.py) compares this count
with direct enumeration of the two change sets.

| Image of a nonempty proper embedding | Coordinates with extra maps | Assignments including the four signs |
| --- | ---: | ---: |
| Clopen | 0 | 9,882,774,340,543,152 |
| Open, nonclosed | 16 | 704,591,633,699,831,808 |
| Closed, nonopen | 17 | 152,215,526,080,276,992 |
| Locally closed, neither open nor closed | 23 | 4,380,650,742,503,964,672 |
| Fails local closedness | 23 | 4,380,650,742,503,964,672 |

The first row alone is $16\cdot 3^{31}$. Add the $2^{33}$ identities on
nonempty ordinary examples, the same number of empty images in those
examples, and the empty identity. Properness and emptiness separate these
three families and the preceding table. Other signs can be left unspecified.

As a check on the arithmetic, one can count models directly from the exported
maps. Write $x_i$ and $y_i$ for changes on the two sides. Give each usable
map $m$ a variable $u_m$ equivalent to the conjunction of its ambient
prerequisites. For each coordinate $i$ impose

$$
y_i \Longrightarrow x_i \lor \bigvee_{m\text{ supplying }i} u_m .
$$

Every assignment of the $x_i$ fixes all the $u_m$, so ordinary model counting
counts each admissible pair once. Counting these formulas with `pyganak`
and multiplying by 16 reproduced each row of the table.

## Two upper bounds

Both calculations in [bounds.py](../../src/topology_by_example/subspaces/bounds.py)
use necessary clauses only. Each complete profile satisfies them. A Boolean model
can still describe a nonexistent inclusion. Counted coordinates have both copies
even for hereditary properties. The two sets of private variables for the ordinary
theory are separate.

### Binary exclusions in blocks

Test single literals and pairs against the entire theory, including pairs on the
same side. A supporting example already establishes compatibility. Keep a unary
or binary clause for each impossible assignment. Partition the variables greedily,
preferring neighbours of those already in the current block, and forget all clauses
between blocks. The product of block counts bounds the joint count.

Inside a block, an incompatible pair $a,b$ gives both implications $a\to\neg b$
and $b\to\neg a$. Compute transitive closure, including each literal itself.
If a literal forces both signs of some variable, force its opposite and all
consequences of that opposite. If both alternatives fail, the count is zero.
This also takes care of unary clauses, represented by incompatible self-pairs.

For a chosen pivot, branch on its sign and remove every variable forced by
that sign. A constraint between a removed and a remaining variable either is
already satisfied or would have forced the remaining variable. No such forcing
is left after closure. The induced graph on the remaining variables therefore
suffices as a memoization key. Multiplication over disconnected components is
exact for this graph. The [random small tests](../../tests/test_subspaces.py)
compare with all assignments, including self-pairs, redundant clauses, missing
reverse edges and contradictory blocks.

### Product of two projected counts

Run with `--projected-upper` or `--cells work/cells.tsv`. This uses the
[ordinary projected counter](../../src/topology_by_example/profile_dag.py) with
`pyganak`. Split the ordinary counted coordinates by successive binary choices
until unit propagation leaves at most 132 free counted variables. Each leaf
describes a cell, a conjunction of counted literals. For each cell $i$ count
the ordinary models $n_i$ projected onto the counted coordinates, existentially
hiding all other variables. Distinct leaves disagree on a counted sign and the
leaves exhaust the models. The default calculation gives 104 nonempty cells and
957,488,683,062,368,376 ordinary assignments.

Enumerate the proper image patterns by blocking projections onto the seven
image signs. For each ordered pair of cells $i,j$, let $r_{ij}$ be the number
of such patterns consistent with $X$ in cell $i$ and $Y$ in cell $j$ in the
**full** joint theory. Then an upper bound is

$$
\sum_i n_i + \sum_{i,j} r_{ij} n_i n_j .
$$

The first term counts identities, whose image signs are determined because
emptiness and compactness are counted. The second term may overestimate.
A pattern consistent with a single pair of models in a cell product is charged
to the entire product. No such product can contain more than $n_i n_j$
different assignments on the two sets of ordinary signs. Only the marginal
counts and compatibility tests need to be exact to justify the calculation.
The result is an upper bound on the Boolean projection and hence on the
number of realizable profiles, subject to soundness of the input clauses.

For a separate check, use MiniSat 2.2 on the exported clauses. Verify that
the cells are satisfiable and pairwise disjoint, and that forbidding them all
leaves no ordinary models. Testing all 128 image patterns gives 24 feasible
ones, 21 of them proper. Summing compatible cell products separately for
each of those 21 patterns and adding the identity term reproduced the upper
estimate above. This check uses the same exported marginal sizes $n_i$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
