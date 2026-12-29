---
name: Partition topologies from point closures and singleton saturations
kind: general
concerns: {properties: [partition-topology, quasi-regular, r0]}
status: lean
lean: TopologyByExample.PartitionTopologySpace.of_saturations
---
## Statement

Suppose every nonempty open set in $X$ contains the closure of
a singleton. If for each $x\in X$ the intersection $K(x)$ of all
open neighbourhoods of $x$ has nonempty interior, then $X$ has a
[partition topology](../properties/partition-topology.md).

## Proof

Any nonempty open set $W$ contained in $K(x)$ contains $x$.
Indeed, choose $y$ with $\overline{\{y\}}\subseteq W$. Since
$y\in K(x)$, every neighbourhood of $x$ contains $y$. Thus
$x\in\overline{\{y\}}\subseteq W$.

In particular, $x$ lies in the interior of $K(x)$. If $x$ belongs
to the closure of an open set $U$, then
$U\cap\operatorname{int}K(x)$ is nonempty. By the first paragraph
it contains $x$, so $x\in U$. Thus every open set is closed.
$\blacksquare$
