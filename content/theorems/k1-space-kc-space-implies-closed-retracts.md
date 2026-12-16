---
name: 'Retracts of compactly coherent KC-spaces are closed'
kind: implication
hypotheses: [k1-space, kc-space]
conclusion: closed-retracts
status: lean
lean: TopologyByExample.CompactTests.one_kc_closedRetracts
cross_ids:
  pi-base: [T000312]
---
## Statement

Every retract of a [$k_1$-space](../properties/k1-space.md) that is also a [KC-space](../properties/kc-space.md) is closed.

## Proof

Let $r:X\to X$ retract $X$ onto $A$. For every compact $K$, the KC
property makes $K$ closed. Thus $K\cap r^{-1}(K)$ is a closed subset
of $K$ and is compact. Its image under $r$ is exactly $A\cap K$,
since $r$ fixes $A$ pointwise. This image is compact and hence closed
in $X$. In particular it is closed in $K$, so the $k_1$ property makes
$A$ closed. $\blacksquare$
