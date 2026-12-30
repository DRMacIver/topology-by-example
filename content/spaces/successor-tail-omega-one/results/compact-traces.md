---
name: 'The compact sets are the compact sets of the order topology, and the two topologies agree on them'
status: lean
lean: TopologyByExample.OmegaOneEventualSuccessors.compact_traces
order: 1
---
## Statement

Let $X$ be the set $\omega_1$ with the [successor-tail topology](../index.md).
A subset $K$ of $X$ is [compact](../../../properties/compact.md) if and only
if it is compact in the order topology on $\omega_1$. Every such set is
bounded, and the two topologies induce the same topology on it.

## Proof

Let $S$ be the set of successor ordinals.
The identity from the order topology to $X$ is continuous. On each interval
$[0,\gamma]$ it is a homeomorphism onto a closed subspace. Indeed, given an
order-open set $V$, the open set $V\cup(\gamma,\omega_1)$ in $X$ has the same
trace on the interval, and the ray $(\gamma,\omega_1)$ itself is open.

Suppose $K$ is compact in $X$. The increasing open cover
$S\cup[0,\alpha)$, for $\alpha<\omega_1$, shows that all members of
$K\setminus S$ are below some $\beta$. If $K$ were unbounded we could
choose a strictly increasing sequence $(s_n)$ in $K$ above $\beta$.
Its supremum $\lambda$ is a countable limit ordinal and lies outside $K$.

In the order topology the sequence and its limit form a closed set.
Its complement contains everything above $\lambda$, so is open in $X$.
Together with the open sets $\{s_n\}\cup(\lambda,\omega_1)$ it covers
$K$, with no finite subcover. Hence $K$ is bounded and the two topologies
agree on it. In particular $K$ is compact in the order topology. The converse
follows from the continuity of the identity. $\blacksquare$
