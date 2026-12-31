---
name: Presentation complex with isolated points and a unit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UnitPresentation.Space
  module: TopologyByExample.Spaces.UnitPresentation
forms:
  subject: the presentation complex with isolated points and a unit
---
## Definition

Let $C$ be the
[acyclic presentation complex with a five-sheeted cover](../five-sheet-presentation/index.md).
Let $p$ be the common vertex of the two petals in the target figure-eight.
Form the [space $X(C,p)$](../../theorems/unit-tips-h-space.md) by adjoining
an isolated point $t_\alpha$ for each countable ordinal $\alpha$ and a point $e$.
Write $T=\{t_\alpha:\alpha<\omega_1\}$.

A set $U$ is open if $U\cap C$ is open in $C$, it contains all of $T$
when $p\in U$, and it contains a tail of $T$ when it meets $C\cup\{e\}$.

## Description

The space admits an [H-space structure](h-space.md) with unit $e$.
It has the [fixed-point property](fixed-point-property.md), hence is
[connected](../../theorems/fixed-point-property-implies-connected.md).
It is also [σ-connected](sigma-connected.md), but
[no path](path-connected.md) joins $e$ to $p$.
Its fundamental group at $p$ is
[nonabelian](abelian-fundamental-group.md) and
[has torsion](torsion-free-fundamental-group.md).
