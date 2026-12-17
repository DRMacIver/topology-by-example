---
name: Dense segment fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DenseSegmentFan.Space
  module: TopologyByExample.Spaces.DenseSegmentFan
forms:
  subject: the dense segment fan
---
## Definition

Let $E=\mathbb R^{\mathbb N\times\mathbb N}$ with the product topology.
Choose a sequence $((f_k,g_k))_{k\in\mathbb N}$ dense in $E\times E$.
For each $j=(n,k)$ define $a_j,b_j\in E$ by
$$
(a_j(i),b_j(i))=
\begin{cases}
(f_k(i),g_k(i)) & \text{if } i=(m,l)\text{ with } m<n,\\
(1,1) & \text{if } i=j,\\
(0,0) & \text{otherwise}.
\end{cases}
$$

Write $[x,y]$ for the straight segment from $x$ to $y$ in $E$.
The *branch* with index $j$ is $B_j=[0,a_j]\cup[a_j,b_j]$.
The **dense segment fan** is the subspace
$$
X=\bigcup_{j\in\mathbb N\times\mathbb N} B_j
$$
of $E$.

## Description

The fan is [path connected](path-connected.md) and
[locally connected](locally-connected.md). Away from the origin,
every path stays on one branch, so the fan is
[not locally path connected](locally-path-connected.md).
It is [metrizable](metrizable.md), [$\sigma$-compact](sigma-compact.md)
and [meagre in itself](second-category.md). Countably many coordinate
levels cut out a [countable dispersion set](has-countable-dispersion-set.md).
