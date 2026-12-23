---
value: true
status: lean
lean: instance
---
## Proof

**The tree.** Start with a product of $C$ and a Cantor set of heights
inside $(-1,1)$. In the coordinates of a parent, avoid the finite union
of its earlier children and the excluded pins, except at the required
pins. This union is compact with nowhere dense vertical sections.
The prescribed pins have distinct longitudes.

To make a child, cover the base by a finite clopen partition with at
most one prescribed longitude per cell. Choose small clopen vertical
cylinders over the cells, including the prescribed points. Refine the
base as necessary so that only rectangles containing a prescribed point
can meet the forbidden set. This is possible by compactness and the empty
interiors of the forbidden sections. Split every cylinder into two
smaller disjoint ones, leaving a gap. At a prescribed point keep one
cylinder around that point and the other away from the forbidden set.
Shrink the base cell around its longitude and cover the rest as before.
Repeat with both meshes tending to zero. The resulting copy of $C\times C$
has nowhere dense sections and meets the forbidden set only at the
prescribed points. Its vertical diameters can be made uniformly small
by the initial choice of rectangles.

For every basic horizontal window also request two children lying on
opposite sides of a common height on a smaller window. Start with two
different points of one fibre and restrict the initial rectangles there
to disjoint height bands, shrinking the window by continuity.

Interleave these countably many finite requests with adding points of
$D$ in every basic open set of $K$ and over every basic interval in
every node. At each step the occupied composants and those of Cantor
endpoints have meagre projection in the strip. Indeed their union is a
meagre $F_\sigma$ containing whole vertical fibres wherever it meets
them, so its projection is meagre by Baire's theorem. Thus we may use
fresh composants throughout. Each request on a finite set of pins is
available as soon as its pins have been added.

**Preparing Cantor sets.** The composant relation is the union of countably
many closed relations $R_n$ with nowhere dense sections. Use the component
relations of the compact complements of the basic open sets of $K$.
For each $d$ build $Q_d$ by successive finite splittings into small closed
neighbourhoods with disjoint interiors and disjoint closures, retaining
$d$ and one point of $D$ in each new cell. Require new points to avoid
successively the closed nowhere dense parts of the root and the occupied
composants, including the saturations of earlier Cantor sets. Once a
part is imposed, confine its intersection with the cells to shrinking
neighbourhoods of the finitely many points already retained. Also avoid
in the square the successive compact parts of the composant relation
off the diagonal. These shrinkings are possible since the retained
points are independent.

For each $n$ and basic open $U$, permanently leave a smaller open set
in $U$ disjoint from $R_n[Q_d]$. At the step in question choose its
closure disjoint from the $R_n$-images of the finitely many retained
points, then shrink the cells by compactness. This makes the saturation
a meagre $F_\sigma$, as required.

**Curves.** Either red pins project densely in every node or there is a
node and an open interval over which every descendant has dense blue
pins. Choose two children separated in height on a smaller interval.
Within each, retain a new pin of the chosen colour over each successive
basic subinterval and exclude the other colour one point at a time.
There are two choices of child at every step. The resulting continuum
many branches have graphs disjoint off $D$. Thus fewer than continuum
many earlier noncore limits cannot block them all.

**Common limits.** After the finite deletion, add to the surviving core
all points of $K$ outside the prepared and endpoint composants, the
composants of earlier limits and category points, and the earlier curves.
This set is connected. To see this, it suffices to meet every closed
connected plane separator of $K$, by the planar separation argument for
[Miller's set](../miller-biconnected-set/biconnected.md). Let $B$ be such a separator missing the surviving core.

A fresh dense connected composant meets $B$. Outside the strip the point
already works. Inside, cut $B$ with a small closed ball about the point.
By boundary bumping the component through the point reaches the sphere.
If vertical it contains an interval, and each curve excludes at most two
points. Otherwise it projects across a nonempty Cantor window since we
avoided endpoints. Select the lowest point of this compact component at
each longitude in the window. Its height is Borel by compact projection.

Discard the meagre projection of the prepared and endpoint composants.
On a dense $G_\delta$ we can make all the countably many bundle membership
tests locally constant, including the test for lying on some infinite
branch. This follows by replacing each Borel set by an open set modulo
a meagre set and discarding the boundaries. The branch code, wherever
defined, is now continuous and unique. If constant on an open patch,
only that graph matters there. On every window where it was used its
intersection with $B$ has nowhere dense projection, since $B$ meets
only finitely many pins. There are countably many windows. Otherwise
equality of defined codes is closed nowhere dense in the square.

In either case we can choose continuum many points in distinct composants
with each earlier curve meeting at most two of them. Indeed, on the
remaining dense $G_\delta$ avoid the closed pieces of the composant
relation on longitudes and, in the second case, equality of codes.
All are nowhere dense in the square. Recursively split open sets in a
compatible complete metric into two smaller ones with disjoint closures,
at level $n$ avoiding the first $n$ relations between distinct cells.
The centres can be chosen simultaneously by density in a finite product.
Shrinking diameters give the desired points. Fewer than continuum many
individual composants and curves cannot exhaust them.

The two colours have closures covering this connected set, so a common
limit exists. For any separation of $M$ the induced colouring on $D$
would contradict its chosen common limit. Hence $M$ is connected.

**Intersection.** Every nondegenerate connected subset is dense in $K$,
since otherwise its closure would lie in one composant. If two such sets
had disjoint traces on $D$, colour the first trace red and the rest blue.
The chosen curve meets $K$ only in the root. The prepared sets meet the
root only in $D$, and category points lie outside it. Noncore limits avoid
all earlier curves, and each curve avoids the noncore limits chosen up to
its stage. So the curve meets $M$ only in $D$, in points of one colour. One
of the two sets would then miss the curve although it meets both sides.
Thus any two such sets meet in $D$. $\blacksquare$
