---
name: Countable image on the points moved by a continuous map
kind: general
concerns: {properties: [rigid, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectiveFree.countable_moved_image
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-marker-control-of-pairs.md)
with second-countable colour space, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
For every $S\subseteq X$ and continuous $f:S\to X$,
the set $f[\{x\in S:f(x)\ne x\}]$ is countable.

## Proof

First fix a coordinate $i$. The complement of the graph of $f$
in $S\times X$ is the restriction of some open $U\subseteq X^2$.
Apply [control of pairs](souslin-marker-control-of-pairs.md)
to the family consisting of $U$ alone at coordinate $i$.
Increase the resulting bound $\beta$ to be above $i$.

Suppose $x,f(x)$ both have height at least $\beta$ but their
codes differ at $i$. Extend $f(x)$ strictly to a node $z$
of the same colour. This is possible since every colour
occurs on arbitrarily high levels. Now $(x,z)\in U$, and the
disagreement persists at $i$. The conclusion for predecessors
gives $(x,f(x))\in U$, a contradiction. Thus on the points
moved at bit $i$ either the argument or its image is a node
below $\beta$. These points have countable image.

The open sets of disagreement at each coordinate cover all
the points moved since the codes are injective. By
[hereditary Lindelöfness](souslin-colours-hereditarily-lindelof.md),
countably many coordinates suffice. Take the union of their
countable image bounds. $\blacksquare$
