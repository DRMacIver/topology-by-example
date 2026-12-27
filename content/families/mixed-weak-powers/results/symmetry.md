---
name: 'Transposing any two points'
order: 7
status: lean
lean: TopologyByExample.WeakProduct.Switch.bihomogeneous_iff
---
## Statement

The space $M(G,I,L)$ is [bihomogeneous](../../../properties/bihomogeneous.md)
if and only if $L$ is infinite.

## Proof

*Transpositions for infinite $L$.* For $x,y$ put
$J=L\cup S(x)\cup S(y)$. Splitting the coordinates between
$J$ and its complement gives a homeomorphism to the product of
the corresponding weak powers. Restriction and recombination are
continuous coordinatewise, and the union of two finite supports
is finite.

Since $|J|=|L|$, the [group criterion](group.md) gives a compatible
group structure on the first factor. In that group, the map
$z\mapsto u z^{-1} v$ interchanges the restrictions $u,v$ of
$x,y$. It is a homeomorphism. The restrictions to the second
factor coincide, so taking the identity there completes the
transposition.

*Obstruction for finite $L$.* The all-$\star$ tuple has a
singleton [component](components.md), whereas any point with
an active coordinate belongs to a component containing a copy
of $G$. A homeomorphism cannot interchange the two. $\blacksquare$
