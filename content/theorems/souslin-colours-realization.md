---
name: Small second-countable spaces as open images of hereditarily Lindelöf weak P-spaces
kind: general
concerns: {properties: [countable-sets-closed, hereditarily-lindelof, totally-separated, cardinality-aleph-one, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.realization
---
## Statement

Suppose a [normal binary Souslin tree](../axioms/binary-souslin-tree.md)
exists. Every nonempty second-countable space $Y$ of size at most
$\aleph_1$ is a continuous open image of a totally separated
hereditarily Lindelöf [weak P-space](../properties/countable-sets-closed.md)
$X$ of size $\aleph_1$. Every continuous image of $X$ in a
second-countable $T_0$ space is a countable union of continuous
images of $Y$.

## Proof

Let $T$ be the tree. Every level is a countable antichain, so
$|T|=\aleph_1$. Choose maps $m:\omega_1\to T$ and
$c:\omega_1\to Y$ whose fibres are unbounded. This is possible
by partitioning $\omega_1$ into $\aleph_1$ sets of size $\aleph_1$.

For each node $x$ of height $h(x)$, extend its binary sequence to
$b_x\in 2^{\omega_1}$ by setting $b_x(\xi)=1$ exactly when
$m(\xi)=x$ for $\xi\ge h(x)$. Give $X=T$ the topology induced by
$$
x\longmapsto (b_x,c(h(x)))\in 2^{\omega_1}\times Y.
$$
Given $x$ and a countable set of other nodes, a marker for $x$
beyond all their heights separates $x$ from them by a clopen
coordinate condition. This proves total separation and closedness
of countable sets.

Every colour occurs above every node by normality of the tree
and the choice of $c$. Around $x$ fix a neighbourhood specified
by finitely many bits and an open colour condition. Extend $x$
so all the specified bits are actual letters below the new height.
For each new bit in increasing order use normality to reach its
coordinate and then take the appropriate immediate successor.
This gives the cone condition in the [covering
theorem](souslin-colours-hereditarily-lindelof.md). It also shows
the colour projection is open, since every permitted colour
occurs in this neighbourhood. The remaining assertion follows
from the [image decomposition](souslin-colours-countable-images.md). $\blacksquare$
