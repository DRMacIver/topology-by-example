---
name: Right order topology on the integers
aliases:
- upper topology on Z
- Alexandrov integers
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RightOrderIntegers
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the right order topology on the integers
---
## Definition

The **right order topology on the integers** is $\mathbb{Z}$ equipped with the topology whose open sets are the upward-closed sets (upper sets) for the usual linear order on $\mathbb{Z}$, namely $\emptyset$, $\mathbb{Z}$, and the rays $\{k \in \mathbb{Z} : k \ge n\}$ for $n \in \mathbb{Z}$.

## Description

Every autohomeomorphism is an order-automorphism of $(\mathbb{Z}, \le)$ and therefore a translation $k \mapsto k + c$ ($c \in \mathbb{Z}$). Thus $\operatorname{Homeo}(\mathbb{Z}_{\uparrow}) \cong (\mathbb{Z}, +)$ is countably infinite, abelian, and torsion-free, making the space [uniquely homogeneous](uniquely-homogeneous.md) yet [not bihomogeneous](../../properties/bihomogeneous.md) and failing to have a [compact-open topological homeomorphism group](compact-open-homeo-group.md).
