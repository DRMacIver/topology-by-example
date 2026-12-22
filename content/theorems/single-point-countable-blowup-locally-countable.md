---
name: "Local countability and the countable single-point blow-up"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: locally-countable
status: lean
lean: TopologyByExample.IndiscreteProducts.blowBy_locallyCountable
---
## Statement

A space $X$ is [locally countable](../properties/locally-countable.md) if and only if its [countable single-point blow-up](../operators/single-point-countable-blowup.md) $\hat X$ is.

## Proof

If $X$ is empty, so is $\hat X$ and there is nothing to prove, so suppose that $X$ is nonempty. Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. The preimage under $r$ of a countable set is countable, since only countably many points are added. So a countable neighbourhood of $r(z)$ gives one of $z$. Conversely the trace on $X$ of a countable neighbourhood in $\hat X$ is a countable neighbourhood. $\blacksquare$
