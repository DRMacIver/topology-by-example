---
name: 'Countable $k$-networks after adding a countable cofinite layer'
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: countable-k-network
status: lean
lean: TopologyByExample.CofiniteLayer.countableKNetwork_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ has a [countable $k$-network](../properties/countable-k-network.md)
if and only if $X$ does.

## Proof

To a countable $k$-network in $X$ add all cofinite subsets of the
new layer $D$. There are only countably many, since the finite
subsets of a countable set form a countable family.

Let $K$ be compact in the extension and contained in a nonempty open
set $U$. Since $X$ is closed, $K\cap X$ is compact. Cover it by
finitely many members of the original network contained in $U\cap X$.
The single added member $U\cap D$ covers the rest of $K$.

Conversely, intersect a countable $k$-network in the extension with $X$.
A compact set in $X$ remains compact in the extension, and each open
set $V$ in $X$ is the trace of the open set $V\cup D$. A finite cover
inside $V\cup D$ thus restricts to one inside $V$. $\blacksquare$
