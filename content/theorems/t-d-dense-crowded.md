---
name: "Dense subspaces of crowded $T_D$ spaces"
kind: general
concerns: {properties: [t-d, has-isolated-point]}
status: lean
lean: TopologyByExample.TDSpace.crowded_of_dense
---
## Statement

A dense subspace of a [$T_D$](../properties/t-d.md) space without
[isolated points](../properties/has-isolated-point.md) has no isolated point.

## Proof

If $x$ were isolated in the dense subspace $D$, there would be an
open neighbourhood $U$ with $U\cap D=\{x\}$. Then $U$ would lie
in the closure of $\{x\}$. Local closedness makes $\{x\}$ open
in its closure, so $\{x\}$ would be open in $U$ and in the
whole space. $\blacksquare$
