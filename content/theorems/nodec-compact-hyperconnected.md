---
name: Open hyperconnected neighbourhoods in a nodec space
kind: general
concerns:
  properties: [nodec, hyperconnected, compact]
status: lean
lean: TopologyByExample.NodecSpace.finite_outside_part
---
## Statement

In a [nodec](../properties/nodec.md) space $X$, all but finitely
many points of each [compact](../properties/compact.md) subset have
a [hyperconnected](../properties/hyperconnected.md) open neighbourhood
in $X$.

## Proof

Write $O$ for the union of all hyperconnected open sets.
Every $x\notin O$ has nowhere dense singleton. Indeed,
$\overline{\{x\}}$ is hyperconnected, and if its interior were
nonempty, that interior would be hyperconnected and contain $x$.
Thus every such $x$ is closed.

Suppose $K$ is compact and $K\setminus O$ infinite.
By the [$T_1$ case of the Ginsburg–Sands theorem](ginsburg-sands-toronto.md),
$K\setminus O$ contains an infinite set $D$ whose relative
topology is either discrete or cofinite.

In both cases $D$ is nowhere dense. Otherwise take
$x\in D\cap\operatorname{int}\overline D$.
In the discrete case, intersect this interior with an open set
isolating $x$ in $D$. The result is an open neighbourhood of
$x$ contained in $\overline{\{x\}}$, a contradiction.
In the cofinite case $D$ is
[hyperconnected](has-cofinite-topology-not-finite-implies-hyperconnected.md),
so its closure and the interior of its closure are hyperconnected,
putting $x$ in $O$.

Now $D$ is closed and [discrete](nodec-iff-nowhere-dense-discrete.md)
in the compact set $K$, contradicting its infinitude. $\blacksquare$
