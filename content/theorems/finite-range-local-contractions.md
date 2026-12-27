---
name: Contractible tubes and balls in finite-range function spaces
kind: general
concerns:
  properties: [locally-contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.localContractible
---
## Statement

For every $A$ the [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ is locally contractible.

## Proof

At $e_a$ take arbitrarily small basic tubes which also require
$x(\{a\})>1/2$, excluding the other evaluations. Elsewhere take
uniform balls missing the [closed set of evaluations](finite-range-closed.md).
Each set is convex. The inequalities are convex constraints, and
a linear combination of two functions with finite range still has
finite range. Contract by straight segments
to the centre. At nonprincipal inputs this is continuous in the
uniform metric. At the only possible principal input, the centre,
the homotopy is stationary and continuity follows coordinate by
coordinate. $\blacksquare$
