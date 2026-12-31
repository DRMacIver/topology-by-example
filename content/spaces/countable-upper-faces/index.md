---
name: The nonempty countable subsets of ω₁ with the upper set topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableUpperFaces.Space
  module: TopologyByExample.Spaces.CountableUpperFaces
forms:
  subject: the space of nonempty countable subsets of ω₁ with the upper set topology
---
## Definition

Let $X$ be the set of all nonempty countable subsets of the
[first uncountable ordinal](../omega-one/index.md) $\omega_1$.
Call these subsets *faces*. A family of faces is open if it contains
every face that includes one of its members. Thus the least open
neighbourhood of $S$ is the cone
$$
\uparrow S=\{T\in X:S\subseteq T\}.
$$
For $\alpha<\omega_1$ write $V_\alpha=\uparrow\{\alpha\}$.

## Description

Taking unions of faces gives both [hyperconnectedness](hyperconnected.md)
and the [Baire property](baire.md). The cones $V_\alpha$ refine every
open cover and are point-countable, so the space is
[meta-Lindelöf](meta-lindelof.md). Yet no countable set of points
has full star for this cover, so the space
[fails to be strongly star-Lindelöf](strongly-star-lindelof.md).
