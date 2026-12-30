---
name: Weak Lindelöfness from dense vertical sections
kind: general
concerns: {properties: [countable-chain-condition, lindelof-gdelta-modification, weakly-lindelof]}
status: lean
lean: TopologyByExample.StarUltrafilters.weak_dense_sections
---
## Statement

Suppose the $G_\delta$ modification of $K$ is Lindelöf and $Y$
satisfies the countable chain condition. If $X\subseteq K\times Y$
has a dense section $\{y:(k,y)\in X\}$ for each $k\in K$, then $X$
is weakly Lindelöf.

More generally, it suffices to have a map $e:X\to K\times Y$
inducing the topology of $X$ whose range has dense sections.

## Proof

For each $x\in X$ choose a rectangle $U_x\times V_x$ around $e(x)$
whose inverse image lies inside one member of the given open cover.

Fix $k\in K$. The $V_x$ with $k\in U_x$ have dense union in $Y$
because they cover the section there. Their union is an open subspace
of a space with the countable chain condition. It therefore has the
countable chain condition and is weakly Lindelöf. Choose countably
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
