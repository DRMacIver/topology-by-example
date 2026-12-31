---
name: A Sierpiński join reflects hyperconnectedness to the lower summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.hyperconnected
  - arg2.hyperconnected
status: lean
lean: TopologyByExample.SierpinskiJoin.preirreducibleSpace_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.preirreducibleSpace_right (X := X)"
---
## Statement

If $X \triangleleft Y$ is [hyperconnected](../properties/hyperconnected.md), then $Y$ is hyperconnected.

## Proof

Two nonempty open sets of $Y$ are nonempty open sets of $X \triangleleft Y$ and therefore intersect. $\blacksquare$
