---
name: Detecting the fixed-point property and vanishing Euler characteristic in a finite cover of an H-space
kind: general
concerns: {properties: [cw-complex, compact, connected, h-space, euler-characteristic-zero, path-connected, fixed-point-property]}
status: lean
lean: TopologyByExample.CWComplexes.hSpace_cover
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) admitting an
[H-space structure](../properties/h-space.md). Suppose that $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
and the [fixed-point property](../properties/fixed-point-property.md).
In any finite closed cover of $X$ by nonempty
[path connected](../properties/path-connected.md) CW-complexes
with pairwise finite intersections, some member has both Euler
characteristic zero and the fixed-point property.

## Proof

Repeatedly unite two intersecting members. As long as no member
covers $X$, connectedness supplies such a pair. Each union is
closed and path connected, and meets each remaining member in a
finite set. This gives a sequence of unions ending in $X$.

Now work backwards. Each point of $X$ has an
[open neighbourhood contracting to it relative to that point](compact-cw-pointed-neighbourhood.md).
Suppose a union $Y=A\cup B$ has such neighbourhoods, an H-space
structure and the fixed-point property. The
[finite intersection](fixed-point-property-finite-intersection.md)
$A\cap B$ consists of a single point $p$. The retraction $r$ onto $A$
collapsing $B$ to $p$ gives $A$ the fixed-point property. Indeed,
compose a self-map of $A$ with $r$ to get a self-map of $Y$ whose
fixed points all belong to $A$.

For $a\in A$, take a neighbourhood $U$ in $Y$ contracting to $a$
while fixing $a$. If $U$ meets $B$ it contains $p$, since it is
connected. Thus $r(U)\subseteq U\cap A$, and the contraction
restricted to $U\cap A$ and followed by $r$ is a pointed contraction
there. The same reasoning applies to $B$. The
[argument transferring an H-space structure to a summand](h-space-wedge-summands.md)
uses only these pointed neighbourhoods, compactness, the Hausdorff
property and path connectedness. It applies even when an intermediate
union has no specified CW structure.

If none of the original members had both stated properties, every
original member reached by this splitting would have nonzero Euler characteristic.
Each such member would be
[contractible](cw-compact-connected-h-space-not-contractible-implies-euler-zero.md),
hence have Euler characteristic one. Work forwards again. The
[Mayer–Vietoris calculation for a wedge](compact-cw-wedge-euler.md)
uses the pointed neighbourhoods and gives finite total rational homology
and $\chi(Y)=\chi(A)+\chi(B)-1$. This gives $\chi(X)=1$, a contradiction.
$\blacksquare$
