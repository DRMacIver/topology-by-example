---
name: Local injective path connectedness passes to a T₁ zero section
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.t1, ~result.locally-injectively-path-connected, arg1.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.AttachedLines.reflect_localInjective
lean_proof: "fun h k ↦ @TopologyByExample.AttachedLines.reflect_localInjective X _ h k"
---
## Statement

If $X$ is [$T_1$](../properties/t1.md) and the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
then so is $X$.

## Proof

Let $i$ and $r$ be the [zero section and projection](attached-lines-zero-section.md).
Given $x\in U$ with $U$ open in $X$, take an open injectively path
connected neighbourhood $V$ of $i(x)$ inside $r^{-1}(U)$. The set
$i^{-1}(V)$ is open and contains $x$. Two distinct points of this set
lift to endpoints of an injective path in $V$. The path
[stays on the zero section](attached-lines-injective-paths.md), so
its projection is an injective path in $i^{-1}(V)\subseteq U$.
$\blacksquare$
