---
name: Local arc connectedness passes to a T₁ zero section
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.t1, ~result.locally-arc-connected, arg1.locally-arc-connected]
status: lean
lean: TopologyByExample.AttachedLines.reflect_localArc
lean_proof: "fun h k ↦ @TopologyByExample.AttachedLines.reflect_localArc X _ h k"
---
## Statement

If $X$ is [$T_1$](../properties/t1.md) and the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is
[locally arc connected](../properties/locally-arc-connected.md),
then so is $X$.

## Proof

Let $i$ and $r$ be the [zero section and projection](attached-lines-zero-section.md).
Given $x\in U$ with $U$ open in $X$, take an open arc connected
neighbourhood $V$ of $i(x)$ inside $r^{-1}(U)$. The set $i^{-1}(V)$
is an open neighbourhood of $x$ in $U$. Two distinct points of
$i^{-1}(V)$ lift to endpoints of an arc in $V$. The arc
[stays on the zero section](attached-lines-injective-paths.md).
Projection on this section is a homeomorphism onto $X$, so the
projected path is an arc in $i^{-1}(V)$. $\blacksquare$
