---
name: 'Separability and countability'
order: 7
status: lean
lean: TopologyByExample.MooreGraphs.Data.separable_iff
---
## Statement

The space $X(A)$ is separable if and only if $V$ is countable.

## Proof

*Sufficiency.* Countably many labels give only countably many
edges, and the space itself is dense.

*Necessity.* Take a countable dense set $D$. Each $B(x,0)$ meets
$D$. Each point of $D$ belongs to at most two of these stars.
This leaves only countably many possibilities for $x$. $\blacksquare$
