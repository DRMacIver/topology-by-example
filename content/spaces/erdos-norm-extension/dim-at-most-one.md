---
value: true
status: lean
lean: TopologyByExample.ErdosNormExtension.dimAtMostOneSpace
---

$Y \setminus \{p\}$ is homeomorphic to $E_d$, which is a subspace of
[Erdős space](../erdos-space/index.md). Erdős space has
[small inductive dimension one](../erdos-space/results/dimension-one.md), so
$E_d$ has small inductive dimension at most one, and therefore it is the union of
two zero-dimensional subspaces $A$ and $B$. The set $A \cup \{p\}$ is still
zero-dimensional, being a countable union of closed zero-dimensional subsets of
itself: for a metric $d$ on $Y$, these are $\{p\}$ and the sets
$\{a \in A : d(a, p) \ge 1/m\}$, $m \ge 1$. So $Y = (A \cup \{p\}) \cup B$ is a union of two zero-dimensional
subspaces, and a separable metrizable space with this property has
[covering dimension at most one](../../properties/dim-at-most-one.md).
$\blacksquare$
