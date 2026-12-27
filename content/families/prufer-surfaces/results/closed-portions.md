---
name: 'Closed portions of the boundary'
order: 3
status: lean
lean: TopologyByExample.Pruefer.isClosed_portion
---
## Statement

If $S\subseteq A$ and $T$ is closed in $\mathbb R$, then
$$
\{[a,s]:a\in S,\ s\in T\}
$$
is closed in $P_A$.

## Proof

In each open chart $\varphi_a$ the preimage is either
$T\times\{0\}$ or empty. The set misses the open upper half-plane,
which completes the open cover by charts. $\blacksquare$
