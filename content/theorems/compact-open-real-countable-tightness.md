---
name: 'The compact-open space $C(X,\mathbb R)$ is countably tight exactly when $X$ is $k$-Lindelöf'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, completely-regular]
status: lean
lean: TopologyByExample.BranchHedgehog.countable_tightness_real
---
## Statement

The compact-open topology on the space $C(X,Y)$ of continuous maps has as a
subbase the sets of all $f$ with $f[K]\subseteq U$, for $K\subseteq X$ compact
and $U\subseteq Y$ open.

For a [completely regular](../properties/completely-regular.md) space $X$, the space
$C(X,\mathbb R)$ with this topology has
[countable tightness](../properties/countable-tightness.md) if and only if $X$ is
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Apply the [tightness characterization](compact-open-tightness-characterization.md)
with $\kappa=\aleph_0$ and the path $t\mapsto t$ in
$\mathbb R$. The open ray $(-\infty,1)$ contains its
starting point and misses its endpoint. $\blacksquare$
