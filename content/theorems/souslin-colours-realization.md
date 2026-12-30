---
name: Small second-countable spaces as open images of hereditarily Lindelöf weak P-spaces
kind: general
concerns: {properties: [countable-sets-closed, hereditarily-lindelof, totally-separated, cardinality-aleph-one, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.realization
---
## Statement

Suppose a [normal binary Souslin tree](../axioms/binary-souslin-tree.md)
exists. Every nonempty [second-countable](../properties/second-countable.md)
space $Y$ of size at most $\aleph_1$ is the image, under a continuous
open map, of a [totally separated](../properties/totally-separated.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
$X$ of size $\aleph_1$ in which
[every countable set is closed](../properties/countable-sets-closed.md),
that is, a weak P-space. Moreover, $X$ can be chosen so that each of
its continuous images in a second-countable [$T_0$](../properties/t0.md)
space is a countable union of continuous images of $Y$.

## Proof

Let $T$ be the tree, ordered by extension. It has a node of every
countable height and every level is a countable antichain, so
$|T|=\aleph_1$. Its one-letter extensions give alternative nodes
above any node, and a sequence of limit length is determined by its
proper initial segments, so $T$ satisfies the conditions on the tree
in the [covering theorem](souslin-colours-hereditarily-lindelof.md).
Choose maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all of whose
fibres are unbounded. To do so, partition $\omega_1$ into $\aleph_1$
sets of size $\aleph_1$ and label them by the nodes, or by the
points of $Y$, using every label at least once.

For each node $x$ of height $h(x)$, extend its binary sequence to
$b_x\in 2^{\omega_1}$ by setting $b_x(\xi)=1$ exactly when
$m(\xi)=x$ for $\xi\ge h(x)$. Call such a $\xi$ a *marker* of $x$,
and call $c(h(x))$ the *colour* of $x$. Give $X=T$ the topology
induced by
$$
x\longmapsto (b_x,c(h(x)))\in 2^{\omega_1}\times Y.
$$
Given $x$ and a countable set of other nodes, a marker for $x$
beyond all their heights separates $x$ from them by a clopen
coordinate condition. This proves total separation and closedness
of countable sets.

Every node has extensions of every greater countable length, so by
the choice of $c$ every colour occurs above every node. Around $x$ fix a neighbourhood specified
by finitely many bits and an open colour condition. Extend $x$
so all the specified bits are actual letters below the new height.
For each new bit in increasing order, extend the node to the length
given by its coordinate and then add the required letter.
This gives the cone condition in the [covering
theorem](souslin-colours-hereditarily-lindelof.md). It also shows
the colour projection is open, since every permitted colour
occurs in this neighbourhood. The remaining assertion follows
from the [image decomposition](souslin-colours-countable-images.md). $\blacksquare$
