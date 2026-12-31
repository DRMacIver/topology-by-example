---
name: A Sierpiński join reflects R₀ to both summands
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.r0
  - arg1.r0
- - ~result.r0
  - arg2.r0
status: lean
lean: TopologyByExample.SierpinskiJoin.r0Space_left
lean_proof: "⟨fun _ ↦ TopologyByExample.SierpinskiJoin.r0Space_left (X := X) (Y := Y), fun _ ↦ TopologyByExample.SierpinskiJoin.r0Space_right (X := X) (Y := Y)⟩"
---
## Statement

If $X \triangleleft Y$ is [$R_0$](../properties/r0.md), then both $X$ and $Y$ are $R_0$.

## Proof

Both $X$ and $Y$ are subspaces of $X \triangleleft Y$, and [$R_0$ is hereditary](../theorems/subspace-r0.md). $\blacksquare$
