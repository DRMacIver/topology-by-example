---
name: Dense vertical sections over a space with Lindelöf Gδ modification give weak Lindelöfness
kind: general
concerns: {properties: [countable-chain-condition, lindelof-gdelta-modification, weakly-lindelof]}
status: lean
lean: TopologyByExample.StarUltrafilters.weak_dense_sections
---
## Statement

Let $K$ have [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md)
and let $Y$ satisfy the
[countable chain condition](../properties/countable-chain-condition.md).
Let $e:X\to K\times Y$ induce the topology of $X$, and suppose that
$\{y:(k,y)\in e(X)\}$ is dense in $Y$ for every $k\in K$. Then $X$ is
[weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

For each $x\in X$ choose a rectangle $U_x\times V_x$ around $e(x)$
whose inverse image lies inside one member of the given open cover.

Fix $k\in K$. The $V_x$ with $k\in U_x$ have dense union in $Y$
because they cover the section there. Their union is an open subspace
of a space with the countable chain condition. It therefore has the
countable chain condition and is
[weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md). Choose countably
many of these $V_x$ whose union is still dense in $Y$.
The same selection works throughout the intersection of the
corresponding $U_x$, a $G_\delta$ containing $k$.

Choose countably many such intersections covering $K$. The resulting
countably many rectangles have dense vertical sections at every
$k$. Their inverse images have dense union in $X$. Indeed, given
an open box meeting the range at $(k,y)$, its section at $k$ meets
one of the selected rectangles in a nonempty open set. The section
of the range is dense there too, giving the required point of $X$.
The associated cover members suffice. $\blacksquare$

In particular this applies to every subspace $X\subseteq K\times Y$ whose
vertical sections $\{y:(k,y)\in X\}$ are all dense in $Y$.
