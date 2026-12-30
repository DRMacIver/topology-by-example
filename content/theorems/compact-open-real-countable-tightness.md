---
name: 'Countable tightness of compact-open real-valued maps'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, completely-regular]
status: lean
lean: TopologyByExample.BranchHedgehog.countable_tightness_real
---
## Statement

For a [completely regular](../properties/completely-regular.md)
space $X$, the compact-open function space $C(X,\mathbb R)$
has [countable tightness](../properties/countable-tightness.md)
if and only if $X$ is [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Apply the [tightness characterization](compact-open-tightness-characterization.md)
with $\kappa=\aleph_0$ and the path $t\mapsto t$ in
$\mathbb R$. The open ray $(-\infty,1)$ contains its
starting point and misses its endpoint. $\blacksquare$
