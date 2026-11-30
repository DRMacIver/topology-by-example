---
name: A metrizable space that is the union of two completely metrizable subspaces is completely metrizable
kind: general
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_of_union_eq_univ
concerns:
  properties: [completely-metrizable, metrizable]
---
## Statement

Let $X$ be a [metrizable](../properties/metrizable.md) space and let $A, B \subseteq X$ with
$A \cup B = X$, each [completely metrizable](../properties/completely-metrizable.md) in the
subspace topology. Then $X$ is completely metrizable.

## Proof

Fix a metric $d$ on $X$ inducing its topology, and let $\hat{X}$ be the completion of the metric
space $(X, d)$: a complete metric space containing $X$ isometrically, hence as a subspace. The
sets $A$ and $B$ are completely metrizable subspaces of the metrizable space $\hat{X}$, so both
are $G_\delta$ sets in $\hat{X}$, by the theorem that
[a completely metrizable subspace of a metrizable space is a $G_\delta$ set](completely-metrizable-subspace-g-delta.md).
A union of two $G_\delta$ sets is a $G_\delta$ set: if $A = \bigcap_m P_m$ and $B = \bigcap_n Q_n$
with all $P_m$, $Q_n$ open, then $A \cup B = \bigcap_{m, n} (P_m \cup Q_n)$. So $X = A \cup B$ is
a $G_\delta$ subset of the complete metric space $\hat{X}$, and
[a $G_\delta$ subset of a completely metrizable space is completely metrizable](g-delta-completely-metrizable.md).
$\blacksquare$
