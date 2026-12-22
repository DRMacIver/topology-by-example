---
name: Chain extensions that are not cozero complemented
kind: transfer
operator: chain-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.connected, ~arg1.separable, ~arg1.t1, ~arg1.perfectly-normal, ~result.cozero-complemented]
status: lean
lean: TopologyByExample.ChainExtension.not_cozeroComplemented
lean_proof: >-
  fun h k l m ↦ by let := h; let := k; let := l; let := m; exact TopologyByExample.ChainExtension.not_cozeroComplemented
---
## Statement

Let $X$ be a [connected](../properties/connected.md) [separable](../properties/separable.md)
[perfectly normal](../properties/perfectly-normal.md) [$T_1$](../properties/t1.md) space with at
least two points. Its [chain extension](../operators/chain-extension.md) $C(X)$ is not
[cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $r$ be the collapse. Since $X$ is $T_1$, the set $\{d_0\}$ is closed, so it is
a zero set as $X$ is [perfectly normal](../properties/perfectly-normal.md). Hence
$U=r^{-1}(X\setminus\{d_0\})$ is a cozero set in $C(X)$. Suppose that $V$ is a cozero set disjoint
from $U$ with $U\cup V$ dense. The top $t$ of the chain $C_0$ is isolated and $r(t)=d_0$, so
$t\notin U$ and therefore $t\in V$.

Write $V$ as the complement of the zero set of a continuous $f\colon C(X)\to\mathbb R$. Every
neighbourhood of $d_0$ contains $t$, so $f(d_0)=f(t)\ne 0$ and $d_0\in V$. Since $V$ is disjoint from $U$,
it follows that $V\cap X=\{d_0\}$. This set is open in $X$ as well as closed, which is impossible in a connected
space with another point. $\blacksquare$
