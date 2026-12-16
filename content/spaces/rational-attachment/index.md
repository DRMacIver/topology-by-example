---
name: Arens space with rational lines attached
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalAttachment
  module: TopologyByExample.Spaces.RationalAttachment
forms:
  subject: Arens space with rational lines attached
references: []
---
## Definition

Let $A$ be [Arens space](../arens-space/index.md). Attach a copy of the
[rational line](../rationals/index.md) at each point of $A$, identifying
its origin with the point. Explicitly, take $A\times\mathbb Q$ and declare
a set open if its trace on $A\times\{0\}$ is open in $A$ and its trace on
each $\{a\}\times\mathbb Q$ is open in $\mathbb Q$. These conditions are
preserved by arbitrary unions and finite intersections.

## Description

The lines remove [all isolated points](has-isolated-point.md) while the
original copy of Arens space still prevents the
[Fréchet–Urysohn property](frechet-urysohn.md). The resulting space is
[countable](countable.md), [zero-dimensional](zero-dimensional.md),
[T₁](t1.md) and [sequential](sequential.md).
