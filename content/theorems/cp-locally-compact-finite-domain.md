---
name: Local compactness of the real pointwise function space
kind: general
concerns:
  properties: [completely-regular, t1, locally-compact, finite]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.locallyCompact_real_iff
---
## Statement

For a [completely regular](../properties/completely-regular.md)
[$T_1$](../properties/t1.md) space $X$, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,\mathbb R)$ is [locally compact](../properties/locally-compact.md)
if and only if $X$ is [finite](../properties/finite.md).

## Proof

*Finite domain.* The real line is locally compact, so the
[finite product argument](pointwise-function-space-locally-compact.md)
gives local compactness.

*Locally compact function space.* Local compactness
[gives compact neighbourhoods](locally-compact-implies-weakly-locally-compact.md).
The real line is path connected and noncompact, so these
[force a finite domain](pointwise-function-space-compact-neighbourhoods.md).
$\blacksquare$
