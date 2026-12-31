---
name: 'A one-point compactification is KC exactly for KC $k_1$-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.kc-space, arg1.k1-space]
  - [~arg1.kc-space, ~arg1.k1-space, result.kc-space]
status: lean
lean: TopologyByExample.OnePointTests.kc_iff
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.coherent_of_kc X t h,
  fun h k ↦ @TopologyByExample.OnePointTests.kc_of_coherent X t h k⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [KC](../properties/kc-space.md) if and only if $X$ is a KC
[$k_1$-space](../properties/k1-space.md).

## Proof

If $X^*$ is KC then [so is $X$](one-point-compactification-kc-space.md).
Suppose $B\subseteq X$ meets each compact $K\subseteq X$ in a relatively
closed set. Then $B\cap K$ is compact. By the
[compactness test at infinity](one-point-compact-subspace-test.md),
$B\cup\{\infty\}$ is compact in $X^*$, hence closed. Thus $B$ is closed
in $X$.

Conversely, suppose $X$ is a KC $k_1$-space. A compact subset of
$X^*$ missing $\infty$ is closed and compact in $X$, hence closed
in $X^*$. For a compact $A$ containing $\infty$, each compact
$K\subseteq X$ is closed in $X$, so the same test makes $A\cap K$
compact and therefore closed in $X$. By the $k_1$ condition $A\cap X$
is closed in $X$, which makes $A$ closed in $X^*$. $\blacksquare$
