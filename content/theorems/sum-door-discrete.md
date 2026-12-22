---
name: 'The sum of a door space and a discrete space is a door space'
kind: transfer
operator: sum
clauses:
- - ~arg1.door
  - ~arg2.discrete
  - result.door
- - ~arg1.discrete
  - ~arg2.door
  - result.door
status: lean
lean: TopologyByExample.DoorSpace.sum_discrete
lean_proof: '⟨fun h1 h2 ↦ by let _ := h1; let _ := h2; exact TopologyByExample.DoorSpace.sum_discrete, fun h1 h2 ↦ by let _ := h1; let _ := h2; exact TopologyByExample.DoorSpace.discrete_sum⟩'
---
## Statement

If one of $X$ and $Y$ is a [door space](../properties/door.md) and the other is [discrete](../properties/discrete.md), then the [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a door space.

## Proof

Let $X$ be a door space, let $Y$ be discrete and let $A \subseteq X \sqcup Y$. The set $A \cap X$ is open or closed in $X$, and
$A \cap Y$ is open and closed in $Y$. So $A$ is open or closed. Exchanging the roles of $X$ and $Y$ gives the other case. $\blacksquare$
