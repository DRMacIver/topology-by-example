---
name: The sequence amalgamation properties are hereditary
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.of_embedding
---
## Statement

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md) passes to subspaces.

## Proof

For a subset of a subspace $X\subseteq Y$, convergence to a point of
$X$ is the same in $X$ and $Y$, since the neighbourhoods in $X$ are
the traces of neighbourhoods in $Y$. Apply the relevant property in
$Y$ to a sequence of sets in $X$. The resulting convergent set lies in
their union and thus in $X$. The requirements on intersections and
differences are unchanged. $\blacksquare$
