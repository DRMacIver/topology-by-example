---
name: Long rational ray
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongRationalRay
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle10
forms:
  subject: the long rational ray
---
## Definition

Let $\omega_1$ be [the first uncountable ordinal](../omega-one/index.md) and let $Q = [0, 1) \cap \mathbb{Q}$. The *long rational ray* is the product $L = \omega_1 \times Q$ equipped with the lexicographic order, where $(\alpha, q) < (\beta, r)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $q < r$, and the resulting order topology.

## Description

The long rational ray is [linearly orderable](linearly-orderable.md), hence [Hausdorff](../../theorems/linearly-orderable-implies-t2.md). Every initial segment $\{z \in L : z < p\}$ is countable, so the space is [locally countable](locally-countable.md) and [first countable](first-countable.md). Every pair of points lies in a clopen initial segment bounded by an irrational cut, which is order-isomorphic to $Q$ and hence homeomorphic to $\mathbb{Q}$; extending translations of $\mathbb{Q}$ by the identity shows that $L$ is [homogeneous](homogeneous.md), so it has [finitely many orbits](../../theorems/homogeneous-implies-finitely-many-orbits.md) and [open orbits](../../theorems/homogeneous-implies-open-orbits.md).

On the other hand, the map $\alpha \mapsto (\alpha, 0)$ embeds $\omega_1$ into $L$, so $L$ has [no $\sigma$-locally finite network](sigma-locally-finite-network.md) and is therefore [not paracompact](../../theorems/locally-countable-paracompact-implies-sigma-locally-finite-network.md).
