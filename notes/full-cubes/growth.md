# Bottom-up growth of full cubes

The [H-space construction](orbit-h34.json) gives a full **34-cube**.
There are [twenty choices of coordinates](#the-h-space-extension-to-34)
at this dimension, the maximum for the indexed constructions.
The global interval over the 312 properties is **34 through 42**.
The [marked sums on 102 properties](#counting-separately-by-the-h-space-property)
give at least **268,678,153,720** distinct profiles on a fixed projection.
Allowing the projection to vary gives at least **372,665,012,104**.

The [long ray with two wings](ray31.json) gives an earlier full 31-cube.
The [window cone](window30.json), [two joined cones](twin30.json) and
[interval extensions](intervals30.json) give earlier full 30-cubes.

Earlier 29-dimensional examples
are [Euler](euler29.json), [Euler with the forest](euler-forest29.json)
and [Euler with the cylinder](euler-grown29.json). A
[fourth cube](extent29.json) keeps countable extent true.
A [fifth cube](star29.json) varies countable extent. All five have the
homeomorphism fixed point and compact-open group coordinates.
The [forest
cube](forest28.json) has pseudoradiality, a copy of $\beta\mathbb N$,
countable dimension, coherence and the compact-open group property.
[Another 28-cube](grown28.json) has both weak infinite dimensionality and
torsion freeness of the fundamental group.
The [Euler construction](euler28.json) has vanishing Euler characteristic
and the fixed point property for homeomorphisms as independent coordinates.
The bound on the current stock of recipes below tells us when we need new
mathematics to make progress.

## Reproduction

From the repository root with an empty checkpoint path, run

```sh
mkdir -p work
uv run python tools/grow_cubes.py --state work/growth.json --steps 10000 --catalogue-bound
uv run python tools/grow_cubes.py --state work/growth.json --steps 1000
uv run python tools/grow_cubes.py --state work/triples.json --steps 10000 --triple-bound 250000
uv run python tools/grow_cubes.py --state work/rows.json --steps 10000 \
    --triple-bound 900000 --bound-rows 32 --defer notes/full-cubes/deferred/alpha.json
uv run python tools/grow_cubes.py --state work/rows.json --steps 10000 \
    --triple-bound 900000 --bound-rows 96 --defer notes/full-cubes/deferred/alpha.json
uv run python tools/grow_cubes.py --state work/alpha.json --steps 10000 --triple-bound 250000 \
    --defer notes/full-cubes/deferred/alpha.json
uv run python tools/grow_cubes.py --sum-bounds
for name in grown28 layers19 layers23 ordinal24 ordinal25 ordinal26 ordinal27 forest27 forest28 \
            euler28 euler-forest28 euler29 euler-forest29 euler-grown29 \
            graph-well-filtered9 graph-quasi-sober9 closed-ray25 interval-tip26 \
            prefix-graph10 presentation8 extent29 star29 window30 tight29 triple29 twin30 marked15 bing15 incidence9 \
            doubled30 ray31 wings32 orbit-euler23 orbit-euler26 orbit-generation23 \
            orbit-euler30 orbit-euler31 orbit-euler32 orbit-generation27 orbit-euler33 \
            orbit-h34 aspherical32 labelled27 labelled28 alternating28 zigzag31 stage29 stage30 \
            induced30 induced31 aspherical-h33 dyadic28 dyadic30; do
    uv run python tools/full_cubes.py --replay notes/full-cubes/$name.json
done
```

The second invocation takes **additional** steps. The checkpoint is a local
cache. A change of property order, input profiles, available constructions,
theory, deferrals or sampling budget causes a fresh search. Replay published
certificates from the original claims independently of this cache.

### Search invariant

1. Begin with the empty cube. Replay the existing certificates and use their
   projections on demand. Construct all singletons and pairs before branching.
   A property whose negative sign is ruled out in a certified consistency
   regime cannot even give a singleton full in ZFC.
2. For a validated set $C$, remove from $E(C)$ each property $p$ for which
   $C \cup \{p\}$ contains the support of a known forbidden row. Keep the
   entire signed row and the applicable assumptions for learned obstructions.
   The clause sets under different extra assumptions are tested separately.
3. Try one extension. A single sum certificate or a projection of a replayed
   cube proves every deletion by restriction. Otherwise demand every immediate
   deletion recursively before testing the new assignments. Suspend a branch
   at the first unresolved face. Store its dependency and keep its siblings.
4. Try direct examples and then sums separately for each assignment. One
   summand may supply several changes. Each unchanged coordinate must be
   neutral on every summand. A marked sum needs an admissible neutral marker
   and the changed signs distinguish its connected suppliers from the marker.
   Use the same restrictions on clopen subsets for the group coordinates
   as in the replay checker.
5. Try the constant patterns, one-bit changes, complements and a reproducible
   random sample. Enumerate the remaining patterns through `--limit` (default
   10). A successful sample in higher dimensions leaves a pending obligation.
   Missing constructions trigger a search for a smaller signed obstruction.
   If that fails, record the actual missing assignments.
6. The depth-first stack partitions extensions by the first selected property.
   At a prefix with $t$ remaining candidates, $|C|+t$ bounds the dimension.
   Partition candidates into classes of pairwise conflicts to count at most
   one addition per class. Discard a whole branch only when its bound cannot
   improve the incumbent or when a forbidden support is present.

The report includes untried and suspended branches in `rigorous_upper`.
A reviewed list of signed rows with a nonempty reason for each
(`--defer`, JSON objects with `row` and `reason`) can additionally remove
branches from `working_upper`. No deferrals are supplied by default.
An unanswered search query has no mathematical force. Rank the unresolved
faces by the number of live branches waiting on them. Prove obstructions as
soon as possible and feed them into the theory. For positive results first
check informally that the proposed examples cover a full face, then verify
the new inputs and replay. Use `--first` to explore another order without
restricting the universe. The `--within` option changes the universe itself.

## A global upper bound from witnessed pairs

With `--triple-bound`, propagate each of the four assignments to each
validated pair using the unconditional clauses. If setting $p$ and $q$
forces a sign of $r$, the opposite sign cannot occur on that row. Keep
the triple only if all three pairs already have witnesses. Group the
forbidden conclusions of each signed pair into two masks according to
their polarity. Index every such triple by all three of its pairs to
update the candidates of any extension immediately.

For the root bound use one Boolean variable per property. A forbidden
support rules out selecting all its properties. This holds also for a
support forbidden under a certified additional assumption, since a ZFC
construction would have to work under that assumption. The reduction
forgets the signs only after deriving each obstruction in its own regime.

Partition the properties into 81 classes of pairwise conflicts. An
indicator for a class implies that at least one property from the class
is selected. Any full cube of size $k$ gives a solution with $k$ indicators
true, since its coordinates belong to distinct classes. A negative
decision for a threshold therefore bounds every branch, including
suspended and unvisited ones. A positive or interrupted decision stops
the tightening. No solver model supplies a candidate cube. The argument
does not require exhausting the construction catalogue.

The pair pass gave 556,032 distinct forbidden triples
by propagation. Requiring at least 48 occupied classes was unsatisfiable.
The result was cross-checked with CaDiCaL on the original clause sets,
rechecking the learned signed rows and all propagated triples and then
the occupancy bound. This is a computational upper bound using the
checked theory. The solver budget can affect the last threshold ruled
out. This first bound gave 47.

### Testing necessary rows

The same selection must admit every assignment. Even two pairs of
coordinates with witnesses can force opposite signs of a property
outside the selection. We can test many such conflicts together.
Fix several assignments $r$ on the entire vocabulary before testing
the bound. For each $r$ take a fresh copy of the unconditional theory,
and for each property $p$ add

$$
  p\text{ selected} \ \Longrightarrow\ p\text{ has sign }r(p)
  \text{ in this copy}.
$$

Any full cube passes. For each $r$, take the profile of a witness
for the restriction of $r$ to the cube. A property outside the cube
may have a different sign in every copy. The random choices affect
the strength of this test alone. A satisfying decision supplies no
witness and never adds a cube to the search.

With the two constant patterns and 14 reproducible random ones,
45 occupied classes were impossible. Increasing to 32 patterns ruled
out 44. With 96 patterns we could rule out 43, giving the upper bound
**42**. The last two decisions used the theory at commit
`367fcbcf3`. The optional deferrals affect the order in which the
construction search encounters gaps. None enter the upper bound.

A separate check with CaDiCaL rechecked the learned rows and all
556,032 triples against the original clauses, verified the pair
conflicts in the partition and ruled out 44 with 32 patterns.
It also ruled out 43 with the 96 patterns.
The numerical bounds come from external solver decisions.

## What the finite bounds mean

For a fixed pool of summands, write the conjunction coordinates with true
neutral and the disjunction coordinates with false neutral. In a sum the
set of changes is the union of the changes in the summands. To realise a
singleton change one needs some summand that makes this change while
keeping all other selected coordinates neutral. A missing sign cannot
serve as evidence. Conversely a neutral base and a supplier for each
singleton suffice, subject to the marker and group conditions.

`Pool.grow` extends the current set by one coordinate at a time, retaining
all possible suppliers in bit sets. It starts with greedy walks and exchanges.
It checks pairs and only then triples whose pairs work. When a witness set
becomes empty, shrink the failed intersection to a smaller set of coordinates.
Use these conflicts in a SAT decision asking whether the remaining children
can still beat the incumbent. Only a negative answer prunes. Search never
uses a model to choose a large set of coordinates.

* `--sum-bounds` uses the expanded supplier list in `cube_recipes.suppliers`
  with full sign closure plus the repeatable product of the discrete naturals
  and the real line. Give a neutral base for free, ignore clopen restrictions
  and include the compact-open coordinate. The optimum of this relaxation is
  28 on 12,786 inputs. A homeomorphism fixed point marker adds at most one. For the separate
  group-marker method allow a free switch on each group property and require
  all selected positive group signs on each connected supplier. The relaxed
  optimum is 28 on 9,932 inputs.
* `--catalogue-bound` also considers the extra products, sums and nested
  extensions in `tools/grow_cubes.py`. It works with the actual indexed signs.
  A proof by projection has size bounded by the largest seed. For a cube
  outside the sum coordinates and the two switches, every assignment needs a direct
  recipe, so $2^k$ cannot exceed the number of direct inputs. Otherwise
  forget the marker, include the direct profiles as potential summands, and
  allow all the pools to mix freely. Even a different construction for each
  row must pass the singleton test in this larger pool. Without Euler, add
  at most one for the marker. With Euler, restrict to the Euler-zero face.
  Only direct rows with that sign and corrected sums can contribute on this
  face. Outside the sum laws and the marker the whole face must
  use direct rows. A law usable on just the changed side still requires
  direct rows on its neutral half. Count the direct inputs with both
  signs fixed and allow two extra dimensions in this case.
  Otherwise the singleton test on 8,232 signatures and 173
  columns gives 28, to which we add at most two for the switches.
  This argument applies even with unlimited enumeration.
  The maximum across these cases is 30. The window cone attains it
  together with the other summands in the certificate.

Both bounds are specific to their inputs and rules. Adding a theorem,
a supplier or a new way of combining spaces can change them.

## Checkpoints over 312 properties

Of 48,516 pairs, 39,865 have witnesses, 8,526 are excluded and 125
are unresolved after adding the product and sum rules below.
The coarse bound from the remaining branches is 81 with or without
deferrals. The mixed catalogue bound used 225 columns and 33,065 distinct
signatures before adding ordinal intervals, then 33,105 signatures with
the additional spaces, including the tagged chain, and nested extension,
and 33,117 with the two forest examples. The pseudocompact extension below
brings this to 33,133, and indexing the restricted sets of signs for
Euler corrections gives 41,121 signatures. Including the dyadic telescope
raises the total to 41,155. The graph and transfer rules below give
41,181 signatures on 228 columns. With the homology of the closed long ray
the total is 41,190. The product with the binary tree and the presentation
extension bring it to 41,212. The incidence star and its interval product
bring it to 41,291. With the window cone there are 41,337 and the two
D-space faces below bring the count to 41,338. The product rule for
$\aleph$-spaces and the scatteredness of the incidence chain give 41,339.
Adding the four group coordinates under the finite clopen hypothesis
brings the ordinary relaxation to 61,577 signatures on 232 columns.
The tagged subspace of the $\Sigma$-product gives 61,617 signatures.
The splitting compactum with negative tests and the three related spaces
bring this to 61,785. With the two joined cones there are 61,842.
The punctured product below brings the total to 61,880.
The maximum there is still 28 before adding the marker.
The direct-input count gives at most
15 dimensions outside the sum and marker coordinates.

The most frequent obstruction to progress at the first checkpoint was a missing
construction, with 308 branches waiting for a compactly generated space
that is simultaneously countable-dimensional, pseudoradial and contains
a copy of $\beta\mathbb N$. The next was a non-Lindelöf subparacompact
weakly locally compact space with finitely generated integral homology
(178 branches). These counts depend on the branch order and the stock
of constructions.

The [extension by ordinal intervals](../../content/spaces/ordinal-layers/index.md)
fills the first gap. The four deletions already had witnesses. Of the
16 assignments only the all-positive row was missing. On repeating the
search with this example, 160 branches needed the same signs together
with quasi-sobriety. Again just the all-positive assignment was missing,
this time out of 32. The least cardinality of a label and then the
least index within its interval give a way to find a generic point.
This completes the five-property cube and leads to a
[24-cube](ordinal24.json).

Another 148 branches needed the original triple with no isolated point.
Putting the ordinal layers [below a Scott chain](../../content/spaces/ordinal-layer-chain/index.md)
removes all isolated points. The resulting [25-cube](ordinal25.json)
includes all five properties above and the isolated-point coordinate.
After replay and another 10,000 steps the most frequent gap was the
original triple together with the compact-open homeomorphism group
property (308 branches). The global lower bound remained 28.

The cardinality coordinate offered another face with 15 of 16 assignments
covered. Instead of keeping every interval, start with the neighbourhood
families of the ultrafilters. At each further depth retain just the
intervals for labels reached at the preceding depth. The retained part
is open and contains every original point. Each test is an open set of
the original compactum, so there are at most $2^{\mathfrak c}$ tests.
Counting intervals one depth at a time gives the same bound on the
resulting space. Applying the Scott chain construction to this restriction
adds the cardinality coordinate to the 25-cube with every previous
supplier unchanged. The [26-cube](ordinal26.json) covers 67,108,864 profiles.

For the compact-open group property, add [two layers of tags](../../content/spaces/tagged-ordinal-chain/index.md)
before putting the chain on top. Their specializations encode a well-order
of the retained part. Thus every homeomorphism fixes the lower space
pointwise. This fills the missing all-positive assignment on the original
triple together with the group property. The [27-cube](ordinal27.json)
keeps the five coordinates of the 24-cube identified above, the isolated
point and cardinality coordinates, and adds the group coordinate. It
covers 134,217,728 assignments. Other coordinates change, since requiring
every coordinate of the 26-cube together with the group coordinate
leaves missing suppliers. After another 10,000 steps from the root the
most frequent gap is the original triple together with coherence, with
308 branches waiting for the all-positive assignment.

The [forest construction](../../content/spaces/ordinal-forest-chain/index.md)
fills that assignment. Each child belongs to a single parent, making
each copy Hausdorff. Clopen tests let us separate the trace of a compact
saturated set from any missing original point. After covering the common
trace of two such sets, a choice of one uncovered point from each
remaining copy is closed and discrete, hence finite. This gives
[coherence](../../content/spaces/ordinal-forest-chain/coherent.md) and
a [second 27-cube](forest27.json).

The next 308 branches needed the same four properties together with the
compact-open group property. All 31 other assignments had witnesses.
Encode the well-order using [one point for each comparison](../../content/spaces/tagged-ordinal-forest/index.md).
It forces just two tags into its neighbourhoods. A compact set has only
finitely many points in the new layers, so coherence is preserved.
This gives the [28-cube](forest28.json) and covers another $2^{25}$
assignments on the [combined 29 coordinates](README.md#counting-on-all-29-coordinates).

With both forests in the catalogue and triple propagation enabled, the
first 10,000 steps left 26 untried prefixes and 901 distinct missing
faces on improving branches. The most frequent has 555 branches waiting
on the all-positive assignment to $\alpha_3$, pseudoradiality and
containing $\beta\mathbb N$. All three pairs and the other seven
assignments have constructions. Neither countable dimension nor coherence
is needed for that first question.

A witness for this row would also settle
[TBE-OP-11337](../../lean/TopologyByExample/OpenProblems/FrontierMined/RankedTriples01.lean#L596)
by [the implication from $\alpha_3$ to $\alpha_4$](../../content/theorems/alpha-3-implies-alpha-4.md).
The [optional deferrals](deferred/alpha.json) set aside those two signed
questions in the working search. The rigorous search retains them as
unresolved. Both upper bounds at that stage were 47. With the deferrals, the most
frequent gap after 10,000 steps was a pseudocompact space with finitely
generated homology and a fundamental group that is not finitely
generated (208 branches). Only this assignment was missing on that triple.

The [pseudocompact extension of the Higman ray](../../content/spaces/pseudocompact-higman-ray/index.md)
fills it. Add uncountably many isolated points to the ray, requiring all
of them in every neighbourhood of the basepoint and all but countably many
in every open set meeting the ray. Every continuous real function is
constant. Maps from separable spaces still lift when the second condition
is dropped, making the ray a deformation retract in that finer topology.
The two topologies therefore have identical singular simplices, paths and
homotopies of paths.

## Two switches on the same sum

The next construction starts with the missing combination of trivial
first homology, failure of weak local simple connectivity and vanishing
Euler characteristic. Use the [pinched earring](../../content/spaces/earring-torus/index.md)
and adjust the Euler characteristic with simply connected summands.

The [general theorem](../../lean/TopologyByExample/Theorems/MarkedEuler.lean)
uses a rationally acyclic marker $M$ and suppliers with finite total
rational homology. Require all nontrivial simply connected compact CW
complexes with torsion-free homology to be neutral. Replay checks the
consequences of those hypotheses separately from the named examples.
Start the sum $X$ of the requested changes with a neutral component of
Euler characteristic $-1$. To give $M\sqcup X$ Euler characteristic $z$
after correction, set $d=z-1-\chi(X)$. Add two
[suspension examples](../../lean/TopologyByExample/Theorems/ProjectionNegative.lean)
of Euler characteristics $2+\max(d,0)$ and $-2-\max(-d,0)$.
Neither can be homeomorphic to $M$, whose Euler characteristic is one.
Thus $M$ stays invariant and gives the fixed point property for
homeomorphisms. Doubling removes it while preserving the vanishing or
nonvanishing of the Euler characteristic.

The [first Euler cube](euler28.json) keeps finite generation of integral
homology true and otherwise has the coordinates of [grown28](grown28.json),
adding vanishing Euler characteristic. The [second](euler-forest28.json)
uses the forest and includes pseudoradiality and semilocal contractibility.
To reproduce the latter from the empty set, require the compact-open
coordinate and use

~~~sh
uv run python tools/full_cubes.py --grow --expanded --marked --euler \
    --preserve finitely-generated-homology --require compact-open-homeo-group \
    --restarts 10 --swaps 60
~~~

The first Euler cube and grown28 together cover at least $3\cdot2^{27}$
assignments on their 29 coordinates. The former covers both Euler signs
when integral homology is finitely generated. The latter uses infinitely
many disjoint lines to switch off finite generation. Its rational homology
in degree zero then has infinite dimension, precluding vanishing Euler
characteristic. These counts concern this projection alone.

Before the telescope, after 10,000 steps from the root with the two optional
deferrals, 184 branches lacked a space with vanishing Euler characteristic and
torsion-free integral homology that is not finitely generated.
The other seven assignments and all three pairs have constructions.
This was the most frequent gap in that run. Without deferrals
the earlier question on $\alpha_3$ came first.

## A third independent homology coordinate

Take the [dyadic telescope](../../content/spaces/dyadic-telescope/index.md)
of a degree-two map on the five-sphere. Each finite stage retracts by
homotopy to its last sphere. Every cycle and every chain witnessing a
boundary has compact support inside such a stage. In degree five this gives
an increasing union of infinite cyclic groups, each of index two in its
successor. This group is torsion-free and cannot be finitely generated.
Rationally the only nonzero Betti numbers are one in degrees zero and five.
This fills precisely the missing assignment of the three-property cube.

In each of the two Euler 28-cubes above, turn finite generation from a
preserved sign into a coordinate by using the telescope to change it.
It leaves every other sum coordinate neutral. It is connected and the
changed sign distinguishes it from the marker. This gives the forest
and cylinder certificates. A separate greedy walk retains $\alpha_3$,
pseudoradiality, semilocal contractibility and weak local compactness.
Each certificate gives $2^{29}=536{,}870{,}912$ different profiles.
The projections overlap, so the counts cannot simply be added.

~~~sh
uv run python tools/grow_cubes.py --steps 15 --within euler-characteristic-zero \
    torsion-free-homology finitely-generated-homology
uv run python tools/full_cubes.py --grow --expanded --marked --euler \
    --require compact-open-homeo-group --restarts 10 --swaps 60
~~~

With the new incumbent, 288 branches in the next 10,000 attempts await
a semiregular, well-filtered, locally connected pseudoradial space failing
the $k_2$ property. A further question is whether a meta-Lindelöf, weakly
locally compact example can supply uncountable extent while preserving
the other signs of the first 29-cube.

### An obstruction to adjoining the H-space coordinate

The first 29-cube cannot extend by this coordinate. Require an isolated
point, cozero complementation, collectionwise normality, countable
paracompactness, meta-Lindelöfness and semilocal contractibility.
The path components are open. The isolated point has compact closure,
and all continuous real functions are constant on its path component.
The [homotopy unit criterion](../../content/theorems/isolated-cozero-meta-h-space.md)
forces the positive sign. The same argument applies under
[submetacompactness](../../content/theorems/isolated-cozero-submetacompact-h-space.md)
or [local relative compactness](../../content/theorems/isolated-cozero-locally-relatively-compact-h-space.md)
in place of the two covering assumptions. These are signed obstructions
in the theory, independent of the witness catalogue.

### Semiregularity and compact generation

At 20,000 attempts, 462 branches each were waiting on two five-property
cubes. Each had all 31 other assignments and all its four-property
projections covered. The missing space had to be locally connected,
pseudoradial and semiregular, fail compact generation and be well-filtered
in one case or quasi-sober in the other.

The [complete directed graph on the Fortissimo space](../../content/spaces/fortissimo-graph/index.md)
does both jobs. A neighbourhood of a vertex contains all incident edges.
The loops keep the open stars regular open. Every two vertices in an
open star are joined through an edge. The closed vertex subspace still
prevents compact generation. Starting with the two completed faces
gives [one nine-cube](graph-well-filtered9.json) and
[another](graph-quasi-sober9.json).

~~~sh
for p in well-filtered quasi-sober; do
    uv run python tools/grow_cubes.py --steps 100 --within k2-space locally-connected \
        pseudoradial semiregular "$p"
    uv run python tools/full_cubes.py --grow --expanded --marked --restarts 10 --swaps 60 \
        --require k2-space locally-connected pseudoradial semiregular "$p"
done
~~~

In the next search 204 branches lacked a semilocally contractible space
that was neither pseudoradial nor an H-space. The
[product rule](../../content/theorems/product-semilocally-contractible.md)
supplies this sign on the product of a continuum power of the reals and
the two-sphere. The three signs vary independently by sums. The sum rules
for $\alpha_{1.5}$, $\alpha_2$ and $\alpha_4$ also give three more full pairs.

Then 235 branches lacked the failure of semilocal contractibility with
cozero complementation, finitely generated homology, local connectedness
and $T_D$. The [closed long ray](../../content/spaces/closed-long-ray/index.md)
has two path components, one of which is the nonisolated last point.
Recording its [homology](../../content/spaces/closed-long-ray/finitely-generated-homology.md)
completes all 32 assignments. The resulting five-cube extends to a
[25-cube](closed-ray25.json).

~~~sh
uv run python tools/full_cubes.py --grow --expanded --marked --restarts 10 --swaps 60 \
    --require cozero-complemented finitely-generated-homology locally-connected \
    semilocally-contractible t-d
~~~

### Extending the completed faces

Adding countable $\pi$-character to the last five-cube left 63 of 64
assignments covered. The [ray with an interval at its tip](../../content/spaces/long-ray-interval-tip/index.md)
is $T_D$ because its two Hausdorff pieces are locally closed. It fills
the last gap and leads to a [26-cube](interval-tip26.json).

On another 192 branches the graph needed to have no isolated points and
retain the $T_0$ property. Multiply it by the [binary prefix tree](../../content/spaces/binary-prefix/index.md).
The [product is well-based](../../content/theorems/product-alexandrov-well-based.md),
and compact generation would pass to the graph. The graph has just
$\aleph_1$ points, so the product also has density at most $\mathfrak c$.
This gives a [ten-cube](prefix-graph10.json).

The next 164 branches lacked a strongly zero-dimensional space with trivial
first homology and torsion in the fundamental group. The
[extension of the acyclic presentation complex](../../content/spaces/pseudocompact-presentation/index.md)
has only constant real functions and retains the torsion. This completes
the three-cube and gives an [eight-cube](presentation8.json).

~~~sh
uv run python tools/full_cubes.py --grow --expanded --marked --restarts 10 --swaps 60 \
    --require countable-pi-character cozero-complemented finitely-generated-homology \
    locally-connected semilocally-contractible t-d
uv run python tools/full_cubes.py --grow --expanded --marked --restarts 10 --swaps 60 \
    --require has-isolated-point k2-space locally-connected pseudoradial t0 semiregular \
    density-at-most-c --supplier 'product(fortissimo-graph,binary-prefix)'
uv run python tools/full_cubes.py --grow --expanded --marked --restarts 10 --swaps 60 \
    --require torsion-free-fundamental-group trivial-first-homology strongly-zero-dimensional
~~~

### A fourth 29-cube with a possible extension

Exchange collectionwise normality, countable paracompactness and
meta-Lindelöfness in the first Euler cube for collectionwise Hausdorffness,
countable metacompactness and weak Lindelöfness. Every supplier in the
[result](extent29.json) has countable extent. One connected space of
uncountable extent with finite rational homology and all the other sum
coordinates neutral would give a 30-cube.

Here is a trap in trying to supply it. Take the cone on the closed long
ray, with the apex at height zero. At height one retain only the interiors
of the unit intervals, one for each countable ordinal. The midpoints
at height one form an uncountable closed discrete set. Adjoin to this set
the points on the long edge at heights $1-1/n$ for $n\ge 2$. The combined
set is still closed discrete since its potential new limits at height one
are absent. Yet it cannot be separated by pairwise disjoint open sets.
For each $n$ a neighbourhood at the long edge contains a final segment
of the horizontal ray at that height. The countably many starting points
have a common upper bound. Beyond that bound every neighbourhood of a
retained midpoint meets one of the chosen neighbourhoods. This rules out
this example and any extension keeping it as a closed subspace.

### Counting on 31 coordinates

Start with the fourth cube and add countable extent to the search.
All 435 pairs have witnesses. One missing assignment required finite
dimension, weak local compactness, Euler characteristic zero and
uncountable extent. The [incidence star](../../content/spaces/incidence-star/index.md)
has compact minimal neighbourhoods and a closed discrete set of continuum
many leaves. It is contractible, so the Euler correction applies. The star
also gives well-filteredness. To remove isolated points, take its
[product with the interval](../../content/spaces/incidence-star-times-interval/index.md).
Exchanging collectionwise Hausdorffness for countable extent now gives
the [fifth cube](star29.json).

At this stage one four-coordinate test had 15 of 16 assignments. It asked for
collectionwise Hausdorffness, weak local compactness, vanishing Euler
characteristic and uncountable extent simultaneously. The star fails
because the centre and a leaf are closed points with no disjoint
neighbourhoods. The window cone below fills this gap.

Now also allow a copy of $\beta\mathbb N$. Replay the following union.

```sh
uv run python tools/full_cubes.py --replay notes/full-cubes/extent29.json \
    --cover 'open-extension(stone-cech-extension-cylinder)' \
    'open-extension(tagged-ordinal-forest)' incidence-star-times-interval \
    radial-interval radial-metric
```

Each extra supplier reverses one preserved sign. If its sign on an
ordinary coordinate is unknown or opposite to the neutral sign, require
the ordinary change there and include its usual supplier as well.
The cylinder and forest allow a copy of $\beta\mathbb N$ when
pseudoradiality or $\alpha_3$ fails. The interval product allows
uncountable extent when collectionwise Hausdorffness fails. The two
radial examples also allow uncountable extent when weak Lindelöfness
and weak local compactness both fail and at least one of $\alpha_3$
and the compact-open group property fails.

For both reversals combine one choice from each list. Count the union
of the resulting sets of assignments by splitting on the required
coordinates, counting a row only once however many choices work.

| Contains $\beta\mathbb N$ | Countable extent | Assignments covered |
| --- | --- | ---: |
| No | Yes | 536,870,912 |
| Yes | Yes | 402,653,184 |
| No | No | 318,767,104 |
| Yes | No | 243,269,632 |

These four disjoint sets give **1,501,560,832** distinct profiles on the
projection, leaving **645,922,816** assignments outside this union.
This is a lower bound on coverage. Fullness on 31 coordinates remains open.

### The 30-cube

The [cone with open windows](../../content/spaces/aronszajn-window-cone/index.md)
changes the base of the failed long-ray construction. Inside an ordered
continuum, the complement of the closure of any countable subset is now
a countable union of open convex sets. Retain uncountably many disjoint
open intervals at height one. Pick one point from each to obtain a closed
discrete set. A closed discrete set outside the window cylinders is
countable, by compactness of the lower bands. Its horizontal projection
misses every window. The countable cover of the complement of its closure
allows the two parts of a closed discrete set to be separated. See the
[separation proof](../../content/spaces/aronszajn-window-cone/collectionwise-hausdorff.md).

The space is contractible, so has Euler characteristic one. Use the
Euler correction on the sum to obtain the missing zero sign. This fills
the four-coordinate gap. The same space supplies uncountable extent with
all other sum coordinates neutral in [the certificate](window30.json).
The full 30-cube gives $2^{30}=1{,}073{,}741{,}824$ distinct profiles.

To reproduce the growth from the empty cube, start with a fresh checkpoint.
The first command uses only the list of coordinates from the certificate,
with no supplied cube as a witness. The second searches the wider sum
pool starting with the three sum coordinates of the missing face and the
compact-open group property. The last two commands check the union and
the alternative 30-cubes.

```sh
axes=$(uv run python -c 'import json; print(*json.load(open("notes/full-cubes/window30.json"))["changes"])')
uv run python tools/grow_cubes.py --no-seeds --steps 200 --state work/from-empty.json \
    --first collectionwise-hausdorff weakly-locally-compact euler-characteristic-zero countable-extent \
    --within $axes euler-characteristic-zero homeomorphism-fixed-point-property
uv run python tools/full_cubes.py --grow --expanded --marked --euler \
    --require countable-extent collectionwise-hausdorff weakly-locally-compact compact-open-homeo-group
uv run python tools/full_cubes.py --replay notes/full-cubes/window30.json \
    --cover 'open-extension(stone-cech-extension-cylinder)' 'open-extension(tagged-ordinal-forest)'
uv run pytest -n 0 tests/test_full_cubes.py -k window_exchanges
```

The first run validated all 435 pairs and reached dimension 30 in 30
steps. Every prefix of size at least three had a sum certificate. No
gaps or untried prefixes remained within those coordinates. Growth in the
larger pool found another 30-cube using $\alpha_{1.5}$ and
meta-Lindelöfness. For the mixed catalogue bound, a 10,000-step run
over all 312 properties reached 30 when the largest seed had size 29.

For 44 distinct choices of coordinates, keep 26 fixed and choose
the remaining four as follows.

* Choose weak Lindelöfness or meta-Lindelöfness. The long line supplies
  the change in either case.
* Choose well-filteredness or quasi-sobriety. The product of the chain
  with two tops and the interval supplies either change.
* Choose pseudoradiality together with containing a copy of
  $\beta\mathbb N$, or either one together with one of
  $\alpha_1,\alpha_{1.5},\alpha_2,\alpha_3,\alpha_4$.
  These are eleven choices. The supplier for each change is specified
  in [the exchange test](../../tests/test_full_cubes.py).

Replay verifies $2\cdot2\cdot11=44$ full cubes. Their counts cannot simply
be added. On the 31 coordinates of the preceding table, use the corrected
30-cube and the cylinder or forest as before. The covered profiles are
all those with no copy of $\beta\mathbb N$ and those with a copy where
pseudoradiality or $\alpha_3$ fails. This gives
$7\cdot2^{28}=1{,}879{,}048{,}192$ distinct profiles, leaving
$2^{28}=268{,}435{,}456$ outside the union. A full cube on exactly these
coordinates would solve [TBE-OP-11337](../../lean/TopologyByExample/OpenProblems/FrontierMined/RankedTriples01.lean#L596).
This observation gives no obstruction to other choices of 31 properties.

### Counting on the union of the 44 coordinate sets

The union has 37 coordinates, including the two independent switches.
Use the closed square as a neutral marker on the other 35 coordinates.
The [list of 57 further inputs](covers/window37.json) lets us count
distinct outputs even when several sums give the same assignment.

For each input let $S$ be the coordinates with a known change and $R$
all coordinates on which neutrality has not been proved. Thus
$S\subseteq R$. To realise a set $D$ of changes, we can use this input
if $R\subseteq D$. For every $i\in D$ require some such input with
$i\in S$. Choose one for each $i$. Together these summands supply every
change in $D$ and preserve all signs outside it. In particular an unknown
sign is harmless only if another summand supplies the required change.

The [replay test](../../tests/test_full_cubes.py) checks the marker,
admissibility of all inputs, and neutrality of the Euler corrections.
For each input the counting formula makes an auxiliary variable
equivalent to $R\subseteq D$. These variables are determined by $D$,
so the count does not multiply by the number of choices of witnesses.
There are 735,068,160 sets $D$. The two switches give four profiles
for each, or 2,940,272,640 in total. This exceeds $2^{31}$ while
leaving the question of a full 31-cube open.

### Countable tightness

Start with countable tightness and countable $\pi$-character. Adjoining
the compact-open group property, well-filteredness and the Baire property
produced a face with 31 of its 32 assignments covered. Every deletion
already had witnesses. The missing assignment required all five properties
except countable $\pi$-character, which had to fail.

The [tagged subspace of the $\Sigma$-product](../../content/spaces/tagged-tight-sigma/index.md)
fills that gap. Countable support lets us choose sequences while any
countable family of basic open sets still leaves a free coordinate.
Restricting the number of coordinates in two dense families of cuts
gives a cover by two zero-dimensional subspaces. One coordinate can
still vary continuously at a time. Comparison tags encode a well-order,
and the resulting space is rigid. Use its open extension as the supplier
for failure of countable $\pi$-character.

Continuing from that face gives a [29-cube](tight29.json). A second
29-cube replaces compact generation by pseudoradiality. Keep the same
supplier for the exchanged coordinate and use the open extension of
the Fortissimo chain in place of that of the long circle for failure
of countable tightness. Both cubes use $\alpha_4$. The [replay
test](../../tests/test_full_cubes.py) checks both constructions.

### Compact generation together with pseudoradiality and countable tightness

Trying both exchanged coordinates together exposed a triple with seven
assignments covered. The missing case was a countably tight compactly
generated space failing pseudoradiality. On the
[splitting compactum](../../content/spaces/split-compactum/index.md)
keep the isolated points and use only
[negative coordinate tests](../../content/spaces/negative-split/index.md)
at the remaining points. The first coordinate at which a point fails
a test gives a way to select countably many witnesses to closure.
Testing on the original compact Hausdorff space and on convergent
sequences suffices for compact generation. The isolated points are
dense but contain all their transfinite limits.

Starting from this triple, the search reached 27. A five-property
face required the same signs together with local connectedness and
no isolated points. Putting a [Scott chain above the space](../../content/spaces/negative-split-chain/index.md)
supplies these signs and the search reached 28. Adjoining the
compact-open group coordinate exposed a four-property face with
14 assignments. Both missing assignments needed countable tightness
and a topological compact-open homeomorphism group. One required
compact generation and failure of pseudoradiality, the other the
reverse. Use incidence tags before adjoining the chain, starting with
the [negative tests](../../content/spaces/tagged-negative-split/index.md)
and the [real line with a cocountable point](../../content/spaces/tagged-cocountable-point/index.md)
respectively. At each step all the immediate deletions of the missing
face already had witnesses.

This gives a [third 29-cube](triple29.json) by keeping both coordinates
and omitting countable dimension. Trying to restore countable dimension
leaves 15 of 16 assignments on its union with the initial triple.
We need a countable-dimensional countably tight compactly generated
space failing pseudoradiality. Trying semilocal contractibility exposed
a six-property face with 63 assignments covered. Its missing case needs
countable tightness, local connectedness, torsion-free homology, weak
local compactness and weak local simple connectivity together with
failure of semilocal contractibility.

### Two cones and countable tightness

The [joined cones](../../content/spaces/twin-cones/index.md) fill the last
gap. Replace each nonzero interior point of a closed disk by a circle
of directions. Every connected second-countable space mapping to the
resulting disk and meeting the unsplit centre maps constantly. Indeed
the image visits only countably many split fibres. Form two cones on
the disk and identify their base centres. Each sphere map contracts,
but a contraction of a neighbourhood at the meeting point would have
to send nearby points through two different tips.

The [new 30-cube](twin30.json) grows from the [third 29-cube](triple29.json)
by adding semilocal contractibility. Starting instead at countable
tightness and semilocal contractibility, the six-property face above
now succeeds. The same 30 coordinates grow from there.

Restore countable dimension. In the sum calculation only one pattern
on four coordinates remains uncovered. To see this, collect inputs for
which all the other sum signs are neutral. Changes to countable
dimension, countable tightness and compact generation are available
separately. The change to pseudoradiality is available whenever at least
one of the other three changes is requested. Use the open extension
of the tagged negative splitting space, the splitting compactum under
a chain, or the tree layer extension cylinder, respectively. The
remaining 25 sum signs can change singly while preserving all four,
and both switches are free. Thus $15\cdot2^{27}=2{,}013{,}265{,}920$
assignments on these 31 properties have witnesses. The uncovered
$2^{27}$ share the four signs already missing in the small search.

On the union of the earlier 37 coordinates with countable tightness,
the [closed square and 62 additional inputs](covers/tight38.json)
give **4,256,366,592** distinct profiles, up from 3,830,720,000
before the joined cones. Adding radiality and the strong Choquet
property gives the union of all 136 maximum coordinate sets. With
[82 additional inputs beside the square](covers/twin40.json) the same
calculation gives 1,721,516,032 sets of changes, or **6,886,064,128**
profiles after restoring both switches. (Before more values of the inputs
were proved, the count was 6,665,404,416.) This is a single lower bound.
The counts on smaller projections may overlap it.

### Starting without a preferred set of coordinates

The search can rediscover dimension 30 with the entire vocabulary in
its original order. Start with a fresh state file.

~~~sh
uv run python tools/grow_cubes.py --state work/empty.json --no-seeds --greedy 16 --steps 0
uv run python tools/grow_cubes.py --state work/empty.json --no-seeds --steps 10000 \
    --catalogue-bound --euler-maxima
~~~

After the singleton and pair passes, each greedy walk starts with the
empty cube in one sum pool. An addition must preserve a neutral witness
and every previous single change and supply the new change. A walk can
drop one to four coordinates and grow again. Whenever a walk improves
the incumbent, replay its prefixes with the usual validator, including
the two switches where available. The greedy walks reached 30 with $\alpha_4$,
countable tightness and radiality. The second
continues the general search with the improved lower bound. The step
budget counts only trials from that search. Failure to extend a walk
in any one pool eliminates no branch from it.

### Counting all maximum coordinate sets in the catalogue

Without seeds, reaching 30 requires both switches and 28 columns of
the Euler-zero relaxation. Otherwise the bounds above give at most 29.
To enumerate every tie, retain branches whose upper bound equals the
incumbent. Each branch still grows one column at a time with witnesses
for the neutral row and every single change in this relaxation. Keep all
ties at the current best dimension and discard them whenever it increases.

At the joined-cones checkpoint the search found exactly 136 sets of 28 columns and verified all of
them against the original sum pools with both switches restored. The
[exchange test](../../tests/test_full_cubes.py) independently finds and
replays the same number with just the 83 inputs above. This exhausts
the coordinate sets even if the indexed row methods may be mixed freely.
There can be many choices of witnesses for each.

The 136 sets share 23 coordinates, counting both switches. Each chooses
one of weak Lindelöfness and meta-Lindelöfness, and one of
well-filteredness and quasi-sobriety. The remaining five coordinates
have 34 possibilities. In this table an $\alpha$ property means one of
$\alpha_1,\alpha_{1.5},\alpha_2,\alpha_3,\alpha_4$.

| Fixed signs to vary | Further choices | Count |
| --- | --- | ---: |
| Baire, countable dimension and an $\alpha$ property | Compact generation with one of containing $\beta\mathbb N$, countable tightness, pseudoradiality or radiality | 20 |
| Baire, countable dimension, countable tightness and an $\alpha$ property | Pseudoradiality or radiality | 10 |
| Baire, countable tightness, compact generation and pseudoradiality | $\alpha_3$ or $\alpha_4$ | 2 |
| Countable dimension, compact generation, pseudoradiality and containing $\beta\mathbb N$ | Baire or strongly Choquet | 2 |

### What one more input can do

Keep the columns, transfer rules and old signatures fixed. Suppose we
add at most one ternary row to each of the two relaxed matrices. One
new row cannot supply two distinct singleton changes on the same
projection. Deleting the coordinate it changes therefore leaves all
the other singleton witnesses in the old matrix. The relaxation gives
the neutral row for free. In particular, each relaxed dimension can
grow by at most one. The ordinary case, even with the marker, can then
reach at most 30. The small direct-only bounds also stay below 31.

For 31 we therefore need the two switches and 29 Euler-zero columns.
Deleting the change supplied by the new row leaves one of the 136 maxima
just enumerated. For each of its original 28 changes we need some old
supplier that is also neutral on the added column. The search retains
all the old witnesses for each change when applying this test.

Exactly 792 pairs of a maximum and an added column pass. For the new
singleton change, require the other 28 signs to be neutral, the Euler
characteristic to vanish and each fixed point sign to be possible.
The recorded obstructions exclude 776 pairs.

| Added column | Existing column in the obstruction | Pairs |
| --- | --- | ---: |
| Connected quasicomponents | Vanishing Euler characteristic | 136 |
| Open components | Semilocal contractibility | 136 |
| Open path components | Semilocal contractibility | 136 |
| Semilocal simple connectivity | Semilocal contractibility | 136 |
| $k_1$ | $k_2$ | 96 |
| $k_1$ | Weak local compactness | 40 |
| Containing $\beta\mathbb N$ | Countable tightness | 68 |
| Containing $\beta\mathbb N$ | Radiality | 20 |
| Pseudoradiality | Radiality | 8 |

Eight surviving requests add a copy of $\beta\mathbb N$ in the presence
of pseudoradiality and $\alpha_3$ or $\alpha_4$. These would have solved
TBE-OP-11337, since [proved in ZFC](../../lean/TopologyByExample/OpenProblems/Resolved/BetaNatPseudoradial.lean).
The requests themselves remain open. The other eight need failure of pseudoradiality in a
countable-dimensional countably tight compactly generated space. Each
group has the four choices of covering and sobriety coordinates for
each choice of $\alpha$ property. The Euler-zero report records all
requests and obstructions under `one_signature`. This argument leaves
open the effect of a new operator or a single space supplying several
signatures through existing operators.

### Trying all additions to the witnessed 30-cubes

The `--extend-maxima` pass uses the original construction rules to
verify the ties with both switches restored. It grows each verified
parent one axis at a time. From these parents it considers every
one-property addition in the search vocabulary, including properties
outside the sum laws. Reaching a child by several deletions counts
once. In `pending_by_addition` each possible last axis counts separately.

First update the admissible additions using the clauses and forced
signs on the parent's two constant rows and their single changes.
For each remaining addition check the new singleton, its pairs and
its triples. Continue through the usual deletion checks. A common
missing face suspends all the extensions waiting on it. A later
obstruction can remove earlier suspensions from the report. The
global search stack is retained and the new facts enter its checkpoint.

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --catalogue-bound --euler-maxima --extend-maxima --triple-bound 1 \
    --state work/extend.json > work/extensions.json
~~~

The small conflict budget here enables propagation on witnessed pairs.
For the stronger global bound use the separate budget and pattern
count above. At the punctured product checkpoint, the 136 parents gave
37,760 distinct proposals. The theory excluded 36,568. The other 1,192
were waiting on 88 faces, ranked by the number of children waiting on
each. No research deferrals were used. Even excluding every one of
these children would leave open branches that contain none of the
136 known 30-cubes.

### A punctured product on the pseudocompact branch

When trying pseudocompactness, 128 parents containing countable
dimensionality exposed the same four-property face in a walk that
added the old properties in alphabetical order. Every deletion and
15 assignments were covered. The missing space had to be
countable-dimensional, pseudocompact and collectionwise Hausdorff with
uncountable extent.

Take the [punctured product](../../content/spaces/fort-ultrafilter-plank/index.md)
of a Fort space with the space of ultrafilters on the naturals.
The punctured edge is closed and discrete. Off it every sequence has
a cluster point there, since otherwise its second coordinates would
converge to the deleted free ultrafilter while avoiding that point.
This part is dense, giving pseudocompactness. The disjoint columns
separate the points of the edge and every closed discrete set has
only finitely many other points.

The resulting [20-cube](plank20.json) also varies weak Lindelöfness
and countable metacompactness. In the all-additions pass, checking
triples first exposed a different missing case on all 136 extensions
by pseudocompactness. It requires vanishing Euler characteristic
and failure of finite generation of integral homology.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k catalogue_cube_replays
~~~

### Closed points on the sequential branches

Ten of the parents choose countable dimension, countable tightness,
radiality and weak Lindelöfness. Radiality and countable tightness
give sequentiality. Together with $T_0$, countable metacompactness,
collectionwise Hausdorffness and weak local compactness this gives
[compact neighbourhood closures](../../content/theorems/sequential-closed-points-compact-closures.md).
The key is that taking the unique closed specialisation of each point
is continuous. To check preimages of closed sets it suffices to test
convergent sequences. The closure of the range together with the
limit is countably compact, so the closed specialisations of the terms
have a cluster point there.

Request cozero complementation and an isolated point. With semilocal
contractibility the path components are open. This forces an
[H-space structure](../../content/theorems/isolated-retraction-h-space.md),
eliminating the negative sign. If we additionally require connectedness
we obtain path connectedness and hence a
[focal point](../../content/theorems/isolated-retraction-focal.md).
This conflicts with vanishing Euler characteristic. The same row
works for path connectedness, σ-connectedness or having a cut point.
The five exclusions on ten parents give 50 further exclusions in ZFC.

### Filling the first missing triples

The [pseudocompact extension of the dyadic telescope](../../content/spaces/pseudocompact-dyadic-telescope/index.md)
has vanishing Euler characteristic and infinitely generated integral
homology. The finer topology used to retract onto the telescope has
exactly the same singular simplices. This fills the triple on which
all 136 pseudocompact extensions were waiting. It grows to a
[12-cube](telescope12.json) including torsion freeness of homology
and weak local simple connectivity.

The [tagged sum of the rationals and the sequential fan](../../content/spaces/tagged-rational-fan/index.md)
is rigid. The open summands witness failure of the Baire property
and of $\alpha_4$. For each of the five diagonal properties it fills
the negative sign on three triples. The table gives the other two
signs needed in each case. The growth column is for $\alpha_4$.

| Group condition | Other sign | Witnessed dimension |
| --- | --- | ---: |
| Abelian | Failure of Baire | 3 |
| Countable | Coherent | [17](rigid17.json) |
| Torsion | Cardinality at most $2^{\mathfrak c}$ | [15](rigid15.json) |

The first line uses eight direct recipes. The others use sums with
finitely many clopens in each summand. Together the 15 triples were
the first gaps on 384 proposed extensions.

The [private extension](../../content/operators/private-extension.md)
of the upper-set naturals is semiregular and
[Baire](../../content/theorems/private-extension-baire.md).
It [cannot be a $d$-space](../../content/theorems/private-extension-d-space.md)
since the original chain has no supremum. It is $T_0$, so both
quasi-sobriety and well-filteredness fail. This fills the two triples
blocking 64 proposals. Using the same rules with the private extension
of the binary tree with a generic tip yields a [27-cube](leaves27.json)
for either choice of the last property.

Repeating the all-additions pass on these inputs still gives 136
parents and 37,760 children. There are now 36,618 exclusions and
1,142 pending children. The 18 filled triples had been the first
gaps for 584 children. The new list has 96 distinct first gaps.
For instance, the pseudocompact case has advanced to five properties,
adding the requirements of $T_0$, trivial first homology and weak
local simple connectivity to pseudocompactness and failure of finite
generation. The Euler sign is free on this particular face.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k 'tagged_fan or private_extension or sequential_retraction'
~~~

### Correcting individual rows and extending rigid spaces

The Euler correction in
[the marked sum theorem](../../lean/TopologyByExample/Theorems/MarkedEuler.lean)
only needs to be neutral outside the set of requested changes.
If a correction summand might have infinitely many orbits, for example,
we can still use it in a row that asks for infinitely many orbits.
The search keeps a separate pool for such rows. A supplier must still
witness each change, the marker must be neutral on all the selected sum
coordinates, and the restrictions on clopens still apply. The extra
coordinates cannot be used as free switches. This worked for six
triples involving finitely many orbits and vanishing Euler characteristic
before the following direct witnesses became available.

The [extension by an asymmetric suspension](../../content/operators/circle-extension.md)
embeds any nonempty rigid space in a rigid space of Euler characteristic
zero. Apply it to the tagged rational fan and to the large rigid ordered
tree. This gives the required failures of the diagonal properties and
of the cardinal bound while the homeomorphism group is countable and
there are infinitely many orbits. For the abelian group triples, take
the sum of the rigid cardinal tree with a dense point and either the
tagged rational fan or the rigid Hilbert cube.

The [direct recipes](rows/extension-triples.json) now cover all eight
rows of each of the following 18 triples. Each line allows any of the
five diagonal properties or the indicated alternative.

| Group condition | Second property | Alternative to a diagonal property | Children waiting |
| --- | --- | --- | ---: |
| Abelian | Cardinality at most $2^{\mathfrak c}$ | Countable-dimensional | 132 |
| Countable | Vanishing Euler characteristic | Cardinality at most $2^{\mathfrak c}$ | 112 |
| Finitely many orbits | Vanishing Euler characteristic | Cardinality at most $2^{\mathfrak c}$ | 116 |

The private extension of the upper-set naturals has a
[compact-open topological group](../../content/theorems/private-extension-rigid-compact-open.md).
This gives a [24-cube](leaves24.json) with semiregularity and either
quasi-sobriety or well-filteredness, clearing two triples for 68
children. The $T_0$ proof for the pseudocompact telescope gives a
[12-cube](telescope-t0-12.json) containing the five properties needed
by the 136 pseudocompact children.

Repeating the all-additions pass clears the first gap for 564 children.
All 1,142 pending children still need work, now on 92 distinct faces.
The most frequent missing row asks for a pseudocompact semilocally
contractible space with trivial first homology and infinitely generated
integral homology. The restricted catalogue maximum is still 30.

### Local contractions and rigid retractions

The [pointed contraction](../../content/spaces/pseudocompact-dyadic-telescope/semilocally-contractible.md)
at the foot of the telescope supplies the missing row for the
pseudocompact branch. The initial half-cylinder has local coordinates
in which the contraction fixes the south pole. At other points we
can omit the pole entirely. This lets us hold the added points fixed
during the homotopy. The completed four-property cube extends to a
[13-cube](telescope13.json).

Another 60 children needed a semiregular finite-dimensional space
with no isolated points, semilocally contractible but not cozero
complemented. The [wedge of the interval and Sierpiński space](../../content/spaces/unit-interval-sierpinski-wedge/semiregular.md)
is semiregular because the attachment point is nonisolated in the
interval. Multiplication by an interval removes the isolated point.
This fills the five-property face and yields a [28-cube](wedge28.json).
The all-additions pass now has 97 distinct missing faces among the
same 1,142 children. The pseudocompact branch has split into two
questions involving quasi-sobriety and well-filteredness respectively.

The unrestricted search also grew from the bottom. At 10,000 steps
its most frequent gap was the triple of asphericity, local connectedness
and nontrivial point stabilizers, holding up 52 branches. On attaching
distinct finite chains to a dense sequence, connected open sets lift
to connected open sets, and collapsing the chains is a homotopy
equivalence. The [rigid extension of the figure-eight and projective plane](../../content/spaces/rigid-bouquet-plane/locally-connected.md)
is locally connected and nonaspherical. Taking its sum with the rigid
cardinal tree with a dense point supplies the other missing sign.
The [rigid extension of the countable bouquet](../../content/spaces/rigid-countable-bouquet/index.md)
instead fails both finite generation of homology and $\alpha_4$.
The [direct recipes](rows/retractions.json) cover all assignments on
these three- and four-property faces, and on the triples of vanishing
Euler characteristic, injective path connectedness and either
$\alpha_1$ or $\alpha_{1.5}$.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k rigid_retractions
~~~

### Two spaces with a shared interval

Continue the five-property semiregular face one property at a time.
The four gaps below had every proper face covered.

| Required witness | Construction | Dimension reached |
| --- | --- | ---: |
| Semiregular, incoherent, compact-open group, cardinality at most $2^{\mathfrak c}$ | [Rooted fork](../../content/spaces/rooted-fork/compact-open-homeo-group.md) | [26](fork26.json) |
| Semiregular Baire $\alpha_1$ space without isolated points, compactly generated but not quasi-sober | Private extension of the upper-set naturals times the interval | [27](private27.json) |
| Semiregular locally connected radial space of density at most $\mathfrak c$, semilocally contractible but not compactly generated | [Fortissimo space with a shared interval](../../content/spaces/shared-fortissimo-interval/index.md) | [20](shared20.json) |
| Semiregular $T_0$ space with countable π-character and density at most $\mathfrak c$, cardinality greater than $2^{\mathfrak c}$ | [Ultrafilter space with a shared interval](../../content/spaces/shared-ultrafilter-interval/index.md) | [23](shared23.json) |

In the last two examples the common interval connects the lifted
basic neighbourhoods. The private intervals detect the exterior of
each regular open set in the original space. The construction preserves
a closed copy of the original space. In the ultrafilter case this
includes a copy of $\beta\mathbb N$, giving a
[second 23-cube](shared-beta23.json).

A nonempty irreducible closed subset of the pseudocompact telescope
either contains an isolated point or lies in the original Hausdorff
space. This proves [quasi-sobriety](../../content/spaces/pseudocompact-dyadic-telescope/quasi-sober.md)
and hence well-filteredness. The [14-cube](telescope14.json) works
for either choice of coordinate. In the all-additions pass this
and the ultrafilter example clear the first gap for 156 children.
The 1,142 pending extensions now have 98 distinct first gaps.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k shared_intervals
~~~

### Open sheets and a compact cover of the telescope

On four further faces the compact-open group property and
semiregularity occur together. Each proper face already had a
construction. The first three need failure of the Baire property in
a countable-dimensional space, respectively with countable
π-character, local connectedness, or radiality and density at most
$\mathfrak c$. The fourth needs failure of weak local compactness
with $\alpha_4$, finite dimension and semilocal contractibility.

Give each member of a countable connected base a different finite
number of [open sheets](../../content/families/connected-sheets/index.md).
The number determines the open set and forces homeomorphisms to fix
the original points. The [rational grid](../../content/spaces/sheet-grid/index.md)
and the [metric hedgehog](../../content/spaces/sheet-hedgehog/index.md)
give the two failures. Normality also gives the separation needed for
the next face with collectionwise Hausdorffness. The
[radial 28-cube](sheets-radial28.json) and the
[locally connected 28-cube](sheets-local28.json) between them
cover all four faces.

The [compact cover](../../content/spaces/pseudocompact-dyadic-telescope/sigma-compact.md)
of the pseudocompact telescope fills two further gaps, each with
pseudocompactness, torsion-free homology, weak local simple connectivity
and failure of finite generation of homology. The remaining coordinate
is [meta-Lindelöfness in dimension 15](telescope-meta15.json)
or [weak Lindelöfness in dimension 16](telescope-weak16.json).

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k connected_sheets
~~~

### Descending and Fortissimo intervals

The next three minimal gaps involve semiregularity, a topological
compact-open homeomorphism group and absence of isolated points.
Each has a single missing assignment.

| Additional requirements | Witness |
| --- | --- |
| Baire, failure of compact generation | Open extension of the [Fortissimo space with a shared interval](../../content/spaces/shared-fortissimo-interval/index.md) |
| Failure of quasi-sobriety | Product of the [private extension](../../content/theorems/private-extension-alexandrov.md) of the upper-set naturals with the unit interval |
| $T_0$, finite dimensional, failure of countable metacompactness | [Descending chain with a shared interval](../../content/spaces/descending-intervals/index.md) |

For the two shared-interval spaces, first restrict the homeomorphisms
to the open sum of intervals. Each compact set meets the original
points in a finite set. Removing all generalisations of those points
leaves a compact set in the open sum. Thus tests there and point
evaluations on the original points suffice to control the group
operations. The proofs use [different](../../content/spaces/shared-fortissimo-interval/compact-open-homeo-group.md)
[arguments](../../content/spaces/descending-intervals/compact-open-homeo-group.md)
for the compact remainder.

The [resulting 30-cube](intervals30.json) includes all three faces.
Adding $|X|\le 2^{\mathfrak c}$ leaves a missing assignment already
on five coordinates. It asks for a radial semiregular $T_0$ space
with density at most $\mathfrak c$ and cardinality greater than
$2^{\mathfrak c}$. This is a construction gap. There is no exclusion
in the search from failing to find such a space.

There are 100 additional 30-cubes. They share 25 coordinates, including
the two switches, semiregularity, radiality and countable dimension.
Choose an $\alpha$ property, one of weak Lindelöfness and
meta-Lindelöfness, one of quasi-sobriety and well-filteredness, and a
pair in the following list.

* $T_0$ and one of $|X|\le\mathfrak c$, $|X|<2^{\mathfrak c}$,
  $|X|\le 2^{\mathfrak c}$ and $d(X)\le\mathfrak c$.
* $|X|\le 2^{\mathfrak c}$ and $d(X)\le\mathfrak c$.

This gives $5\cdot 2\cdot 2\cdot 5=100$. All use the fixed point
marker and Euler correction. The [replay test](../../tests/test_full_cubes.py)
reconstructs these cubes along with the later additions.

### Counting two cardinality refinements

Use the [closed square and 137 further inputs](covers/intervals43.json)
on the 43 coordinates of these cubes. First omit the two properties
$|X|\le\mathfrak c$ and $|X|<2^{\mathfrak c}$. This gives 8,894,637,056
certified assignments on 41 coordinates. Using all 43 coordinates
gives 8,731,472,896 certified assignments. Projecting these fully
certified assignments back to 41 coordinates gives 7,956,526,080
distinct assignments. Every one of these was counted in the first
pass. The first pass also allowed witnesses with unknown signs on
the two omitted coordinates.

For each coarse assignment missing from the projection, choose one
of its witnesses. Its full profile differs from every fully certified
assignment in a coarse coordinate. This gives the lower bound
$$
8{,}731{,}472{,}896 + 8{,}894{,}637{,}056 - 7{,}956{,}526{,}080
= 9{,}669{,}583{,}872.
$$
All three counts include the two independent switches. Restricting
the inputs instead to the 30 interval coordinates and the property
$|X|\le 2^{\mathfrak c}$ gives 2,034,499,584 assignments.

### Growing the 29-dimensional layer

The search can stop at a prescribed dimension on every branch. Retain
ties and apply the upper bound to the target dimension even when a
larger cube is known. This keeps smaller cubes which cannot grow any
further within the current pool. To look for the next construction,
keep each proposed addition for which the marker and every old
singleton change still have witnesses neutral on the new coordinate.
All choices of these witnesses are retained. Try the addition with
the full witness index, checking the smaller faces first. This is a
priority rule for finding missing inputs. It leaves the unrestricted
search queue intact.

Two initial obligations on branches through the 29-dimensional
layer were as follows.

* On finite dimension, submetacompactness and meta-Lindelöfness the
  missing assignment asked for the first two without the third.
  [Bing's Example H](../../content/spaces/bing-example-h/finite-dimensional.md)
  has a disjoint open shrinking for every finite open cover.
* On submetacompactness, finite generation of homology, weak local
  compactness and weak Lindelöfness the first three were needed without
  the fourth. Add a private terminal at each leaf of the star, then
  [double each position](../../content/spaces/doubled-star/index.md).
  A cover by vertex stars has no countable part with dense union.
  The space remains contractible and metacompact.

This gives [a 30-cube](doubled30.json) with weak Lindelöfness,
submetacompactness and semiregularity. The five choices of diagonal
property, two of quasi-sobriety or well-filteredness and two of
metacompactness or submetacompactness give twenty more cubes.

With distinct empty checkpoint paths, run

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --euler-layer 29 --state work/layer29.json
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --state work/doubled.json
uv run pytest -n 0 tests/test_full_cubes.py -k doubled_star
~~~

The first run visits 361,866 nodes to find 20,334 full 29-cubes.
After the initial exclusions and the neutrality test there are 8,341
distinct children. Three more are excluded, 256 are witnessed and
8,082 await one of 70 smaller faces. The second run independently
matches the 256 with the Euler relaxation and considers all 71,060
distinct one-coordinate extensions. Of these 68,718 are excluded
and 2,342 wait on 128 distinct faces. The small conflict budget here
enables triple propagation. It does not reproduce the stronger
[global bound](#a-global-upper-bound-from-witnessed-pairs).

The [147 listed inputs](covers/doubled45.json) give 10,362,847,232
fully certified assignments on the union of the 45 coordinates.
Omitting the same two cardinality coordinates as above gives
10,311,217,152 assignments, of which 9,362,853,888 occur as
projections of fully certified assignments. As before we can
choose one more witness per remaining coarse assignment. Hence
we have at least
$$
10{,}362{,}847{,}232+10{,}311{,}217{,}152-9{,}362{,}853{,}888
=11{,}311{,}210{,}496
$$
distinct profiles.

### Growing the 30-dimensional layer

Two of the previous 30-cubes agree on 29 coordinates. One varies
meta-Lindelöfness and one varies weak Lindelöfness. To put them
together, the search first needed a weakly Lindelöf space without
isolated points, both finite-dimensional and countable-dimensional,
which is not meta-Lindelöf. This five-coordinate gap occurred on
672 branches of the preceding layer.

Take the [long ray with two open copies and paired poles](../../content/spaces/double-ray/index.md).
Each side has a pair of indistinguishable poles whose least
neighbourhood is that side together with its poles. The two sides
have dense union, so choosing one cover member per pair suffices for
weak Lindelöfness. The original ray is closed, countably compact and
noncompact, preventing meta-Lindelöfness. At a base point use the same
open interval on all three copies. Such bands lift a shrinking on the
ray, and adding the two disjoint sides increases its order by at most
one. A sphere map meets the closed base in a bounded set, which lets
us [contract the map](../../content/spaces/double-ray/weakly-contractible.md)
by moving down a bounded interval and using specialisation on the two
sides. Together with the [doubled star](../../content/spaces/doubled-star/index.md)
for the opposite change this gives the [31-cube](ray31.json).

Two other five-coordinate gaps have independent sum certificates.
For the closed discrete set of size $\mathfrak c$ use the product
of the incidence star with a compact interval. Metacompactness
passes to this product. For failure of meta-Lindelöfness with
submetacompactness use the
[chain with continuum many limits](../../content/spaces/tail-limits/index.md).

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --euler-layer 30 --state work/layer30.json
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --state work/ray.json
uv run pytest -n 0 tests/test_full_cubes.py -k 'five_coordinate_covering_gaps or doubled_star'
~~~

The first run visits 12,646 nodes and finds 629 witnessed 30-cubes.
Of 104 children surviving the exclusions and old-witness test, ten
are full and 94 wait on ten distinct smaller faces. In each full cube
we can independently choose any of the five diagonal properties and
either quasi-sobriety or well-filteredness. Deleting either of the
two Lindelöf coordinates always gives a member of the previous 256.

The second run starts with 39,865 witnessed pairs, 8,526 exclusions
and 125 unresolved pairs. At `e766d65e6` the ordinary relaxation uses
62,449 distinct signatures on 232 columns and the Euler relaxation
uses 8,329 on 173 columns. The earlier run before integration gave
62,456 and 8,334 respectively. Both runs give dimension 29 in each
relaxation. Thus even with both switches the maximum here is 31.
The Euler pass finds exactly the ten maxima above. In the
[one additional signature test](#what-one-more-input-can-do) all
60 possibilities are excluded. For each maximum these are connected
quasicomponents, containing $\beta\mathbb N$, $k_1$, open components,
open path components and semilocal simple connectivity.

Dropping the restriction on new inputs, we tested all 2,785 distinct
one-coordinate extensions of the ten cubes. There are 2,665
exclusions and 120 pending children, with 48 distinct first missing
faces. Pseudocompactness is among the twelve surviving additions per
cube. All ten of those branches first need a pseudocompact semiregular
weakly locally simply connected space whose integral homology is
not finitely generated. Even settling every extension here would
leave branches through other 30-cubes.

Add the long ray with two open copies and the chain with limits
to the [147 inputs](covers/doubled45.json). On all 45 coordinates
we obtain 10,996,137,984 profiles. Omitting the two cardinality
coordinates gives 10,845,351,936 profiles, of which 9,896,988,672
already occur by projection. Counting one extra witness for each
remaining coarse profile gives at least
$$
10{,}996{,}137{,}984 + 10{,}845{,}351{,}936 - 9{,}896{,}988{,}672
=11{,}944{,}501{,}248
$$
distinct profiles.

### Growing the 31-dimensional layer

For the missing four-coordinate assignment above, start with the
dyadic telescope. Traverse it by a proper continuous surjection
$q\colon[0,\infty)\to X$. Between successive integer heights take
a Peano curve with the prescribed endpoints. The stage curves fit
together on a locally finite closed cover, and bounded height has
bounded preimage. Use the same construction on the Higman ray.

Adjoin [two open half-lines and two pairs of poles](../../content/families/peano-wings/index.md).
Each half-line specialises to its pole pair and each point over $x$
specialises to $x$. Surjectivity therefore forces every real-valued
continuous function to be constant. Removing the poles leaves a
space that retracts by specialisation onto $X$. Adjoining each cap
in turn adds a contractible open set along a contractible open
half-line. Mayer–Vietoris and van Kampen preserve homology and the
fundamental group. We get failure of finite generation separately for
[homology](../../content/spaces/telescope-wings/index.md) and for
[the fundamental group](../../content/spaces/higman-wings/index.md).

Two other changes use the identity map in place of $q$. Take the
[window cone with wings](../../content/spaces/window-wings/index.md)
for uncountable extent and the
[hedgehog with sheets and wings](../../content/spaces/sheet-wings/index.md)
for failure of weak local compactness. Both spaces are contractible.
The [closed half-plane](../../content/spaces/closed-half-plane/index.md)
changes pseudocompactness itself. This gives the
[32-cube](wings32.json). Its certificate restricts to all 32 immediate
faces. Deleting pseudocompactness recovers each of the previous ten
coordinate sets as the diagonal and sobriety choices vary.

With an empty checkpoint path, run

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 31 --state work/wings.json
uv run pytest -n 0 tests/test_full_cubes.py -k doubled_star
~~~

From 39,865 witnessed pairs, 8,526 exclusions and 125 unresolved
pairs, the layer search visits 7,384 nodes and finds 423 witnessed
31-cubes. Requiring the old marker and each old singleton change to
remain available leaves 68 distinct children after initial exclusions.
Ten are full and 58 wait on nine smaller faces. The ordinary
relaxation (62,629 inputs on 232 columns) and Euler relaxation
(8,386 inputs on 173 columns) both stop at 30. Together with the
two switches this proves optimality for this stock of constructions.

Without restricting the new suppliers, there are 2,775 distinct ways
to add a coordinate to the ten full 32-cubes. We tried both signs of
each switch independently on the constant rows and their single
changes on the other coordinates. Earlier runs above varied only
one coordinate at a time from the two constant rows. The extra tests
rule out adding nontrivial point stabilisers in all ten cases.
For example, the unconditional theory excludes

* collectionwise Hausdorff, countably metacompact, cozero complemented,
  meta-Lindelöf, semilocally contractible, weakly locally compact,
  with an isolated point, together with
* failure of the compact-open group property, the homeomorphism fixed
  point property and nontrivial point stabilisers.

There are 2,715 exclusions. The remaining 60 children wait on 22
distinct faces. Each parent still admits six possibilities for further
investigation, namely asphericity, the H-space property, finitely many
orbits and the abelian, countable and torsion conditions on the
homeomorphism group. No deferrals enter this calculation.

For the joint count, add the five inputs above to the preceding 149
and pseudocompactness to the 45 coordinates. Omit the strict bound
$|X|<2^{\mathfrak c}$ so that we can also use summands whose sign
there is unknown. This gives 18,326,251,264 assignments on 45
coordinates. Omitting $|X|\le\mathfrak c$ as well gives 15,945,627,648
assignments on 44 coordinates, of which 15,912,140,800 occur as
projections of the finer assignments. Thus we have at least
$$
18{,}326{,}251{,}264+15{,}945{,}627{,}648-15{,}912{,}140{,}800
=18{,}359{,}738{,}112
$$
distinct profiles.

### Extending the ten 32-cubes

The first missing face depends on the order in which the deletions are
tried. To see all the small gaps involving one addition, take all the
pending children for that addition and form the union of their faces
containing it, one dimension at a time. Try common faces first. Keep
one list of assignments for each missing face and record how many
children require it. Count supersets still waiting on that face separately.
A new obstruction removes all affected children from subsequent layers.

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 31 --layer-joins --extension-faces 4 \
    --addition finitely-many-orbits --state work/wing-extensions.json
uv run pytest -n 0 tests/test_full_cubes.py -k 'orbit_triples or nested_extension or marked_euler_count'
~~~

The small conflict budget here enables triple propagation. For the
global upper bound of 42 use the separate 96-pattern computation above.

The [orbit condition](../../content/properties/finitely-many-orbits.md)
now works with both switches. Suppose a compact Hausdorff space has
finitely many orbits. In its suspension the two tips and one copy of
the orbit representatives on the equator suffice. Lift a base homeomorphism and reparametrise the
height by a homeomorphism fixing its endpoints. Starting with finite
sets proves the condition for the iterated suspensions used in the
[Euler corrections](../../lean/TopologyByExample/Theorems/MarkedEuler.lean).
This makes the orbit condition a two-sided coordinate on the pool
requiring finitely many clopen subsets in each summand.

Here are four constructions singled out by missing assignments.

* The [84-point order](../../content/spaces/acyclic-higman-order/index.md)
  is acyclic with nonabelian fundamental group. Its
  [star](../../content/operators/point-star.md) is acyclic but its
  fundamental group is not finitely generated. Permuting the copies of
  each marked branch gives finitely many orbits. The star is locally
  finite, hence coherent with continuous compact-open group operations.
* Taking the [private extension](../../content/operators/private-extension.md)
  adds semiregularity and preserves finite orbits and
  [homotopy type](../../content/theorems/private-extension-acyclic.md).
  In the Alexandrov case it also gives a
  [compact-open topological homeomorphism group](../../content/theorems/private-extension-alexandrov-compact-open.md).
  Apply this to the right order topology on the integers or to its open
  extension, according to the sign needed for countable metacompactness.
* The [pinched earring over the circle](../../content/spaces/pinched-circle/index.md)
  is semilocally contractible and has finitely many orbits. The pinch has
  no simply connected neighbourhood. The deformation onto the circle
  gives finitely generated torsion-free integral homology.
* In the [rooted fork](../../content/spaces/rooted-fork/index.md) the
  shared vertices can be permuted arbitrarily. The product with the
  interval still has finitely many orbits and fails coherence.

The enlarged pool gives a [23-cube](orbit-euler23.json) with finite orbits,
compact-open group operations, both local homotopy properties, the
homeomorphism fixed point property and vanishing Euler characteristic
all independent. Over the ten choices of 32 coordinates, the orbit
addition has 37 distinct two-property faces and 655 triples.
All have witnesses. The triple test reconstructs every sum certificate
from just [79 inputs](rows/orbit-triples.json).

Of the 7,405 distinct four-property faces, 7,353 have constructions.
Each remaining face lacks exactly one assignment. Of these 52 gaps,
48 occur on all ten branches and four occur on five branches each.
For example, one missing space has finitely many orbits and continuous
compact-open group operations, lacks isolated points and fails compact
generation. The star of the antipodal sign triples supplies two other
faces requiring pseudocompactness and infinitely generated homology.

The two relaxations now use 65,064 signatures on 232 coordinates and
10,704 on 174 respectively. Each stops at 30 before the switches. The
32-cubes remain optimal in this catalogue. Of their 2,775 one-step
extensions, the theory excludes 2,715. The others wait on 18 distinct
first gaps. All six additions listed above remain under consideration.

We also tested pairs of additions from the 423 witnessed 31-cubes.
For each old change and for the marker, the two new neutral signs must
hold on a **single** available witness. The input for each old change
may be reselected. For pruning only, test every sign pattern on the
two additions and the two switches with the remaining coordinates
neutral. A joint construction still requires both intervening 32-cubes
and all other immediate faces. This test covers only pairs retaining
the old constructions in this sense.

There are 65 distinct joint candidates. The theory excludes 55. The ten
remaining cases replace radiality by pseudoradiality and containing
a copy of $\beta\mathbb N$. Each requires a pseudoradial space containing
such a copy and satisfying $\alpha_4$, since every stronger diagonal
condition used here implies $\alpha_4$. TBE-OP-11337 asks for such a space,
and [one now exists in ZFC](../../lean/TopologyByExample/OpenProblems/Resolved/BetaNatPseudoradial.lean).
The other conditions of these cases remain open.
The [reviewed deferrals](deferred/alpha.json) can put those cases aside
in the working search. They remain possible in the global bound.

### Rebuilding with finitely many orbits

At `13803acbc` the marked sums admit an
[orbit 26-cube](orbit-euler26.json) including both local homotopy
properties. They also admit a [23-cube](orbit-generation23.json)
in which finite generation of the fundamental groups and of integral
homology vary independently.

The [chains of finite spaces](../../content/families/bead-chains/index.md)
supply both kinds of failure. Integer translations leave only finitely
many orbits. A finite list of loops or cycles misses some copy, and the
retraction to that copy detects elements outside the subgroup they
generate. With the opposite four-block order each finite interval
of blocks is aspherical with torsion-free fundamental group. The same
holds on the chain, since a sphere, or a loop together with a contraction
of its power, has compact image. The chain is acyclic. Its product with
an indiscrete pair also removes isolated points. In the other direction,
use copies of the projective plane face space and take the two-pole
extension. This kills the fundamental group but preserves the failure
of finite generation of homology by shifting the positive degrees.

Two smaller inputs are the [Scott space](../../content/spaces/integer-scott/index.md)
for countable metacompactness and the [discrete wings](../../content/spaces/discrete-wings/index.md)
for countable extent. For the H-space addition the last missing triple
needed Euler characteristic zero and failure of weak local simple
connectedness without an H-space structure. Take the
[pinched earring and a figure-eight](../../content/spaces/earring-torus-plus-figure-eight/index.md).
Neither summand admits an H-space structure, and their Euler
characteristics cancel.

Run the extension test for **all** surviving additions together. At each
size count distinct faces containing the added coordinate over the ten
32-cubes. At size four skip the test whenever any triple still lacks
a witness. A gap in the last column therefore has four full triples.

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 31 --layer-joins --extension-faces 4 \
    --state work/wing-faces.state >work/wing-faces.json
~~~

| Addition | Full triples of 655 | Full quadruples | Waiting for triples | Four-property gaps |
| --- | ---: | ---: | ---: | ---: |
| Finitely many orbits | 655 | 7,403 | 0 | 2 |
| H-space | 655 | 6,889 | 0 | 516 |
| Aspherical | 642 | 6,687 | 377 | 341 |
| Countable homeomorphism group | 586 | 4,812 | 1,809 | 784 |
| Torsion homeomorphism group | 557 | 4,552 | 2,310 | 543 |
| Abelian homeomorphism group | 399 | 942 | 4,808 | 1,655 |

Each of the two outstanding orbit assignments occurs in all ten
extensions. One requires torsion-free homology that fails finite
generation, with Euler characteristic zero. The other requires
semilocal contractibility and trivial first homology together with
failure of weak local simple connectedness. Neither missing witness
counts as an obstruction.

To reproduce the restricted maximum, index the same recipes on the
union of the parent coordinates with the new one. Grow from the
required coordinates in the marked Euler pool with finite clopens.
This permits replacing every old summand. Here is the calculation
from the repository root with `uv run python`.

~~~python
import json
import runpy
from pathlib import Path
from topology_by_example.content import load_content
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.cube_recipes import replay_many
from dataclasses import replace
catalogue = runpy.run_path("tools/grow_cubes.py")["catalogue"]
c = load_content(study_manifests=False)
t = extract_theory_cnf(c)
t = replace(t, zfc_clauses=irredundant_prefix(t.zfc_clauses))
orbit = "finitely-many-orbits"
validated = json.loads(Path("work/wing-faces.json").read_text())["layer"]["validated"]
parents = [ps for ps in validated if orbit not in ps]
props = sorted({orbit}.union(*parents))
with OperatorEngine(c, t) as engine:
    w = catalogue(engine, props, {}, [])
    s = next(s for s in w.sums if s.euler and orbit in s.laws and not s.must_change)
    for extra in ([], ["semilocally-contractible", "weakly-locally-simply-connected"],
                  ["finitely-generated-fundamental-group", "finitely-generated-homology"]):
        ties, nodes = s.pool.maxima(required=[orbit, *extra], restarts=4, swaps=12)
        proofs = [s.cube(axes) for axes in ties]
        sizes = {len(ps) for ps in replay_many(engine, proofs)}
        print(len(ties), sizes, nodes)
~~~

The three runs replay 160, 20 and 40 maximum projections respectively,
of dimensions 26, 26 and 23. On the whole vocabulary, the two
relaxations now have 65,620 and 10,883 inputs on 232 and 174
coordinates. Both stop at 30 before switches. The same ten 32-cubes
survive, with 2,715 of their 2,775 single extensions excluded.
The 423 parents of size 31 again give 65 joint candidates under
the retention test, of which the same ten remain undecided.

### Completing the finite-orbit quadruples

The [two-sided circle tower](../../content/spaces/circle-tower/index.md)
realises the first missing assignment. Its integer levels are interchangeable
by translation, and compatible rotations act transitively on each circle.
Each finite chain in singular homology lies below some level. Passing up
one level multiplies the first homology class by two. This gives a
strictly increasing union of infinite cyclic groups, with rational rank
one and Euler characteristic zero.

For the other assignment, [pinch the earring over a loop in a finite
space](../../content/spaces/pinched-finite-order/index.md). The loop is
essential but dies in first homology. It has a representative constant
on the complementary intervals of a finite set of parameters. This
allows reparametrisation on each interval while keeping the finite
space fixed, which gives the required orbit bound.

At `dc45976dd` these two constructions complete **all 7,405** quadruples
containing the orbit property and three coordinates from one of the
ten 32-cubes. The search found a uniform sum construction for 7,393
of them. For the remaining twelve it gave witnesses separately for
all sixteen assignments. The [190 inputs](rows/orbit-quadruples.json)
suffice for the replay in `tests/test_full_cubes.py`.

With every immediate face now available we can test all 60,175
five-property candidates. Initially 540 lacked witnesses, with 596
missing assignments. Of these assignments 332 required uncountable
extent. The [fan with paired tips and two open wings](../../content/spaces/paired-fan-wings/index.md)
has an uncountable closed discrete set of endpoints. Permuting the arms
in all three copies together gives finitely many orbits. The two caps
cover a dense set, and the bands at the endpoints are pairwise disjoint.

At `7992a72f5` the search verifies **59,956** of the five-property
candidates. The remaining 219 lack 266 assignments, of which 150
require failure of countable metacompactness. Reproduce the run
from an empty state with the following command.

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 31 --layer-joins --extension-faces 5 \
    --addition finitely-many-orbits --state work/fan.state >work/wing-faces.json
~~~

In the [restricted search above](#rebuilding-with-finitely-many-orbits),
the three maxima become 27, 27 and 24 with 160, 20 and 40 choices.
For explicit 27- and 24-cubes, add `"countable-extent": "paired-fan-wings"`
to the changes in [the local homotopy cube](orbit-euler26.json) and
[the generation cube](orbit-generation23.json) respectively. Every
previous choice of summand still works.

The wider search now has 65,756 ordinary signatures and 10,928 in the
Euler calculation. Its ten 32-cubes still have 60 surviving single
extensions across six properties. The five-property calculation tests
only the finite-orbit addition. The global interval remains 32 through 42.

### Private leaves and a branched spine

Keeping the orbit coordinate, we can now grow the 27-cube to
[dimension 30](orbit-euler30.json) in three steps.

1. Add semiregularity. Use the [Scott space with private leaves](../../content/spaces/scott-leaves/index.md)
   for the failure of countable metacompactness and the private extension
   of the aspherical Higman chain for the failure of finite generation of
   the fundamental group. In both cases take the product with an
   indiscrete pair to remove the isolated points.
2. Add finite dimension. Start with a convergent sequence, take its
   closed extension, add private leaves and again multiply by the
   indiscrete pair. This is countable-dimensional but fails finite
   dimensionality. The [compact-open group](../../content/theorems/private-extension-compact-open.md)
   and [coherence](../../content/theorems/private-extension-coherent-first-countable.md)
   transfers keep two other coordinates available.
3. Add weak local compactness. The [branched integer spine](../../content/spaces/branched-integer-spine/index.md)
   has no compact neighbourhood at its positive end. Every tail contains
   an infinite closed discrete set of pendant vertices at a single level.
   Translations and permutations of the branches give finitely many
   orbits. Use the same private extension and indiscrete factor.

At `89fb42de8` the [restricted search](#rebuilding-with-finitely-many-orbits)
replays 80 choices in dimension 30, including ten with both local
homotopy properties. Requiring both generation properties instead
gives 40 choices in dimension 25. The integration test checks all ten
local homotopy choices and one of the generation choices.

Repeat the [five-property calculation](#completing-the-finite-orbit-quadruples)
with a fresh state. Of the 60,175 candidates, **60,089** now have witnesses
for every assignment. There are 87 missing assignments among the remaining
86 candidates. Of these, 52 require homology that fails finite generation,
29 require failure of weak local simple connectedness and six require
failure of semilocal contractibility. None of these gaps is a proved
obstruction.

The wider search gives 66,423 ordinary signatures and 11,132 Euler
signatures. It recovers 453 parents of size 31 and the same ten
32-cubes. Of their 2,775 single extensions, 60 remain undecided.
The global interval is still 32 through 42.

The [indiscrete factor transfer](../../content/theorems/product-indiscrete-compact-open.md)
also supplies the compact-open sign for the product of the left ray
topology on the countable ordinals with an indiscrete pair. In the
[147-input calculation](covers/doubled45.json) this brings the number
of 30-cubes to 260. Repeating the two counts with overlap in
`test_doubled_star_refinements_and_maxima` gives 11,960,672,256 profiles
after adding the two rays and 18,377,156,352 after the half-plane and
four wings.

### Two ways to reach 32

Of the 87 missing assignments above, 29 require trivial first homology
and semilocal contractibility together with failure of weak local simple
connectedness. For the [pinched earring over the four-block complex](../../content/spaces/earring-torus/index.md),
choose an essential loop that runs along finitely many edges. Every
homeomorphism preserving the open simplices setwise acts by a change
of parameter along each edge. This allows points to move both on
the complex and within each traversal of an edge. There are
[finitely many orbits](../../content/spaces/earring-torus/finitely-many-orbits.md)
on the resulting space.

At `97aa21731` this fills all 29 assignments. The [30-cube](orbit-euler30.json)
extends to [31](orbit-euler31.json) by adding trivial first homology.
There are ten choices. Exchanging semilocal contractibility for cozero
complementation gives ten more. In either case use the long circle
to change the chosen sign.

To keep both signs we need a cozero complemented space which fails
semilocal contractibility but has simply connected neighbourhoods.
Use the [twin cones](../../content/spaces/twin-cones/index.md).
Local rotations of the disk lift to the split disk by their action on
directions of approach. They suffice, together with ordinary rotations,
to give [finitely many orbits](../../content/spaces/twin-cones/finitely-many-orbits.md).
Use the wedge cylinder for failure of cozero complementation.

At `1849d6dcf` the [restricted search](#rebuilding-with-finitely-many-orbits)
replays ten [32-cubes](orbit-euler32.json) containing both kinds of
31-dimensional parent. Requiring both generation properties gives five
[27-cubes](orbit-generation27.json). The test
`test_private_leaves_and_weak_local_compactness` checks all ten 32-cubes
and both families of 31-dimensional parents. The two ways to reach 32
now differ in just one coordinate per matched pair. The
[original construction](wings32.json) varies finite generation of homology,
and the second varies the orbit property. Neither construction by itself
lets us vary both in dimension 33.

The full search also finds ten choices with limit point compactness
in place of countable extent. Use the paired fan for failure of limit
point compactness and the double-pointed reals for failure of
pseudocompactness. The test checks all ten exchanges. To include them
in the restricted search above, take `parents = validated` to retain the
additional coordinate. The three runs now give 20, 20 and 10 choices
of dimensions 32, 32 and 27.

The wider calculation starts with 66,442 ordinary signatures and 11,145
Euler signatures. It finds 1,097 parents of size 31. Of the 8,305 distinct
extensions of the thirty 32-cubes, 8,175 are excluded. The remaining 130
are unresolved. The [five-property calculation](#completing-the-finite-orbit-quadruples)
now covers 60,123 candidates. The remaining 52 have one missing assignment
each, always requiring finitely many orbits and failure of finite
generation of homology.

Before adding the dyadic chain we measured partial coverage on the union of a matched pair.
On the [33 properties](covers/orbit33.json), each sum coordinate other
than finite generation of homology has a summand changing only that
coordinate. For failure of finite generation we can use the telescope
with wings when the orbit property must fail. With finitely many orbits
we can sometimes use a chain of projective plane orders or a product
using the circle tower. The count at that point was **6,708,789,280**
assignments on the fixed projection. With the additional weak local
simple connectivity signs, replaying the same family without the
dyadic chain gave **6,708,789,312**. Adding the local and separation properties of
the tower raised this to **6,710,099,968**. Knowing that the circle tower
is $T_D$ increases the count to **6,714,425,344**. Each assignment counts
once, even if several constructions work.

To reproduce the 6,714,425,344 assignments, omit the dyadic supplier from a copy of
the current input list.

~~~sh
mkdir -p work
uv run python - <<'PY'
import json
from pathlib import Path

family = json.loads(Path("notes/full-cubes/covers/orbit33.json").read_text())
family["suppliers"].remove("product(private-extension(dyadic-circle-chain),indiscrete-pair)")
Path("work/orbit33-before.json").write_text(json.dumps(family))
PY
uv run python tools/full_cubes.py --count-euler work/orbit33-before.json
~~~

### Joining the two 32-cubes

The [dyadic chain](../../content/spaces/dyadic-circle-chain/index.md)
settles all 52 of those missing assignments with one construction.
Link successive vertex circles along the integers using an open circle
with the identity and squaring as its attaching maps. Each cycle can be
pushed into a single vertex circle. A comparison to the
[circle tower](../../content/spaces/circle-tower/index.md) detects which
cycles bound. Adjoin a pair of poles throughout the chain twice, keeping
the poles fixed in the attaching maps. This gives simple connectedness
and moves the infinitely generated, torsion-free first homology group
to degree three. The Euler characteristic stays zero. Compatible rotations
and translations give finitely many orbits.

For the compact-open group, each individual circle and each singleton
pole has open stabiliser. Any convergent ultrafilter contains one such
piece. Its limit there specialises to every other limit, so we can
[control inverse evaluation](../../content/spaces/dyadic-circle-chain/compact-open-homeo-group.md)
on that piece. The same argument with limits gives coherence and
quasi-sobriety. Adjoin private leaves for semiregularity, then take the
product with an indiscrete pair for collectionwise Hausdorffness and
absence of isolated points. The result changes only finite generation
of homology among the 31 sum coordinates.

Add this one change to the [orbit parent](orbit-euler32.json), keeping
all other suppliers, the marker and both switches. This gives the
[33-cube](orbit-euler33.json). There are five diagonal properties, two
choices of quasi-sobriety or well-filteredness and two choices of
countable extent or limit point compactness. The last exchange uses
the same change of pseudocompactness supplier as in dimension 32.
`test_private_leaves_and_weak_local_compactness` replays all twenty
certificates. Independently, the 37 labelled inputs in the
[combined projection](covers/orbit33.json) now give **8,589,934,592**
assignments. With the current signs the dyadic supplier adds
**1,879,834,624** assignments on this projection.

~~~sh
uv run python tools/full_cubes.py --count-euler notes/full-cubes/covers/orbit33.json
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 32 --layer-joins --state work/dyadic.state >work/dyadic.json
uv run python tools/grow_cubes.py --no-seeds --steps 0 --catalogue-bound \
    --euler-maxima --extend-maxima --extension-faces 4 \
    --state work/dyadic.state >work/dyadic-faces.json
~~~

At `e2a4735a6` the run starts without seed certificates. It constructs
39,865 pairs, excludes 8,526 and leaves 125 unanswered. The ordinary
relaxation has 66,510 signatures on 232 coordinates. The Euler-zero
relaxation has 11,171 on 174. Both stop at 31, giving an upper bound
of 33 for the indexed constructions after switches. The twenty ties
in the Euler-zero relaxation all replay. The global upper bound of
42 uses the separate [necessary row test](#testing-necessary-rows).

Of 5,520 distinct extensions to 34 coordinates, 5,460 are excluded.
All three remaining additions have all 39 pairs witnessed. The smaller
faces involving each addition give the following counts. A quadruple
waits if any triple is still missing.

| Addition | Full triples of 729 | Full quadruples of 8,715 | Waiting | Four-property gaps |
| --- | ---: | ---: | ---: | ---: |
| Aspherical | 715 | 7,924 | 427 | 364 |
| H-space | 729 | 8,156 | 0 | 559 |
| Torsion homeomorphism group | 608 | 5,098 | 3,037 | 580 |

The layer search constructs 684 parents of size 32 in 12,907 nodes.
Among the 140 joint candidates retaining all old changes on a common
choice of suppliers it excludes 120. The remaining twenty replace
radiality by pseudoradiality and containing a copy of $\beta\mathbb N$.
All needed a witness to TBE-OP-11337 in ZFC, which has since been found,
and still need witnesses for their larger assignments. No missing
construction is used for global pruning.

### The H-space extension to 34

All 643 missing assignments on the 559 H-space quadruples required the
negative sign. The old marker, the closed square, would make every sum
an H-space. Use the complex projective plane instead. It has the
homeomorphism fixed point property, has Euler characteristic three and
is neutral for the disjunctive H-space law. The closed square now
supplies the H-space change.

The [Euler correction](../../lean/TopologyByExample/Theorems/MarkedEuler.lean)
works with a marker of any Euler characteristic $m$ provided its total
rational homology is finite dimensional. Start the other summands with
a correction of characteristic $\min(m,0)-1$. If their total is $a$
and we want $z$ overall, take
$$
 b=\max(m,0)+\max(z-m-a-\min(m,0),0)+2.
$$
The final two corrections have characteristics $b$ and $z-m-a-b$.
All three avoid $m$, so cannot be copies of the marker. They also
avoid zero and one. A connected compact CW H-space has Euler
characteristic zero or one, so these corrections preserve the new
coordinate as well.

To keep the other changes separate, take products with the finite
[marked](../../content/spaces/marked-sign-triples/index.md) and
[pointed](../../content/spaces/pointed-sign-triples/index.md) sign spaces.
Neither admits an H-space structure. Both have the homotopy type of
the nonzero sign triples. The [product calculation](../../content/theorems/product-sign-triples-homology.md)
gives two copies of the homology of the first factor, with the second
copy shifted up by two degrees. In particular we can still use the
dyadic circle chain with private leaves. The zero Euler characteristic
is preserved even though the integral homology fails finite generation.
Distinct fibre sizes control the compact-open group. Having one closed
point allows a closed slice to witness uncountable extent. Having none
allows the closed half-plane product to retain limit point compactness.

After reaching 29 with the H-space coordinate, the remaining extensions
were checked in this order.

| Dimension | Added property | First factor | Sign space |
| --- | --- | --- | --- |
| 30 | Countable extent | Paired fan wings | Pointed |
| 31 | Weak Lindelöfness | Doubled star | Marked |
| 32 | Semilocal contractibility | Twin cones | Marked |
| 33 | Meta-Lindelöfness | Double ray | Pointed |
| 34 | Finite generation of homology | Dyadic circle chain with private leaves | Marked |

The [certificate](orbit-h34.json) gives **17,179,869,184** assignments.
The same five diagonal choices, two order choices and two choices of
extent or limit point compactness as for the dyadic parent all replay.
The count is for one cube. The twenty projections can overlap.

~~~sh
uv run python tools/full_cubes.py --replay notes/full-cubes/orbit-h34.json
uv run pytest -n 0 tests/test_full_cubes.py -k 'private_leaves or homology_product_guards'
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 4 \
    --state work/sign.state >work/sign.json
~~~

Starting without seeds gives 39,865 witnessed pairs, 8,526 exclusions
and 125 unresolved pairs. Both relaxations stop at 32 sum coordinates,
with 66,987 signatures on 232 coordinates in the ordinary case and
11,467 on 175 on the Euler-zero face. The twenty maxima on that face
all admit both switches. Thus **34 is optimal in this catalogue**.
The global interval is **34 through 42**, using the earlier
[necessary row test](#testing-necessary-rows) for the upper endpoint.

Of 5,500 distinct extensions of these 34-cubes, 5,460 are excluded.
Both remaining additions have all 40 pairs. Here are the smaller
faces involving each proposed addition, counting shared faces once.

| Addition | Full triples of 768 | Full quadruples of 9,444 | Waiting | Four-property gaps |
| --- | ---: | ---: | ---: | ---: |
| Aspherical | 764 | 8,811 | 146 | 487 |
| Torsion homeomorphism group | 634 | 5,312 | 3,475 | 657 |

The four asphericity gaps require torsion in the fundamental group
together with one of finite covering dimension, finitely generated
homology, torsion-free homology or trivial first homology. On the
other branch even the combination of a torsion homeomorphism group
with failure of both the H-space and diagonal properties needs a
construction. The search at size 33 gives 704 parents. Joining two
additions with common suppliers again leaves 20 of 140 candidates,
each requiring TBE-OP-11337. No witness gap enters the global bound.

### All triples for the asphericity extension

The [cocountable point](../../content/spaces/antipodal-sequences-with-cocountable-point/index.md)
fills the first of the four asphericity gaps. A set covering the new point
leaves a countable closed set in the original normal space. Refine the
cover disjointly there and keep the set containing the new point. This
bounds the covering dimension by one. Paths cannot cross to the new
point. This uses a separate new point, while the earlier solution of
TBE-OP-11398 by Deklan Webster coarsens at an existing point.

For the other three gaps use the
[permutation label space](../../content/spaces/permutation-label-space/index.md).
Sequences with infinitely many labels and infinitely many blanks give
a contractible covering space. The group of countably supported permutations
of the reals acts by simultaneous left multiplication. A transposition gives
an element of order two in the fundamental group. For every finitely
generated subgroup one can put its action in row zero of an array and
act on all positive rows with a commuting copy of the entire group.
Shifting the countably many affected columns conjugates the copy of the
subgroup to its diagonal. The [chain argument](../../content/spaces/permutation-label-space/acyclic.md)
then gives integral acyclicity, supplying all three homology signs together.
The space is also homogeneous, first countable and locally contractible.

The [54 inputs](rows/aspherical-triples.json) suffice for all 6,144
assignments on the 768 triples. The test checks each assignment using
direct witnesses, sums and marked sums. Euler corrections can be used
only when the requested asphericity sign is negative. The same input
can serve many different faces.

On the other branch, the product of the incidence fan with marked sign
triples fails both the H-space and diagonal properties and has torsion
homeomorphism group. To get semiregularity take the private extension.
A power of any homeomorphism fixes the original points, and its square
then fixes every leaf. The original fan embeds, so failure of the five
diagonal properties persists.

Two additional constructions arose from the 33-dimensional layer.
[Finite modifications of ultrafilter labels](../../content/spaces/finite-modifications-of-ultrafilter-labels/index.md)
give a homogeneous space containing a copy of $\beta\mathbb N$ with
no nontrivial convergent sequences. Taking the product of the closed
extension of $\beta\mathbb N$ with marked sign triples yields a locally
connected, weakly locally compact, weakly locally simply connected
space containing that copy, failing pseudoradiality and the H-space
property. Neither result settles TBE-OP-11337.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k '(aspherical_faces_over and triples) or faces_beyond'
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 4 \
    --state work/labels.state >work/labels.json
~~~

With the inputs of 52388c90f the two relaxations have 67,181 and
11,507 signatures. Both still stop at 32 sum coordinates. The same
twenty 34-cubes are witnessed, with 40 remaining direct extensions
of 5,500. Here are the counts after retesting all faces through size
four. Waiting means that a smaller face still needs a construction.

| Addition | Full triples of 768 | Full quadruples of 9,444 | Waiting | Four-property gaps |
| --- | ---: | ---: | ---: | ---: |
| Aspherical | 768 | 8,884 | 0 | 560 |
| Torsion homeomorphism group | 660 | 5,736 | 2,815 | 893 |

Of the 560 asphericity gaps, 378 involve Euler characteristic zero and
206 involve torsion-freeness of the fundamental group. These counts
overlap. A next assignment asks for an aspherical, weakly locally
compact, weakly locally simply connected space with fundamental group
containing torsion. The new examples establish the smaller faces.
The global interval remains **34 through 42**. The independent bound
run with 160 necessary rows and a 1,200,000-conflict budget on the
earlier search state also returned 42, with no deferrals.

### Aspherical Euler corrections

The Euler coordinate accounts for 378 of the 560 missing quadruples.
To keep an aspherical row aspherical, take the Higman complex for a
correction of $+1$. For $-1$ take the order complex of two copies of
the finite model of an aspherical homology three-sphere joined at a
maximal point. The two open pieces have contractible intersection.
The resulting complex is aspherical with two copies of $\mathbb Z$
in degree three and zero homology in all other positive degrees.
Both corrections have trivial first homology, nonabelian fundamental
group and finitely many homeomorphism orbits.

Use a marker of Euler characteristic zero. Neither correction can be
homeomorphic to the marker. Positive multiplicities of both corrections
can give any prescribed integer difference.
The signed construction checks the hypotheses for **both** corrections
on each row. An input must still supply each requested change, even
when a correction could also supply it.

[The 32-cube](aspherical32.json) trades the H-space property, finite
generation of homology and torsion-freeness of the fundamental group
for asphericity in the 34-cube. It uses a private extension of the
four-point Y order times an interval for failure of collectionwise
Hausdorffness. The five diagonal choices, two order choices and two
extent choices give twenty versions.

~~~sh
uv run python tools/full_cubes.py --replay notes/full-cubes/aspherical32.json
uv run pytest -n 0 tests/test_full_cubes.py -k aspherical_euler_corrections
~~~

Use `--marked --euler --signed` for a fresh search with these corrections.
Repeating the growth command above with both correction methods gives
78,519 ordinary signatures and 34,116 signatures on the zero-Euler face.
The catalogue optimum stays at 34. The enumerated layer of 704 parents
uses the suspension corrections alone. The row checks combine methods.
They validate 9,269 of 9,444 asphericity quadruples, with all smaller
faces constructed. Of the remaining 175, 161 involve torsion-freeness
of the fundamental group and 12 involve Euler characteristic zero.
The counts for the torsion homeomorphism group are unchanged.

### Torsion in locally compact aspherical spaces

The next missing assignment after the signed corrections asks for
asphericity, torsion in the fundamental group, weak local compactness
and weak local simple connectedness. A nonempty finite prescription
of labels has a least extension if we allow the prescription itself.
It then defines a compact contractible open set.

* [Partial permutation labels](../../content/spaces/partial-permutation-labels/index.md)
  allow every nonempty support. Copying each label one position to
  the right before erasing it gives a contraction upstairs. The
  quotient is acyclic and sober. The one-coordinate cover witnesses
  failure of countable metacompactness.
* [Partial signs](../../content/spaces/partial-signs/index.md) use
  the two-element group. The quotient is coherent because the
  projection is proper. The fundamental group is finite.
* [Finite permutation labellings](../../content/spaces/finite-permutation-labels/index.md)
  keep only finite nonempty supports. The contraction still works and
  the one-coordinate cover becomes point finite. Each point has
  finite closure. Grouping points by the size of that closure gives
  countably many discrete subspaces.
* [Restriction neighbourhoods](../../content/spaces/dual-permutation-labels/index.md)
  reverse the order on the same finite prescriptions. Now the basic
  neighbourhood is the finite set of nonempty restrictions. Closed
  time intervals for each contribution give continuity of the shift
  in this topology. The quotient is locally finite and coherent.

For the [27-cube](labelled27.json), multiply the first example by
an indiscrete pair. This lets torsion-freeness of the fundamental group
vary alongside asphericity, pseudoradiality, countable tightness and
semilocal contractibility. Either of the last two diagonal properties
and either extent choice work, giving four versions.

For the [28-cube](labelled28.json), take the private extension of
the finite-support example before multiplying by an indiscrete pair.
Countable dimension, countable metacompactness and semiregularity
now vary together. All five diagonal and both extent choices work.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k aspherical_cubes_with_torsion
~~~

At 4ad7a2a27, before adding the private products to the search
inputs, the growth run above finds 78,791 ordinary signatures and
34,310 on the zero-Euler face. The twenty maxima still have 34
coordinates. The asphericity extension has 9,405 of 9,444 quadruples
constructed, up from 9,269. Of the 39 gaps, 30 involve torsion-freeness
of the fundamental group and 22 involve finite covering dimension.

### Asphericity in finite covering dimension

In [eventual permutation labels](../../content/spaces/eventual-permutation-labels/index.md)
any two orbits have a common specialisation obtained from a common
tail. Thus every finite open cover contains the whole space.
[Repeating points](../../content/spaces/repeated-signs/index.md)
of the analogous sign quotient with distinct finite multiplicities
makes the compact-open topology of the homeomorphism group indiscrete.
The [closed discrete extension](../../content/spaces/small-antipodal-extension/index.md)
of the antipodal sequence space gives compactness and covering
dimension at most two while preserving the original path component.
For homogeneity together with local compactness use
[partial signs with the upper topology](../../content/spaces/upper-signs/index.md).

The search with `--extension-faces 4` now validates 9,442 of the 9,444
asphericity quadruples over the twenty full 34-cubes, including every
quadruple involving finite covering dimension. Both outstanding assignments
require an aspherical space with finitely generated fundamental groups and
torsion in at least one of them. One asks for finitely generated total
homology and the other for torsion-free integral homology. These are gaps
in the constructions. They contribute no exclusions to the upper bound.

### All quadruples for the asphericity extension

The [shift label space](../../content/spaces/shift-labels/index.md)
supplies both outstanding assignments. Its fundamental group has three
generators, one of order two. The shift gives infinite cyclic first
homology. The [higher homology vanishes](../../content/spaces/shift-labels/results/homology.md).
Conjugation at a fresh position gives two commuting copies of the
subgroup acting below it, with the diagonal conjugate to the original.
The filling argument uses a stronger induction hypothesis. In each
positive degree, for each stage there is a single later stage in which
all cycles from the given stage bound. This lets the equivariant chain
homotopy use a larger subgroup of relations at each step.

The [184 inputs](rows/aspherical-quadruples.json) suffice to replay all
**9,444 quadruples**, including all **151,104 assignments**. Choose any
three axes from one of the twenty 34-cubes and add asphericity. Count
common faces only once. Each assignment uses a single input or a sum,
with the marked and Euler constructions available. The signed corrections
allow positive asphericity, whereas the suspension corrections require
negative asphericity.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k aspherical_faces_over
~~~

These are projections. To add asphericity to a whole 34-cube one must
still supply compatible values on all its axes at once.

### Five-property faces for asphericity

The first pass found 593 missing assignments on 581 distinct faces.
One recurring requirement was a locally compact aspherical space of
finite covering dimension with torsion in its fundamental group.
Use [blocks of alternating group labels](../../content/spaces/block-alternating-labels/index.md).
A positive label test bounds the level. Each level has an auxiliary
compact topology, and any compact subset upstairs contracts using one
spare position and two extra exceptional pairs. The quotient has
fundamental group $A_5$. Two orbits always specialise to a common
tail, so each finite open cover contains the whole space.

The [partial labellings](../../content/spaces/partial-alternating-labels/index.md)
by the same group supply a different [28-cube](alternating28.json).
Relative to the [earlier 27-cube](labelled27.json), omit torsion-free
homology and add coherence and finite generation of the fundamental
groups. This retains pseudoradiality and semilocal contractibility.
There are four choices from varying the diagonal and extent coordinates.

For assignments requiring failure of the H-space property, use the
[finite order with distinct multiplicities](../../content/spaces/marked-higman-order/index.md)
or the [four-block complex](../../content/spaces/higman-four-block-complex/index.md).
The [projection isomorphism](../../content/theorems/product-of-acyclic-spaces.md)
allows multiplication by these acyclic factors without changing integral
or rational homology. For example, the product of the circle tower and
the complex is aspherical with nonabelian fundamental group, Euler
characteristic zero and torsion-free, infinitely generated homology.

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 5
~~~

The first pass validated **83,495 of 83,700** distinct five-property
faces containing asphericity. Each remaining face lacked one assignment.
Of the 205 gaps, 150 required torsion in a fundamental group.

### Asphericity with infinitely generated homology

The [zigzag of circles](../../content/spaces/zigzag-of-circles/index.md)
retains the homology of the circle tower. Folding a finite stretch to a
single vertex circle also gives asphericity. The zigzag
has a generic point in every irreducible closed set. A private extension
followed by multiplication by the indiscrete pair supplies the change of
finite generation in [a 31-cube](zigzag31.json). Start with the coordinates
of [the aspherical 32-cube](aspherical32.json), delete triviality of first
homology and finite generation of the fundamental group, and add finite
generation of homology. The marker and several summands change as well.
The same five diagonal choices, two order choices and two extent choices
give twenty variants, replayed in `test_aspherical_euler_corrections`.

With this construction, the additional tower signs and the coherence
and quasi-sobriety of the block quotient, the command above validates
**83,555 of 83,700** faces. The 145 remaining assignments include 125
requiring torsion in a fundamental group. The other possible direct
addition, torsion of the homeomorphism
group, still has 108 missing triples. Neither collection of missing
assignments supplies a mathematical obstruction. The optimum for this
sum catalogue remains 34.

### Countable groups on blocks and along a ray

To keep local compactness for the [shift group](../../content/spaces/shift-labels/index.md),
bound the ratios of labels at each level by a finite set. In the
[block construction](../../content/spaces/block-shift-labels/index.md)
prescribing one label now bounds both the level and the entire alphabet.
The quotient is coherent and quasi-sober. For metacompactness one can
instead use [finite domains](../../content/spaces/finite-shift-labels/index.md).
These models and the extra properties of the [upper topology on signs](../../content/spaces/upper-signs/index.md)
reduce the five-property gaps from 145 to 113.

For both requirements at once, place successively larger sets of
finite labellings at the vertices and edges of an incidence ray.
The [shift group](../../content/spaces/stage-shift-labels/index.md)
and [alternating group](../../content/spaces/stage-alternating-labels/index.md)
versions have finite open neighbourhoods and finite point closures.
The first gives torsion in the fundamental group with integral homology
of a circle. The second gives torsion with trivial first homology.
Replaying the five-property search with the ray models validates
**83,607 of 83,700** faces. Of the 93 missing assignments, 74 require
torsion in a fundamental group. All twenty 34-cubes survive. The sum
catalogue still has maximum dimension 34, with 40 direct extensions
left open by the obstruction checks.

* The [29-cube](stage29.json) varies pseudoradiality, semilocal
  contractibility, asphericity, finite generation of the fundamental
  group and torsion freeness of both the fundamental group and homology.
  Choosing either α₃ or α₄, either order property and either extent
  property gives eight variants.
* The [30-cube](stage30.json) uses the shift model with private leaves
  and the zigzag of circles. Both torsion freeness coordinates remain,
  together with asphericity and finite generation of homology. All five
  diagonal choices work here, giving twenty variants.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k aspherical_stage_cubes
~~~

### Making first homology trivial without losing the involution

One missing five-property face asked for asphericity, torsion in a
finitely generated fundamental group, trivial first homology and
torsion-free integral homology. The shift supplies an infinite cyclic
first homology group. Keep its kernel and induce the shift action along
an infinite cyclic subgroup of Higman's group. The restricted direct
product of the kernel copies still admits the conjugations used to fill
cycles, and the quotient now has an acyclic classifying space.
The [split extension proof](../../content/spaces/stage-induced-labels/acyclic.md)
shows that all positive homology vanishes. Conjugating two generators
at a single coset by the four-generator acting group generates the
whole kernel.

Use the [incidence ray](../../content/spaces/stage-induced-labels/index.md)
and [eventual labels](../../content/spaces/eventual-induced-labels/index.md)
for the same group. Both are countable and the latter is homogeneous.
The ray, multiplied by the indiscrete pair, supplies the torsion switch
for the [30-cube](induced30.json). With private leaves first, it does
the same for the [31-cube](induced31.json). Both cubes vary asphericity,
semilocal contractibility, finite generation and torsion freeness of
the fundamental group, trivial first homology and torsion freeness of
homology. The former also varies pseudoradiality and containment of
βℕ. The latter varies radiality and a diagonal property.

The stage replay above checks all four choices of order and extent
in the first family and all twenty choices of diagonal, order and
extent in the second. The families change several coordinates at
once from the preceding examples. Neither extends a full 34-cube.

### Finite dimension and torsion on the five-property faces

The countable homogeneous spaces and the contractions of block
neighbourhoods bring the asphericity search to 83,633 of the 83,700
five-property faces across the twenty extensions. Two more constructions
give 83,650. Each of the remaining fifty lacks just one sign assignment.

* [Bounded ranks](../../content/spaces/ranked-alternating-labels/index.md)
  give eight of the missing assignments. Two interleaved monotone
  sequences of ranks control the changes of label. A finite prescription
  bounds the possible levels, so its open set upstairs is compact.
  Erasing the initial segment and filling in positions successively
  contracts it while preserving all the prescribed entries.
* [Distinct multiplicities](../../content/spaces/numbered-induced-labels/index.md)
  give nine more. Replace each point in the bounded ratio model of
  the induced group by a different number of indistinguishable copies.
  Every homeomorphism then preserves all opens. This makes the
  compact-open topology on the homeomorphism group indiscrete while
  leaving the homotopy type unchanged.

For the other extension, collapsing the chains on the
[rigid bouquet](../../content/spaces/rigid-countable-bouquet/index.md)
gives a homotopy equivalence with the countable bouquet. Its fundamental
group is infinitely generated. The number of validated triples for
torsion of the homeomorphism group rises from 660 to 676 out of 768.
The other 92 lack 98 assignments between them. A missing assignment
leaves the corresponding branch open.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k 'finite_dimensional_aspherical_torsion_faces or rigid_bouquet_fundamental_group'
~~~

### Homogeneous metric quotients and a cocountable point

Twenty-two of these fifty remaining assignments require both torsion in
the fundamental group and finitely many homeomorphism orbits. Use
the [finite step functions](../../content/spaces/step-induced-labels/index.md)
with values in the induced group. Constant left translations give a
covering action. Right translations descend to a transitive action, and
cutting off functions at a moving endpoint contracts the covering space.
The quotient inherits countable dimension from the covering space via
a countable family of charts. This gives fourteen of the twenty-two
assignments, including the three that require countable dimension.

Another eleven assignments require torsion in the fundamental group
together with countable metacompactness and finite covering dimension.
The [cocountable point](../../content/spaces/step-induced-tip/index.md)
brings covering dimension down to at most one while preserving
metacompactness. No path reaches the new point from the original space,
so the singular chain complex splits. This time the zeroth homology
has rank two and all positive homology still vanishes.
To control the compact-open topology, give the new point and the
members of a countable dense subset of the original space
[distinct multiplicities](../../content/spaces/marked-step-induced-tip/index.md).
All other points have just one copy. The restriction of the induced
homeomorphism to the original Hausdorff component is determined on
the dense subset.

The cocountable extension directly supplies four more assignments
and the marked extension supplies one. For the sixth, requiring
Euler characteristic zero, use a marked sum of the cocountable
extension and the [circle product](../../content/spaces/circle-cross-tailed-figure-eight-oscillating-wedge/index.md)
with signed Euler corrections.

The search now validates 83,670 of the 83,700 five-property faces.
The remaining thirty each lack one assignment.
They split into thirteen asking for torsion in the fundamental group,
thirteen excluding H-space structures, and four requiring vanishing
Euler characteristic with failure of finite generation of homology.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k step_function_torsion_faces
~~~

### Varying asphericity and the H-space property together

The thirteen assignments excluding H-space structures can all use
the same nonabelian fundamental group. Reverse the finite Higman
order and give every point two private leaves. This ensures
semiregularity and preserves the homotopy type up to weak equivalence.
Give the 483 points distinct odd multiplicities. Starting at one gives
[one closed point](../../content/spaces/pointed-higman-order/index.md),
which lets us carry a closed discrete subspace across a product.
Starting at three gives
[no closed point](../../content/spaces/odd-higman-order/index.md),
so every product with this factor is limit point compact and
collectionwise Hausdorff. The resulting products bring the number
of witnessed five-property faces to **83,683 of 83,700**. Thirteen
of the outstanding assignments require torsion in the fundamental
group and four require non-finitely generated homology.

The [33-property recipe](aspherical-h33.json) extends the signed
32-cube by using the closed square to switch on the H-space property.
The same five diagonal choices, two order choices and two extent
choices give twenty full 33-cubes. Compared with the twenty 34-cubes,
these vary asphericity in place of the two coordinates for finite
generation of homology and torsion freedom of the fundamental group.

Growing each of these twenty variants from the empty face and testing
its immediate extensions leaves 60 of 5,520 candidates. Each parent
can still add either of the two omitted coordinates or torsion of the
homeomorphism group. For each of the first two additions all 39 pairs,
729 triples and 8,715 four-property faces containing it have witnesses.
Of 74,985 five-property faces, 74,983 have witnesses for finite
generation of homology and 74,972 for torsion freedom of the fundamental
group. The remaining assignments are construction questions.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k aspherical_euler_corrections
~~~

### Finite rational homology without finitely generated integral homology

The [dyadic double](../../content/spaces/dyadic-double/index.md)
supplies the four missing signs involving Euler characteristic zero
and failure of finite generation of homology. Embed the fundamental
group of the two-sided circle tower into Higman's group, using the
successive square roots of one generator. Form the double of the
Higman group along this subgroup. This is still a finitely generated
torsion-free group. Its aspherical space has trivial first homology
and the tower's first homology in degree two. In particular the integral
homology is torsion free, and the Euler characteristic is two.

The signed sum with the three-arc marker and two corrections of
characteristic minus one realises all four assignments at once. To
admit this summand, both growth and independent replay now accept
a direct proof of finite total rational homology. Removing just this
proof prevents the same construction in both checks.

This leaves thirteen missing assignments among the 83,700 five-property
faces obtained by adjoining asphericity to the twenty 34-cubes. For
the other direction, adjoin finite generation of homology to the twenty
33-cubes above. All 74,985 five-property faces containing the added
coordinate now have witnesses. Growing one more layer validates
495,217 of 495,291 six-property faces. The remaining 74 lack one
assignment each. All require asphericity and failure of finite
generation of homology, and 69 also require Euler characteristic zero.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k dyadic_double_signed_corrections
~~~

### Transferring the dyadic group to other spaces

The fundamental group of the double is countable since it is finitely
generated. Use it in three label constructions. Each gives an aspherical
space with the same group, so comparison of marked resolutions preserves
integral homology. Localisation gives the same rational Betti numbers.

The following choices cover the preceding 74 missing assignments,
using the same marker and the signed Euler corrections throughout.
Where two spaces work, the table counts the first one.

| Summand | Assignments |
| --- | ---: |
| [Step functions](../../content/spaces/step-dyadic-labels/index.md) | 52 |
| [Step functions with a cocountable point](../../content/spaces/step-dyadic-tip/index.md) | 5 |
| [Eventually constant labels](../../content/spaces/eventual-dyadic-labels/index.md) | 8 |
| [Blocks with distinct multiplicities](../../content/spaces/numbered-dyadic-labels/index.md) | 8 |
| Private extension of the step functions | 1 |

The extra point contributes one more generator in degree zero. It
raises the Euler characteristic to three without changing positive
homology. The private extension preserves the homotopy type, which
also suffices to transfer finite total rational homology.

All **495,291** six-property faces now have witnesses. Of the
2,615,249 seven-property faces containing finite generation of homology,
those omitting asphericity project from the twenty full 34-cubes.
Of the 428,330 containing both, 206 still lack witnesses, with 207
missing assignments. None of these gaps gives an upper bound.

The [30-cube](dyadic30.json) uses the step quotient to vary finite
generation of homology. It simultaneously varies asphericity, the
H-space property, torsion freeness of homology, trivial first homology,
finite generation and torsion freeness of the fundamental group,
radiality and semilocal contractibility. A [28-cube](dyadic28.json)
retains these choices with pseudoradiality in place of radiality.
Both admit five choices of diagonal property and two of order property.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k 'dyadic_signed_faces or dyadic_cubes'
~~~

### Sequences without paths at an added point

Three five-property faces asked for a finite-dimensional, countably
metacompact, aspherical space with torsion in its fundamental group,
and respectively local connectedness, compact generation and radiality.
The [induced step quotient with one more point](../../content/spaces/step-induced-blocks/index.md)
realises all three at once.

In a second countable metrizable space consider every sequence of
paths with distinct endpoints on each path. Choose one distinct
point per sequence and index by transfinite recursion. Thin each
sequence of chosen points to a convergent subsequence if possible.
The retained ranges and the unused singletons give a partition into
countable blocks whose closures each meet only finitely many blocks.

Allow an open neighbourhood of the extra point to miss a closed
subset of finitely many blocks. A sequence using distinct blocks then
converges to this point. A path approaching it for the first time
would give nonconstant subpaths on intervals tending to that time.
One block meets infinitely many of these subpaths and its closure can
be omitted, a contradiction. This keeps the two path components separate.
The [dyadic version](../../content/spaces/step-dyadic-blocks/index.md)
therefore still has infinitely generated second homology and Euler
characteristic three.

With these extensions the search validates **83,690 of 83,700**
five-property faces adding asphericity. The remaining ten each lack
one assignment. Adding finite generation of homology to the twenty
aspherical 33-cubes leaves 200 seven-property faces with 201 missing
assignments, down by six faces. The verified lower bound remains 34
and the global upper bound remains 42.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k 'path_block_extensions or dyadic_signed_faces'
~~~

### Asphericity with finitely many orbits and fundamental group torsion

The ten remaining five-property assignments all require asphericity
and torsion in a fundamental group. Seven have witnesses from three
constructions.

* In the [private extension of eventual signs](../../content/spaces/eventual-signs-private/index.md)
  finitely many fixed points suffice to preserve a sign prescription.
  Fixing the corresponding isolated leaves is an open condition.
  This gives compact-open group operations with finitely many orbits
  and finite dimension.
* In the [incidence space](../../content/spaces/antipodal-incidence/index.md)
  a pair of markers detects membership in any prescribed open set
  of the original subspace. Every compact set has only finitely many
  other points. The [private extension](../../content/spaces/antipodal-incidence-private/index.md)
  therefore has compact-open group operations and finitely many orbits,
  now together with countable metacompactness, quasi-sobriety and
  well-filteredness.
* The [unordered configuration space](../../content/spaces/hilbert-cube-pairs/index.md)
  of two distinct points of the Hilbert cube is homogeneous, locally
  compact and metrizable. The ordered pairs contract by shifting the
  coordinates, giving a contractible double cover. This provides weak
  local compactness with the same three additional properties.

The three replays with these examples in succession give 83,691, 83,694
and **83,697 of 83,700** five-property faces. The three outstanding
assignments also require finite dimension. One asks for weak local
compactness and finitely many orbits. Two ask for countable
metacompactness, with either semilocal contractibility or weak local
simple connectedness. None gives a proven exclusion.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k 'private_aspherical_homeomorphism_faces or unordered_pairs_locally_compact_faces'
~~~

### Three points at infinity

The [three-point extension](../../content/spaces/hilbert-cube-pairs-three-points/index.md)
settles the weak local compactness assignment. Two points cover the
tails of a height function between them. Each omits arbitrarily high
levels, so paths cannot approach it from the original space. The
third point has cocountable neighbourhoods, which bound the covering
dimension by three. Compactly supported motions extend and are
transitive on the original path component.

The same bottom-up replay now verifies **83,698 of 83,700** faces.
The two countably metacompact assignments remain. The twenty full
34-cubes and their forty pending extensions are unchanged.

### Simply connected neighbourhoods with countable metacompactness

In the [extension indexed by countable subsets](../../content/spaces/hilbert-cube-pairs-countable-subsets/index.md)
every countable open cover has a member containing all the added
points. Each countable collection of pairs lies in a contractible
open chart, obtained by sorting them by one continuous affine function.
The projection to the original space is continuous on maps from
sequential spaces. This suffices for simply connected neighbourhoods,
vanishing higher homotopy groups and injectivity on fundamental groups.

The replay validates **83,699 of 83,700** faces. The one missing
assignment requires semilocal contractibility, countable metacompactness,
finite dimension, asphericity and torsion in a fundamental group.
Contracting each individual sphere gives no contraction of the
neighbourhood as a whole.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k countable_subsets_local_homotopy_faces
~~~

### All five-property faces for asphericity

Extend the double covering to the spaces with points for countable
subsets by taking direct images of the indices. The extended map has
local sections. In its [cone](../../content/spaces/hilbert-cube-pairs-cone/index.md)
each section gives a contraction of a whole neighbourhood in the
ambient space. To move a map from a metrizable space off the apex,
separate the inverse images of the base and apex by a continuous
function. Across an intermediate band use a contraction in the
extended ordered pairs. The deformation preserves values already
in the base, so it gives both vanishing of higher homotopy groups
and injectivity on fundamental groups.

Starting without seeds, the search now validates all **83,700**
five-property faces containing asphericity in the twenty proposed
extensions. The corresponding six-property layer has **569,786 of
570,276** faces validated. All their immediate subfaces pass. The
remaining 490 faces lack 566 assignments, each requiring asphericity
and torsion in a fundamental group. Of these, 460 require finite
dimension and 332 require countable metacompactness, with overlap.
No six-property face was excluded. The global interval remains
**34 through 42**.

~~~sh
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 6 --addition aspherical
~~~

### Further properties of the three extensions

All three extensions of the unordered pairs satisfy $\alpha_1$.
At each point there are countably many sets refining its neighbourhoods
and containing all but finitely many points of each set converging
there. This suffices for the diagonal selection. The extensions are
Baire with countable $\pi$-weight and cardinality at most the continuum.
The extension indexed by countable subsets and the cone are strongly
connected and have infinitely many homeomorphism orbits. In the cone,
thickening simply connected neighbourhoods in the base gives simply
connected neighbourhoods at its points.

Replaying the same search validates **569,820 of 570,276** six-property
faces. The additional proofs supply 47 assignments and complete 34
faces. All 519 outstanding assignments still require asphericity
and torsion in a fundamental group.

### Two obstructions at size six

Both remaining assignments requiring finite dimension, asphericity,
countable metacompactness, meta-Lindelöfness, torsion in a fundamental
group and one of the two local homotopy conditions are impossible.
The proofs for [semilocal contractibility](../../content/theorems/finite-dimension-compact-images-contractions.md)
and [weak local simple connectivity](../../content/theorems/finite-dimension-compact-images-neighbourhoods.md)
use the same [multiplicity bound](../../content/theorems/finite-dimension-compact-images.md).
In dimension at most $d$, over the image of a compact second countable
space we can refine an open neighbourhood assignment to multiplicity
at most $(d+1)(d+2)$. This suffices on every finite family of singular
simplices in the periodic chain comparison.

Each six-property projection now has exactly 63 permitted assignments,
and every proper subset has constructions for all assignments.
All twenty 34-cubes contain the other five coordinates of each
obstruction. The seedless replay excludes **5,480 of 5,500** distinct
one-step extensions. Only a torsion homeomorphism group remains,
with 40 verified pairs, 676 of 768 triples and 5,864 of 9,444
quadruples. The 92 incomplete triples lack 98 assignments.
No incomplete face counts as an exclusion. The separate search
for compatible pairs of additions to the 704 smaller cubes of size
33 still has 20 pending joins out of 140.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k aspherical_six_property_obstructions
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 4 --addition torsion-homeomorphism-group
~~~

### Private leaves and rigid extensions

The first missing triple in the remaining direct extension required
a Baire space with a torsion homeomorphism group and failure of
cozero complementation. Use the private extension of the
[rigid square](../../content/spaces/rigid-square/index.md).
The leaves are isolated and dense, and any homeomorphism fixes the
original square pointwise and can only swap leaves over each point.
Every dense union of cozero sets contains every leaf and hence its
original point. Thus cozero complementation would force
[every cozero set of the square to be closed](../../content/theorems/private-extension-cozero-criterion.md).

The rigid extensions of the
[countable bouquet](../../content/spaces/rigid-countable-bouquet/index.md)
and [integer-punctured plane](../../content/spaces/rigid-punctured-plane/index.md)
also have dense isolated points, and their fundamental groups are
infinitely generated. With the additional properties of these
extensions, the preceding replay validates **707 of 768** triples
and **6,739 of 9,444** quadruples. The remaining 61 triples lack 63
assignments. Of these, 27 require Euler characteristic zero.

### A five-point Euler correction

Let $N$ be the [two-pole extension of three discrete points](../../content/spaces/two-pole-three-point-discrete/index.md).
Each open patch obtained by deleting one pole is contractible.
The patches meet in the three original points, so
[Mayer–Vietoris](../../content/theorems/two-pole-euler-characteristic.md)
gives $\chi(N)=1+1-3=-1$. The space is finite and connected.
Its maximal points form an antichain of size three, and the two
poles are the closed points. An antichain meeting either level lies
entirely in that level.

For a rationally acyclic $X$ with a torsion homeomorphism group,
$X\sqcup N$ has [Euler characteristic zero](../../content/theorems/sum-euler-minus-one.md)
and [a torsion homeomorphism group](../../content/theorems/sum-connected-torsion-homeomorphism-group.md).
The sum rule uses the proved value $-1$ as a side condition. Merely
knowing that the Euler characteristic is nonzero would not suffice.
This leaves the vocabulary of 312 properties unchanged.

Here are six choices of $X$. Each entry lists the third signs used
to fill the 27 gaps above, counting each newly covered assignment once.

| First summand | Third property true | Third properties false |
| --- | --- | --- |
| `open-extension(hg-sum-471a61c5ee)` | H-space | Baire, coherent, compact-open topological homeomorphism group, countable π-character, $k_2$-space, locally connected, radial |
| `closed-extension(hg-sum-0753e9e332)` | | Countably metacompact, finite dimensional, meta-Lindelöf, weakly locally compact, countable extent, limit point compact |
| `opposite-ordinal-product` | | Countable dimensional, density at most the continuum, quasi-sober, well-filtered |
| `chain-hedgehog` | | Pseudocompact |
| `projective-plane-face-order` | | Torsion-free homology |
| `private-extension(rigid-square)` | | Cozero complemented |

This covers **21 of the 27**. Replaying from the empty cube now
validates **728 of 768** triples and **6,745 of 9,444** quadruples.
Of the latter, 1,348 await a smaller face and 1,351 have passed the
face check but still lack witnesses. The [search notes](frontier.md)
record all remaining triple assignments and the commands for replay.

### The chain extension

The rigid extensions of the bouquet and the punctured plane are instances
of one construction, now recorded as the
[chain extension](../../content/operators/chain-extension.md). Attach
$2n+1$ points in a chain at term $n$ of a sequence. The extension is
[rigid](../../content/theorems/chain-extension-rigid.md) if the sequence is
dense in a Hausdorff space, and also if it exhausts a countable $T_0$
space. The sizes are odd because the attachment point may
look like one more point of its chain, so the possible counts for index $n$
are $2n+1$ and $2n+2$.

Collapsing the chains preserves and reflects
[homotopy groups](../../content/theorems/chain-extension-homotopy.md),
[homology](../../content/theorems/chain-extension-homology.md) and
[semilocal contractibility](../../content/theorems/chain-extension-local-homotopy.md).
It also preserves and reflects
[countable metacompactness and pseudocompactness](../../content/theorems/chain-extension-covers.md),
which answers the question about the rigid bouquet. The Hausdorff case
cannot help with cozero complementation when the original space is
connected, perfectly normal and nondegenerate, since a complement of
$X\setminus\{d_0\}$ would isolate $d_0$. The Alexandrov case can.

Write $N$ for the [five-point space](#a-five-point-euler-correction) of
Euler characteristic $-1$. Each row lists assignments completed together
with a torsion homeomorphism group, counting each one once.

| Space | Assignments | Count |
| --- | --- | ---: |
| `chain-extension(real-projective-plane)` | `-torsion-free-fundamental-group` with `-euler-characteristic-zero` | 1 |
| the same plus $N$ | `-torsion-free-fundamental-group` with `+euler-characteristic-zero` | 1 |
| `chain-extension(icosahedral-ray)` | `-torsion-free-fundamental-group` or `-finitely-generated-fundamental-group` with `+trivial-first-homology`; `-torsion-free-fundamental-group` with `+torsion-free-homology`; `-finitely-generated-fundamental-group` with `+finitely-generated-homology` | 4 |
| the same plus $N$ | `-finitely-generated-fundamental-group` with `+euler-characteristic-zero` | 1 |
| `chain-extension(mixed-complex-ray)` plus $N$ | `-finitely-generated-homology` with `+euler-characteristic-zero` | 1 |
| `chain-extension(twin-cones)` | `-semilocally-contractible` with `+finitely-generated-homology` or `+weakly-locally-simply-connected` | 2 |
| the same plus $N$ | `-semilocally-contractible` with `+euler-characteristic-zero` | 1 |
| `chain-extension(earring-torus)` | `-weakly-locally-simply-connected` with `+finitely-generated-homology` or `+semilocally-contractible` | 2 |
| the same plus $N$ | `-weakly-locally-simply-connected` with `+euler-characteristic-zero` | 1 |
| `chain-extension(countable-power-circle)` | `-finitely-generated-fundamental-group` with `+countably-metacompact` or `+pseudocompact` | 2 |
| `chain-extension(aspherical-higman-chain)` | `-finitely-generated-fundamental-group` with `+cozero-complemented` | 1 |
| `private-extension(chain-extension(coded-cylinder-space))` | `-coherent` with `+semiregular` | 1 |

The last row also uses the fact that coherence passes from a
[chain extension](../../content/theorems/chain-extension-coherent.md) and a
[private extension](../../content/theorems/private-extension-coherent-base.md)
to the original space.

This fills **18** of the 42 missing assignments. Replaying from the empty cube
validates **744 of 768** triples and **7,143 of 9,444** quadruples. Of the
remaining quadruples, 1,509 lack witnesses and 792 await a smaller face.
All twenty extensions remain open, so the best cube still has dimension 34.

```sh
uv run pytest -n 0 tests/test_full_cubes.py -k chain_extensions
```

### Stars of chains

Every chain extension of a separable space is separable, so another
construction is needed for a space which is not weakly Lindelöf. For each
$\alpha<\omega_1$ take a chain of order type $\alpha+1$, and put one further
point $r$ above the least point of every chain. The upper sets form the
topology of a [star of chains](../../content/spaces/omega-one-chain-star/index.md).
It is [rigid](../../content/spaces/omega-one-chain-star/rigid.md), because the
chains have different lengths,
[contractible](../../content/spaces/omega-one-chain-star/contractible.md), and
[not weakly Lindelöf](../../content/spaces/omega-one-chain-star/weakly-lindelof.md),
because the longer chains end in isolated points. Using a
[larger ordinal](../../content/spaces/large-chain-star/index.md) gives a space of
size greater than $2^{\mathfrak c}$ and density greater than $\mathfrak c$.

Together with a torsion homeomorphism group these give `-weakly-lindelof` with
`+finitely-generated-homology` and `+pseudocompact`, and with
`+euler-characteristic-zero` after adding the
[five-point space](#a-five-point-euler-correction). These are the
last three missing triples. Together with the
[Higman products](#products-with-a-rigid-higman-order) and the
[finite-subset orders](finite-subset-orders.md), replaying from the empty cube at
`16d67ddf` validates all **768** triples and **8,036 of 9,444** quadruples. All
twenty extensions remain open, so the best cube still has dimension 34.

```sh
uv run pytest -n 0 tests/test_full_cubes.py -k chain_stars
```

### Finite-set orders and trees

Four further spaces and their sums and products address missing quadruples
with finitely many homeomorphism orbits, or with the failure of the weak
Lindelöf property. All four are ordered sets with the topology of the upper
sets.

* The four-level order used for the [large spaces with four
  orbits](finite-subset-orders.md) can be given its upper sets as the topology.
  This works over
  [$\omega_1$](../../content/spaces/finite-subset-upper-sets/index.md) and over
  a [larger ordinal](../../content/spaces/large-finite-subset-upper-sets/index.md).
  The fundamental group is
  [not finitely generated](../../content/spaces/finite-subset-upper-sets/finitely-generated-fundamental-group.md),
  and the space is not weakly Lindelöf, coherent, countably metacompact or
  finite-dimensional.
* The finite subsets of an ordinal form a tree in which the parent of a set is
  found by removing its least element. Make vertices minimal points, put an
  edge above its two ends, and put one private point above each nonempty set.
  This works over
  [$\omega_1$](../../content/spaces/omega-one-finite-set-tree/index.md) and over a
  [larger ordinal](../../content/spaces/large-finite-set-tree/index.md). The space is
  [rigid](../../content/spaces/omega-one-finite-set-tree/rigid.md) by an
  induction on least elements,
  [contractible](../../content/spaces/omega-one-finite-set-tree/contractible.md),
  semiregular, quasi-sober, metacompact and at most one-dimensional, but not
  weakly Lindelöf.

A sum with a space of the kind already in the catalogue keeps the
homeomorphism group torsion and transfers its failing local or global
properties. The recipes were chosen greedily from all sums and products of
one of the four spaces with one of the 559 unconditional spaces having a
torsion homeomorphism group. A second pass over the sums and products of
two of those 559 spaces added ten more recipes.

The replay from the empty cube with these recipes keeps all 768 triples full and
validates **8,336 of 9,444** quadruples, up from 8,036. The number of missing
assignments falls from 2,127 to 1,627. No larger cube is found.

```sh
uv run pytest -n 0 tests/test_full_cubes.py -k finite_set_orders
```

### Patterns on the forced properties

The calculation behind the upper bound of 42 leaves 21 properties that every cube of
that size must contain. Some assignments to three of these had no example. The next
spaces supply seventeen of them that ask for a point fixed only by the
identity or for an abelian homeomorphism group, and three more.

* The [nine-point order](../../content/spaces/rigid-nine-point-order/index.md) $F$ is
  connected and rigid and has Euler characteristic $-1$. For a connected rationally
  acyclic $X$ the sum $X\sqcup F$ has Euler characteristic zero, and its homeomorphism group is
  that of $X$ since $X$ and $F$ are not homeomorphic. Four choices of $X$ give eleven
  assignments: the real-layered space, the sharp layered space, and the open and the closed
  extensions of the rigid tree layer.
* The [plane with blocks](../../content/spaces/paired-plane/index.md) is rigid and not
  cozero complemented, and it is
  [nowhere locally compact](../../content/spaces/paired-plane/nowhere-locally-compact.md).
  This gives five assignments.
* A [closed extension](../../content/theorems/closed-extension-nontrivial-point-stabilizers.md)
  keeps point stabilizers, and it has a cut point if the original space is disconnected.
  Applied to the sum of a point with the
  [affine order](../../content/spaces/affine-order/index.md) or with the
  [right order on the integers](../../content/spaces/right-order-integers/index.md), it gives two.
* The only homeomorphisms of the finite-subset orders are translations, so no
  homeomorphism but the identity fixes a point. This gives two.

For the examples formed from sums, trivial point stabilizers also need a rule for the
stabilizers of a sum with a rigid space. The search does not have this rule here, so the test below
checks only the other signs of those rows.

```sh
uv run pytest -n 0 tests/test_full_cubes.py -k core_patterns
```

### Products with a rigid Higman order

Let $F$ be the [84-point order](../../content/spaces/acyclic-higman-order/index.md)
with Higman's group as its fundamental group. It is path connected, and it is
[rigid](../../content/spaces/acyclic-higman-order/rigid.md) since its points
start different numbers of three-step walks in the comparability relation.
The fundamental group of a path connected H-space is abelian, so $F$ admits
no H-space structure. Neither does $F\times Y$ for any nonempty $Y$, since
an H-space structure on a product [passes to the factors](../../content/theorems/product-h-space.md).

Suppose that $Y$ is also $T_1$. Every continuous map $F\to Y$ is constant.
Hence every homeomorphism of $F\times Y$ has the form $(x,y)\mapsto(x,g(y))$
for a [homeomorphism $g$ of $Y$](../../content/theorems/product-rigid-alexandrov.md).
In particular the homeomorphism group of $F\times Y$ is torsion exactly when
that of $Y$ is. Each of the nine properties below fails in $F\times Y$ if it
fails in $Y$. The cardinality bound passes to subspaces, while
[density](../../content/theorems/product-density-at-most-c-second-factor.md) and
[weak Lindelöfness](../../content/theorems/weakly-lindelof-product-factors.md)
pass to $Y$ by projection. The compact-open condition passes to $Y$ by
[embedding its homeomorphism group](../../content/theorems/product-compact-open-homeo-group-second-factor.md).
The other five properties pass to closed subspaces, and a closed point of $F$
gives a closed copy of $Y$ in the product.

| Factor $Y$ | Properties failing in $F\times Y$ |
| --- | --- |
| [Nonseparable rigid CW complex](../../content/spaces/nonseparable-rigid-cw-complex/index.md) | Cardinality at most $2^{\mathfrak c}$, density at most $\mathfrak c$, weakly Lindelöf, countable extent |
| [Hausdorff torsion space](../../content/spaces/t2-torsion-non-compact-open-space/index.md) | Compact-open topological homeomorphism group |
| [Rigid Dowker space](../../content/spaces/rigid-dowker/index.md) | Countably metacompact |
| [Rigid rational sequence space](../../content/spaces/rigid-rational-sequence-space/index.md) | Meta-Lindelöf |
| [Boolean incidence space](../../content/spaces/incidence-boolean/index.md) | Quasi-sober, well-filtered |

These products fill all nine missing triples with a torsion homeomorphism
group and no H-space structure.

The $T_1$ condition can be weakened by changing the finite factor. If
the classes of topologically indistinguishable points in a finite space have
distinct sizes, its product with any $T_0$ space with a torsion
homeomorphism group [again has a torsion homeomorphism group](../../content/theorems/product-distinct-class-sizes-torsion.md).
The [pointed](../../content/spaces/pointed-higman-order/index.md) and
[closed-point-free](../../content/spaces/odd-higman-order/index.md) versions
of the [four-block order](../../content/spaces/higman-four-block-complex/index.md)
are of this kind. Their fundamental groups are nonabelian, so they also have
no H-space structure.

Replaying from the empty cube at `5e9b8aeae` validates **737 of 768** triples
and **7,220 of 9,444** quadruples. The 31 incomplete triples lack 33
assignments, none of which requires the failure of an H-space structure.
Of the other quadruples, 1,054 await a smaller face and 1,170 have passed
the face check but still lack witnesses. The
[search notes](frontier.md) list the remaining triple assignments.

### Products with a finite three-sphere

Many four-property gaps ask for vanishing Euler characteristic and a torsion
homeomorphism group. A factor with the homology of the three-sphere helps with these. Let $M$ be the
[two-pole extension of the nonzero sign triples](../../content/spaces/two-pole-sign-triples/index.md),
a simply connected order with 28 points. Two successive covers of the sign triples and
one of $M$, all by pairs of contractible open sets, show that $\chi(X\times M)=0$ whenever the total
rational homology of $X$ is [finite-dimensional](../../content/theorems/product-three-sphere-model-euler-characteristic-zero.md).
Here $X$ may be disconnected and of any cardinality. For path connected $X$ of
cardinality at most $2^{\mathfrak c}$, multiplying by $M$ also
[preserves torsion-freeness and finite generation of homology](../../content/theorems/product-three-sphere-model-homology.md).

The two-pole extension is not semiregular and has a homeomorphism swapping
its poles. Adding private leaves and taking distinct odd multiplicities gives
finite semiregular models with [one closed point](../../content/spaces/pointed-three-sphere-model/index.md)
and with [none](../../content/spaces/odd-three-sphere-model/index.md). Since their classes of
topologically indistinguishable points have distinct sizes, the product of either model
with a $T_0$ space with a torsion homeomorphism group
[again has a torsion homeomorphism group](../../content/theorems/product-distinct-class-sizes-torsion.md).

The product rules do not decide whether these products admit an H-space
structure, so the gaps requiring one remain.

The supplier list in `tools/grow_cubes.py` includes 98 recipes, chosen greedily from
these products and from sums, products and extensions of earlier spaces.
At `ed840e63a` the torsion search from the empty cube with them validates all **768** triples and
**8,788 of 9,444** quadruples. The other 656 lack witnesses for 768 assignments.
Before these additions 1,408 quadruples lacked 2,127 assignments.

### Counting the marked sums on 101 properties

The [input list](covers/orbit101.json) specifies the closed square and
545 other recipes, with 99 sum coordinates. The square is a nontrivial
connected rationally acyclic marker, neutral on every coordinate.
Check each recipe from its named inputs and apply the same finiteness,
marker avoidance and sum tests as for the cubes.

~~~sh
uv run python tools/full_cubes.py --count-euler notes/full-cubes/covers/orbit101.json \
    --save work/orbit101.matrix
g++ -O3 -std=c++20 src/topology_by_example/finite_sums.cpp -o work/count-sums
work/count-sums <work/orbit101.matrix
work/count-sums --adaptive <work/orbit101.matrix
~~~

For a prescribed set of changes, each required coordinate needs one
summand witnessing its change, neutral outside that set. Unknown
signs are allowed only inside the change set. The empty set uses the
marker alone before correction. Every resulting assignment admits
the four combinations of the two switches. The Python command includes
the factor of four. The two standalone commands count before the switches.

Requiring all signs on this fixed projection gives 35,447,918,017
assignments before the switches and **141,791,672,068** after them.
The adaptive counter can additionally forget a coordinate while it
is still undecided. For example, if no remaining summand can supply
a change there, dropping it makes summands with unknown sign there
available for other changes. Two different leaves disagree at their
first branching coordinate, which is retained by both. Thus we can
count all leaves, even when different leaves specify different subsets
of the 99 coordinates.

The Rust counter gives 45,774,101,614 leaves, or **183,096,406,456**
profiles. The C++ fallback changes its branching heuristic at 96
remaining terms compared with 24 for Rust. It gives 49,654,848,941
leaves, or **198,619,395,764** profiles. Both agree on the fixed
projection. Without either native counter the portable calculation
uses the fixed projection alone. These are alternative lower bounds
on the same family. The overlap with the wider project count has
not been computed.

At `13803acbc` the same 545 recipes compress to 536 distinct terms.
The additional proved signs give **152,333,235,408** profiles on
the fixed projection (38,083,308,852 before switches). Adaptive
counting gives **196,271,091,732** with Rust and **211,806,777,184**
with C++ (52,951,694,296 before switches in C++). The counts above
describe the earlier inputs at `bf3005a1d`.

At `89fb42de8` there are still 536 terms. The fixed projection gives
39,481,125,034 assignments before the switches, or **157,924,500,136**
afterwards. Adaptive counting gives **204,524,698,212** with Rust and
**218,579,697,904** with C++ (54,644,924,476 before switches in C++).

At `1849d6dcf` the two additional orbit signs leave 535 distinct terms.
The fixed projection gives 39,841,638,986 assignments before switches,
or **159,366,555,944** afterwards. Adaptive counting gives **206,444,245,968**
with Rust and **220,787,991,988** with C++ (55,196,997,997 before switches).

At `e2a4735a6` adding the product built from the dyadic chain gives
536 distinct terms. The fixed projection gives 40,142,877,600 before
switches and **160,571,510,400** afterwards. Adaptive counting gives
**208,407,865,316** with Rust and **223,085,595,216** with C++
(55,771,398,804 before switches). These counts can overlap other
families, so they cannot simply be added to the project total.

With the later results on the strong Choquet property and the
[pointwise weight bound](../../content/theorems/pointwise-function-space-weight-at-most-c.md),
546 inputs give 524 distinct terms. The fixed projection gives 53,737,823,549
assignments before the switches, or **214,951,294,196** afterwards.
Adaptive counting gives **265,956,695,708** with Rust and **281,481,372,496**
with C++ (70,370,343,124 before switches).

Later results, including those on products of [pseudoradial](../../content/theorems/product-pseudoradial-alexandrov.md)
and [weakly first countable](../../content/theorems/product-weakly-first-countable-alexandrov.md) spaces
with Alexandrov spaces, leave 522 distinct terms from the same 546 inputs. The fixed projection
gives 55,753,306,227 assignments before the switches, or **223,013,224,908** afterwards.
Adaptive counting gives **273,489,119,888** with Rust and **288,231,140,068**
with C++ (72,057,785,017 before switches).

The [product rules for $k$-networks](../../content/theorems/product-countable-k-network.md)
settle further signs. The same 546 inputs give 517 terms. The fixed projection gives
56,189,950,219 assignments before the switches, or **224,759,800,876** afterwards.
Adaptive counting in Rust gives **274,400,585,684** including the switches.

### Counting separately by the H-space property

Use the 99 sum coordinates of the previous calculation together with the
H-space coordinate. The marker is the complex projective plane. Pool the
old suppliers and marker, the new cube changes, and products of the old
suppliers with each of the two finite sign spaces. Check every expression
before counting. There are 1,187 distinct input signatures including the
marker eligibility bit. The acyclic factor rules distinguish seven more
signatures than before. After the split and compression the two families
of terms are unchanged.

Keep the H-space coordinate until the first split. On the negative side,
admit only summands known to lack an H-space structure. On the positive
side, include the closed square, which gives exactly this change on all
100 coordinates. Any additional summands may now have either sign or
an unknown sign there. Compress the remaining columns separately in the
two cases. The counts add because every witness on one side differs from
every witness on the other, even after adaptive counting.

~~~sh
uv run python tools/full_cubes.py --count-euler notes/full-cubes/covers/orbit101.json \
    --split-with notes/full-cubes/orbit-h34.json \
    --factor marked-sign-triples --factor pointed-sign-triples --save work/split.matrix
g++ -O3 -std=c++20 src/topology_by_example/finite_sums.cpp -o work/count-sums
work/count-sums <work/split.matrix
work/count-sums --adaptive <work/split.matrix
~~~

| H-space | Terms | Fixed before switches | Adaptive C++ before switches |
| --- | ---: | ---: | ---: |
| No | 283 | 10,248,429,528 | 15,784,073,896 |
| Yes | 602 | 56,633,001,086 | 77,096,896,110 |

Multiplying the sums by four gives **267,525,722,456** on the fixed
projection and **371,523,880,024** adaptively. The Rust adaptive
heuristic gives **341,471,271,516** including switches. These are
alternative bounds. No disjointness from the broader project count
is assumed.

The table describes the inputs before the 84-point Higman order was known to be
[rigid](../../content/spaces/acyclic-higman-order/rigid.md). The additional
signs at `5e9b8aeae` leave 284 terms on the negative side and 603 on the
positive side. The fixed projection then gives 10,299,779,132 and
56,869,759,298 before switches, for a total of **268,678,153,720**.
Adaptive counting in C++ gives 15,872,013,990 and 77,294,239,036, for a total of
**372,665,012,104**. With Rust the adaptive total is 342,618,231,612.

The coarsened sphere theorems (compact-open group operations, finitely many orbits,
local connectedness, pseudoradiality) and the transfers of countable tightness and
$\alpha_1$ to private extensions add one input signature, for 1,188, and leave
298 terms on the negative side and 612 on the positive side. The fixed projection
gives 11,454,467,028 and 57,333,959,728 before switches, for a total of
**275,153,707,024**. Adaptive counting in C++ gives 17,246,960,558 and
77,968,711,901, for a total of **380,862,689,836**. With Rust the adaptive total is
349,603,905,072.

The relations for [linear orders with their upper sets as open sets](../countable-chains/README.md)
settle further signs, for example that the open long ray lacks a compact-open topological
homeomorphism group. One more input signature is distinguished, and a smaller term makes one term on
the negative side redundant. With the other signs settled since, this gave 1,188 inputs,
297 terms on the negative side and 611 on the positive side.

With the strong Choquet results at `9afc2541e`, the 1,188 inputs compress to
303 terms on the negative side and 603 on the positive side. The
[pointwise weight bound](../../content/theorems/pointwise-function-space-weight-at-most-c.md)
settles a further sign for [$C_p([0,\omega_1])$](../../content/spaces/cp-omega-one-plus-one/index.md)
and six suppliers built from it. This replaces three terms on each side
and leaves both term counts unchanged. Replaying the split above gives
the following counts before the two switches.

| H-space | Terms | Fixed | Adaptive C++ |
| --- | ---: | ---: | ---: |
| No | 303 | 21,529,363,334 | 26,807,250,227 |
| Yes | 603 | 71,342,786,799 | 91,226,336,564 |

Including the switches gives **371,488,600,532** for the fixed
projection and **472,134,347,164** for the adaptive C++ calculation.
The Rust adaptive calculation gives **446,902,244,152** including switches.

After the results on products with Alexandrov spaces, the 1,188 inputs compress to 304 terms
on the negative side and 603 on the positive side. The fixed projection gives 23,029,273,848 and
73,838,637,893 before switches, for a total of **387,471,646,964**. Adaptive counting in C++ gives
26,818,187,018 and 93,403,836,080, for a total of **480,888,092,392**. With Rust the adaptive
total is 456,539,148,044.

With the $k$-network rules the split has 1,187 input signatures. There are
305 terms on the negative side and 596 on the positive side. Adaptive counting
in Rust gives **458,231,954,352** including the two switches.

The new quasi-sobriety rule also supplies a negative sign on the product
of the countable Scott lattice with an indiscrete pair. Repeating the
two earlier calculations with overlap in the doubled star test now gives
12,076,670,976 and 18,559,775,488 respectively.

### Replaying the closed extensions

The [sequence properties of closed extensions](../../content/theorems/closed-extension-alpha-1.md)
determine additional signs. In the [40-coordinate projection](covers/twin40.json)
the changes come from the closed extensions of the Franklin compactum
and of the open extension of Arens' space. There are now 1,730,224,128
sets of changes and **6,920,896,512** outputs with both switches.

Replaying the two doubled-star calculations gives the following totals.
The overlap counts the outputs of the finer calculation after forgetting
the extra cardinal bounds. In the second calculation, applying the
[strong Choquet theorem](../../content/theorems/regular-countably-compact-implies-strongly-choquet.md)
to the open extension of Novák's space raises the fine count by 688,128
without changing the overlap.

| Coarse | Fine | Overlap | Combined |
| ---: | ---: | ---: | ---: |
| 12,376,358,912 | 13,976,344,576 | 12,320,079,872 | 14,032,623,616 |
| 19,353,612,288 | 22,350,839,296 | 19,319,696,128 | 22,384,755,456 |

The [cardinality of an open extension](../../content/theorems/open-extension-cardinality-2-to-c.md)
settles the strict bound $|X| < 2^{\mathfrak c}$ for seven more inputs.
With the other signs above this adds 342,347,776 outputs to the first
calculation after subtracting the overlap. The second calculation omits
the strict bound and does not use these signs.

The [101-coordinate calculation](covers/orbit101.json) now compresses
546 inputs to 514 distinct terms. In the split by the H-space property,
the 1,185 inputs give 303 terms on the negative side and 592 on the
positive side.

The [W-space theorem for pointwise function spaces](../../content/theorems/pointwise-function-space-compact-scattered-w.md)
settles the signs of $\alpha_1$ and $\alpha_{1.5}$
for $C_p([0,\omega_1])$ and several spaces built from it. Including
these signs adds 2,342,912 outputs to each combined count above, which become
14,034,966,528 and 22,387,098,368. In the
[101-coordinate calculation](covers/orbit101.json) these two signs
become neutral in three inputs, and the 546 inputs compress to
512 distinct terms. In the split by the H-space property, seven inputs
gain these signs. The 1,185 inputs give 301 terms on the negative side
and 590 on the positive side.

### Further signs of the same summands

The [additional implications](../frontier-mathematics/README.md) give more
information about the summands in the [101-coordinate calculation](covers/orbit101.json).
For example, the homeomorphisms of the [radial interval](../../content/spaces/radial-interval/index.md)
form a [topological group](../../content/properties/compact-open-homeo-group.md) in the
compact-open topology. The [telophase space](../../content/spaces/telophase/index.md)
has [finitely many orbits](../../content/properties/finitely-many-orbits.md).
Both signs also pass to some of the products in the construction. The list of recipes
is unchanged.

The two calculations above give the following lower bounds, including
both switches. The first line of each pair uses the library at
`a3c2594ce1`. The second adds the six rounds of results in this study.
The last column uses the adaptive Rust counter. In the split calculation
the terms are listed in order of negative and positive H-space sign.

| Calculation | Inputs | Terms | Fixed projection | Adaptive |
| --- | ---: | ---: | ---: | ---: |
| Original | 546 | 511 | 231,939,414,580 | 288,721,022,460 |
| With further signs | 546 | 512 | 237,985,690,188 | 294,353,568,808 |
| Split by H-space | 1,178 | 298 and 587 | 404,498,143,484 | 482,070,217,956 |
| Split with further signs | 1,178 | 299 and 588 | 415,363,301,548 | 492,298,293,376 |

### A consistent obstruction found by growing another family

There is another way to get 44 starting sets of 28 coordinates.
From the [window exchanges](#the-30-cube) remove countable extent,
collectionwise Hausdorffness and the choice of covering property.
Add either normality or weak infinite dimensionality, using the
window cone to change that sign. Each of these 28-cubes grows to 29
by adding either meta-Lindelöfness or weak Lindelöfness, with the
long line changing that sign. The replay test checks all 88 results.

To reach 31 by this route we would need all three of collectionwise
Hausdorffness, meta-Lindelöfness and weak Lindelöfness. Trying the
collectionwise Hausdorff coordinate already exposed a missing triple
with normality and weak local compactness. Two of the available
coordinates allow a more specific obstruction. Under
[diamond for stationary systems](../../content/axioms/diamond-for-stationary-systems.md)
we have the [implication](../../content/theorems/diamond-stat-small-cover-collectionwise-hausdorff.md)

$$
\begin{aligned}
&\text{normal, weakly locally compact, meta-Lindelöf, }d(X)\le\mathfrak c\\
&\qquad\Longrightarrow\text{collectionwise Hausdorff}.
\end{aligned}
$$

The point-countable refinement gives a cover of size at most
$\aleph_1$ whose members have closures meeting the given closed discrete
set in at most one point. Compact neighbourhoods allow enlargement of
the points to a discrete family of closed sets of outer character at
most $\aleph_1$. This works without a Hausdorff hypothesis on the
ambient space.

The forbidden assignment uses only five signs. Weak infinite
dimensionality implies normality, so the implication rules out all
44 of the proposed extensions in the ZFC search. It already prevents
adding collectionwise Hausdorffness to the 44 sides with
meta-Lindelöfness. At this checkpoint the unconditional clauses alone
admit the assignment. The obstruction enters the search only under
the indicated consistency assumption.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k 'small_cover_obstruction or window_exchanges'
~~~

### Two D-space faces

The search found two triples with seven witnessed assignments each.
For the first it needed a weakly infinite-dimensional D-space that fails
countable metacompactness. The horizontal layers of the
[marked Balogh space](../../content/spaces/marked-balogh/weakly-infinite-dimensional.md)
are discrete, so the countable cover theorem supplies the dimension
condition. This resolves [TBE-OP-11400](../../data/open-problems/solutions/TBE-OP-11400.yaml).
The second needed a finite-dimensional D-space that fails
meta-Lindelöfness. In [Bing's Example G](../../content/spaces/bing-example-g/index.md)
the principal points form a closed discrete set and all remaining
points are isolated. The principal points together with the points
missed by their assigned neighbourhoods give a closed discrete kernel.
The spike argument from Example H rules out a point-countable refinement
of the cover separating the principal points.

Both triples now grow to dimension 15 in the ordinary expanded pool.
The [first certificate](marked15.json) also uses Example G, so the
two covering properties vary independently there. The
[second certificate](bing15.json) varies finite dimensionality.

~~~sh
uv run python tools/full_cubes.py --grow --expanded --require van-douwen-d-space \
    meta-lindelof weakly-infinite-dimensional countably-metacompact
uv run python tools/full_cubes.py --grow --expanded --require van-douwen-d-space \
    meta-lindelof finite-dimensional
~~~

### Eight choices of a covering or separation property

After 10,000 steps starting without seeds at commit 6c43b231e, 1,110
branches were waiting on eight triples. Each involved the $\aleph$-space
and homeomorphism fixed point properties. The third coordinate ranged
over shrinking, realcompactness, metacompactness, pseudonormality,
normality, normal Hausdorffness and both conventions for perfect normality.

The [incidence chain](../../content/spaces/incidence-chain/scattered.md)
is scattered and $T_1$, hence totally disconnected. This allows it to
change the third coordinate while leaving a nontrivial connected marker
distinguished. The next eight gaps required an $\aleph$-space without
isolated points failing the same respective properties. Use the
[product theorem](../../content/theorems/product-aleph-space.md) with
the real line. Translation in the real coordinate acts without fixed
points on every nonempty clopen part of this product.

In the resulting [9-cube](incidence9.json), the double arrow changes
the $\aleph$-space coordinate, Appert's space supplies isolated points,
and the bucket handle is the marker. The same recipes work for all eight
choices. The test below replays both sizes for each choice.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k incidence_faces
~~~

### Orbits and sizes of homeomorphism groups

The two most frequent missing faces after the small-cover result were
triples with the $\aleph$-space property and finitely many homeomorphism
orbits. The third coordinate was $\alpha_1$ or $\alpha_{1.5}$.
The missing assignment required an $\aleph$-space with infinitely many
orbits failing the indicated diagonal property.

Use a disjoint sum of spaces with finitely many clopen subsets each.
This hypothesis is closed under finite sums. On these inputs the
[orbit law](../../lean/TopologyByExample/Theorems/ProjectionGroups.lean)
and the [three group laws](../../lean/TopologyByExample/Theorems/ProjectionGroupSizes.lean)
are conjunctions. They test finitely many orbits, finiteness of the
homeomorphism group, countability of the group and whether every element
has finite order. Abelian groups still need the separate test that
controls permutations of summands. The repeated product used for the
compact-open law is ineligible here.

For the two triples, start with the circle. The upper-set space of a
rational affine group changes the
$\aleph$-space sign, the countable bouquet of circles changes the
diagonal sign, and the Cayley network for the Boolean sequence group changes the
orbit sign. Testing the new sums against the 10,000-step checkpoint
from 47e88bf3f fills 40 previously missing faces on which 301 branches
were waiting. This count refers to the first outstanding obligation of
each branch. Further extensions can have additional gaps.

With a different choice of summands each triple grows to a
[12-cube](orbits12.json). The countable star changes the diagonal
property, and the same construction works for $\alpha_2,\alpha_3$
and $\alpha_4$. The test replays all five choices, including the
independent homeomorphism fixed point coordinate.

~~~sh
uv run pytest -n 0 tests/test_full_cubes.py -k finite_clopen_orbit
~~~

## Following the missing faces

The positive signs of containing a copy of $\beta\mathbb N$, pseudoradiality
and countable dimensionality were missing together. All three pairs and
the other seven assignments had witnesses. The
[radial layers construction](../../content/spaces/radial-layers/index.md)
embeds any zero-dimensional space in a countable-dimensional pseudoradial
space. Applying it to $\beta\mathbb N$ fills that gap. The construction also
allows $T_0$ and quasi-sobriety. Transport through the closed extension gives
a [19-cube](layers19.json) including local connectedness and these two
separation properties. An additional open extension gives a different
[23-cube](layers23.json) on the original triple. These are alternative
projections, with different sets of coordinates.

```sh
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat pseudoradial countable-dimensional t0 quasi-sober locally-connected
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat pseudoradial countable-dimensional \
    --supplier 'open-extension(closed-extension(radial-layers))'
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat pseudoradial countable-dimensional k2-space quasi-sober \
    --supplier 'open-extension(closed-extension(ordinal-layers))'
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat pseudoradial countable-dimensional k2-space quasi-sober has-isolated-point
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat countable-dimensional pseudoradial quasi-sober k2-space \
              has-isolated-point cardinality-at-most-2-to-c
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat countable-dimensional pseudoradial quasi-sober k2-space \
              has-isolated-point cardinality-at-most-2-to-c compact-open-homeo-group \
    --repeat 'product(discrete-naturals,real-line)'
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat countable-dimensional pseudoradial quasi-sober k2-space \
              has-isolated-point cardinality-at-most-2-to-c coherent
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat countable-dimensional pseudoradial quasi-sober k2-space \
              has-isolated-point cardinality-at-most-2-to-c coherent compact-open-homeo-group \
    --repeat 'product(discrete-naturals,real-line)'
uv run python tools/full_cubes.py --grow --expanded --marked --restarts 8 --swaps 60 \
    --require compact-open-homeo-group --repeat 'product(discrete-naturals,real-line)'
```

In another branch, finitely generated integral homology gives finitely
many path components. In a weakly locally compact para-Lindelöf space,
refine a cover by interiors of compact neighbourhoods to a locally
countable open cover. Each member meets at most countably many other
members, by compactness of its enclosing neighbourhood. Finite chains
from a single member suffice on each path component. This gives a
countable subcover, and enlarging back to the compact neighbourhoods
gives $\sigma$-compactness. The
[Lean results](../../lean/TopologyByExample/Theorems/ParaLindelofComponents.lean)
also give Lindelöfness under strong paracompactness or under core compactness
and para-Lindelöfness. Replacing para-Lindelöfness by meta-Lindelöfness
requires a separate argument.

### Replay after the α-property implications

With the α-property implications combined with the rules at
`dffd78b28e`, the [doubled-star construction](covers/doubled45.json)
still gives 260 maximal sets of 30 coordinates. Adding the double ray
and tail limits gives ten sets of 31. The same ten acquire the
pseudocompactness coordinate in the [wings construction](wings32.json).

| Construction | Coarse outputs | Fine outputs | Overlap | Combined |
|---|---:|---:|---:|---:|
| Double ray and tail limits | 12,735,387,648 | 14,387,548,160 | 12,677,748,736 | 14,445,187,072 |
| With wings | 19,928,610,816 | 23,017,154,048 | 19,894,088,448 | 23,051,676,416 |

The overlap counts distinct projections of the fine outputs onto the
coarse coordinates. In the [101-coordinate calculation](covers/orbit101.json),
the split by the H-space property gives 300 neutral and 588 changed
terms from 1,178 inputs.

On the [37-coordinate projection](covers/window37.json) the 770,654,208
sets of changes give **3,082,616,832** outputs. On the
[38-coordinate projection](covers/tight38.json) there are **4,482,859,008**,
and on the [40-coordinate projection](covers/twin40.json) there are
**7,210,762,240**. The 136 maximal sets of 30 coordinates are still
certified, 68 of them containing countable tightness.

Run
`uv run pytest -n 0 tests/test_full_cubes.py -k 'doubled_star or marked_euler_count or window_exchanges'`
to replay these calculations.

### Replay after the convergent Choquet product theorem

The [countable power](../../content/theorems/countable-power-convergently-strongly-choquet.md)
of the [descending comb](../../content/spaces/descending-comb/index.md) is
[strongly Choquet](../../content/theorems/convergently-strongly-choquet-implies-strongly-choquet.md).
In the [101-coordinate calculation](covers/orbit101.json) this makes the
strong Choquet coordinate neutral. The resulting term also covers the
term for the power of the closed extension, which leaves semiregularity
undetermined. The 546 inputs now give 511 terms. Splitting by the
H-space property gives 299 neutral and 587 changed terms from 1,178
inputs. On the neutral side the same comparison uses products with the
marked sign triples. The command above replays both calculations.

This note was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
