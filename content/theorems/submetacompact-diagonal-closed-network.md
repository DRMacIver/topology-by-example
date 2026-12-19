---
name: Closed network layers from finite stars and a $G_\delta$ diagonal
kind: general
concerns:
  properties: [submetacompact, weakly-locally-compact, gdelta-diagonal, sigma-locally-finite-network]
status: lean
lean: TopologyByExample.GDeltaSpace.closed_network_of_submeta_diagonal
---
## Statement

Suppose $X$ is [submetacompact](../properties/submetacompact.md),
is [weakly locally compact](../properties/weakly-locally-compact.md)
and has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Then $X$ has a network of closed sets that is the union of countably
many locally finite families.

## Proof

Refine the cover by interiors of compact neighbourhoods by a sequence
of open covers as in submetacompactness. Fix one cover $\mathcal V$
of the sequence. Write $s(x)$ for the members containing $x$, and
let $P$ consist of the points where $s(x)$ is finite. For each
$s=s(x)$ with $x\in P$ form
$$C_s=X\setminus\bigcup(\mathcal V\setminus s).$$
This closed set contains $x$ and lies in $\bigcup s$, hence in a
finite union of compact sets. Thus $C_s$ is compact.

Each $V\in\mathcal V$ meets only countably many $C_s$. Indeed,
$V\cap P$ inherits a [countable network](compact-subspace-diagonal-network.md)
from a compact superset of $V$, so it is separable. Only countably
many cover members meet $V\cap P$, by looking at the finite stars
of a countable dense subset. If $V$ meets $C_s$, then $V\in s$,
so all members of $s$ meet $V\cap P$ at a point realising $s$.
There are only countably many finite subsets of this countable family.

On each $C_s$ take a countable closed network, using finite
intersections of [separating closed sets](lindelof-diagonal-closed-separation.md)
as in the [compact case](sigma-relative-diagonal-countable-network.md).
Its members are closed in $X$. Together these networks are locally
countable. Combining the families for all covers will give a network,
since each point belongs to $P$ for some cover.

To split one locally countable family $(K_i)$ into locally finite
layers, take a sequence of refining open covers witnessing
submetacompactness for a cover by open sets meeting only countably
many $K_i$. For each refining member separately, number the indices
it meets injectively by natural numbers. At a fixed stage and bound
$m$, remove from each $K_i$ all open members at that stage assigning
$i$ a number greater than $m$. The remaining sets are closed and
locally finite, since each refining member meets at most $m+1$ of
them. Each $x\in K_i$ survives at some stage and bound, by taking
a stage of finite order at $x$ and bounding the finitely many
numbers assigned to $i$ there. The pieces therefore still form a
network when combined over all covers, stages and bounds. $\blacksquare$
