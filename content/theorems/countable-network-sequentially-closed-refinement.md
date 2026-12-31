---
name: 'A countable network for sequentially open sets'
kind: general
concerns:
  properties: [countable-network, sequential]
status: lean
lean: TopologyByExample.SequentialNetwork.refinement
---
## Statement

Let $X$ have a [countable network](../properties/countable-network.md).
There is a countable family refining all complements of
[sequentially closed](../properties/sequential.md) sets pointwise.

## Proof

Close a countable network under finite intersections. For a
sequentially closed set $F$ and $x\notin F$, list the network
members containing $x$ as $N_0,N_1,\ldots$, allowing repetitions.
If each $N_0\cap\cdots\cap N_n$ meets $F$, choose a point
$x_n$ in the intersection with $F$. Every open neighbourhood of $x$
contains one of the $N_i$, so $x_n\to x$. This contradicts
sequential closedness. Thus some finite intersection contains
$x$ and misses $F$. $\blacksquare$
