---
name: 'Contracting a nonempty open set'
order: 28
status: lean
lean: TopologyByExample.RayPowers.contractible_open
---
## Statement

Every nonempty open subspace of $X$ is
[contractible](../../../properties/contractible.md).

## Proof

Fix $a$ in the open set $U$. Put $r(x)_i=\max(x_i,a_i)$.
Each coordinate map is continuous because taking a maximum with a
constant is monotone on the [closed-ray space](../../closed-ray-topologies/index.md).
Since $r(x)\ge x$, it stays in $U$ by [specialisation](specialisation.md).

Define $H(x,0)=x$, $H(x,t)=r(x)$ for $0<t<1$ and $H(x,1)=a$.
For any relatively open $V\subseteq U$, its preimage under $H$ is
the union of $V\times[0,1)$ and $r^{-1}(V)\times(0,1)$, together
with $U\times(0,1]$ if $a\in V$. This is because $r(x)$ dominates
both $x$ and $a$. These sets are open in $U\times[0,1]$, giving
the contraction. $\blacksquare$
