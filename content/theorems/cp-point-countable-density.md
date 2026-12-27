---
name: 'A point-countable $\pi$-base in $C_p(X)$ gives a density bound'
kind: general
concerns: {properties: [t1, completely-regular]}
status: lean
lean: TopologyByExample.PrueferFunction.domain_le_density
---
## Statement

Let $X$ be an infinite completely regular $T_1$ space.
If $C_p(X)$ admits a
[point-countable $\pi$-base](cp-point-countable-pi-base.md),
then $d(C_p(X))\ge |X|$.

## Proof

Choose a dense set $D$ of size $d(C_p(X))$. Every member of the
$\pi$-base meets $D$ and each point of $D$ belongs to only countably
many members. Thus the $\pi$-base has size at most
$|D|\cdot\aleph_0=d(C_p(X))$. The
[$\pi$-weight](cp-real-weights.md) is $|X|$. $\blacksquare$
