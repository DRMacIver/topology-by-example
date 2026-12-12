---
name: A core-compact pointwise function space on a nonempty domain has a core-compact target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.core-compact, arg2.core-compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectCoreCompactSpace
---
## Statement

If $X$ is nonempty and the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [core-compact](../properties/core-compact.md), then $Y$ is core-compact.

## Proof

Choose $x\in X$. Evaluation $r$ at $x$ and the inclusion $s$ of $Y$
as the constant functions are continuous, and $rs$ is the identity.
For $y\in U$ with $U$ open in $Y$, choose an open neighbourhood
$V\ll r^{-1}(U)$ of $s(y)$. Every open cover of $U$ pulls back along
$r$ to a cover of $r^{-1}(U)$. Finitely many of these preimages cover
$V$, so the corresponding members of the original cover suffice for
the open neighbourhood $s^{-1}(V)$ of $y$. Thus $s^{-1}(V)\ll U$.
$\blacksquare$
