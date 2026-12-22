---
name: Cut points of chain extensions
kind: transfer
operator: chain-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.connected, ~arg1.separable, ~arg1.t1, result.has-cut-point]
status: lean
lean: TopologyByExample.ChainExtension.hasCutPoint
lean_proof: >-
  fun h k l ↦ by let := h; let := k; let := l; exact TopologyByExample.ChainExtension.hasCutPoint
---
## Statement

The [chain extension](../operators/chain-extension.md) $C(X)$ of a nonempty
[connected](../properties/connected.md) [separable](../properties/separable.md)
[$T_1$](../properties/t1.md) space $X$ [has a cut point](../properties/has-cut-point.md).

## Proof

Let $r$ be the collapse and $f\colon C(X)\to\{0,1\}$ a continuous map to the discrete space.
Every open set containing $r(z)$ contains $z$, so $f(z)=f(r(z))$. Since $f$ is constant on $X$,
it is constant on $C(X)$. Thus $C(X)$ is connected.

Now remove $d_0$. The chain $C_0$ is open in $C(X)$. So is the set $C(X)\setminus(C_0\cup\{d_0\})$.
Its trace on $X$ is $X\setminus\{d_0\}$, which is open as $X$ is $T_1$. It contains every other
chain and omits the point $d_0$. These two sets are nonempty and disjoint, and they cover
$C(X)\setminus\{d_0\}$. $\blacksquare$
