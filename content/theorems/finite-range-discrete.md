---
name: The principal evaluations are discrete
kind: general
concerns:
  properties: [discrete, t2]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.isDiscrete_points
---
## Statement

For any $A$, the subspace $D_A$ of
[principal evaluations](../spaces/finite-range-evaluations/index.md)
in $X_A$ is discrete.

## Proof

The open condition $x(\{a\})>1/2$ singles out $e_a$ among the
evaluations. $\blacksquare$
