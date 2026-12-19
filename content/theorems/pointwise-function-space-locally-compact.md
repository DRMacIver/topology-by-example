---
name: Local compactness for functions on a finite domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.finite, ~arg1.t1, ~arg2.locally-compact, result.locally-compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.locallyCompact_of_finite
---
## Statement

If $X$ is [finite](../properties/finite.md) and [$T_1$](../properties/t1.md)
and $Y$ is [locally compact](../properties/locally-compact.md), then
$C_p(X,Y)$ is locally compact.

## Proof

The domain is discrete since each subset is a finite union of closed
singletons. Thus $C_p(X,Y)=Y^X$, a finite product of locally compact
spaces. Products of compact neighbourhoods form a neighbourhood basis,
including the one-point product when $X$ is empty. $\blacksquare$
