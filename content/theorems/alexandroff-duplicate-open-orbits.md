---
name: An Alexandroff duplicate of a T₁ space with open orbits has discrete base
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t1, ~result.open-orbits, arg1.discrete]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.discrete_of_openOrbits
---
## Statement

Suppose $X$ is [T₁](../properties/t1.md). If its [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[open orbits](../properties/open-orbits.md), then $X$ is
[discrete](../properties/discrete.md).

## Proof

If $x$ is nonisolated in $X$, then $i(x)$ is nonisolated in the inner
copy and hence in $D(X)$. But every neighbourhood of $i(x)$ contains
an isolated outer point. Indeed, it contains $B(U,\{x\})$ for some
neighbourhood $U$ of $x$, so it contains $o(y)$ for some $y\in U$
distinct from $x$. No homeomorphism sends $i(x)$ to such a point.
Thus the orbit of $i(x)$ is not open. $\blacksquare$
