---
name: Uncountable petal bouquet
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.UncountablePetalBouquet.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.UncountablePetalBouquet.nontrivial
lean:
  type: TopologyByExample.UncountablePetalBouquet
  module: TopologyByExample.Spaces.UncountablePetalBouquet
forms:
  subject: the uncountable petal bouquet
---
## Definition

Let $\omega_1$ be the set of all countable ordinals with the discrete topology, and let $(0, 1]$ carry its Euclidean subspace topology. Form the disjoint union
$$
Y = \bigsqcup_{\alpha < \omega_1} \{\alpha\} \times (0, 1],
$$
where a subset of $Y$ is open if and only if its trace on each petal $\{\alpha\} \times (0, 1]$ is open in $(0, 1]$.

The **uncountable petal bouquet** $X = Y \cup \{\infty\}$ is the [one-point compactification](../../operators/one-point-compactification.md) of $Y$: a subset $U \subseteq X$ is open if and only if $U \cap Y$ is open in $Y$ and, whenever $\infty \in U$, the complement $Y \setminus U$ is closed and compact in $Y$. For a finite subset $F \subseteq \omega_1$ and $\delta > 0$, write
$$
W(F, \delta) = \{\infty\} \cup \{(\alpha, r) \in Y : \alpha \notin F \text{ or } r < \delta\}.
$$

## Description

The uncountable petal bouquet is [compact](compact.md), [Hausdorff](t2.md), [completely normal](completely-normal.md), [injectively path connected](injectively-path-connected.md), and [locally injectively path connected](locally-injectively-path-connected.md), while it is [not perfectly normal](perfectly-normal.md). Because it is compact, it is [paracompact](../../theorems/compact-implies-paracompact.md) and countably metacompact; because it is injectively path connected and locally injectively path connected, it is path connected, connected, locally path connected, and locally connected. Being compact, Hausdorff, and nontrivial, it is not biconnected (since [compact Hausdorff biconnected spaces have at most one point](../../theorems/compact-t2-biconnected-implies-subsingleton.md)), and being not perfectly normal, it is not metrizable (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)).
