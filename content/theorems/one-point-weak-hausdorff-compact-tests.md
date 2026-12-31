---
name: 'The one-point compactification of a weak Hausdorff space is $k_2$-Hausdorff'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.k2-hausdorff, arg1.k2-hausdorff]
  - [~result.weak-hausdorff, arg1.weak-hausdorff]
  - [~arg1.weak-hausdorff, result.k2-hausdorff]
status: lean
lean: TopologyByExample.OnePointTests.two_of_weak
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.two_of_onePoint X t h,
  fun h ↦ @TopologyByExample.OnePointTests.weak_of_onePoint X t h,
  fun h ↦ @TopologyByExample.OnePointTests.two_of_weak X t h⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [$k_2$-Hausdorff](../properties/k2-hausdorff.md) or
[weak Hausdorff](../properties/weak-hausdorff.md), then $X$ has the
corresponding property. If $X$ is weak Hausdorff then $X^*$ is
$k_2$-Hausdorff.

## Proof

The first two assertions follow by composing maps into $X$ with the
inclusion. Coincidence sets do not change, and a closed image in $X^*$
is relatively closed in $X$.

For the last assertion let $f,g\colon L\to X^*$ be continuous, with
$L$ compact Hausdorff. Suppose $f(z)\ne g(z)$, say $f(z)\in X$.
Weak Hausdorffness makes $X$ a $T_1$ space, hence $X^*$ is $T_1$ too.
Choose a closed neighbourhood $N$ of $z$ with
$f(N)\subseteq X\setminus\{g(z)\}$. Then $f(N)$ is compact and it is
closed in $X$ by weak Hausdorffness, so it is closed in $X^*$.
The neighbourhood $N\setminus g^{-1}(f(N))$ of $z$ misses the
coincidence set. $\blacksquare$
