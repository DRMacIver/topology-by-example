---
name: An Alexandroff duplicate is locally compact iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.locallyCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[locally compact](../properties/locally-compact.md) if and only if $X$ is
locally compact.

## Proof

Suppose $X$ is locally compact. Given a basic neighbourhood $B(U,F)$ of
$i(x)$, choose a compact neighbourhood $K\subseteq U$ of $x$.
Then $B(K,F)$ is [compact](alexandroff-duplicate-compact.md), contains the
basic neighbourhood $B(\operatorname{int} K,F)$ and lies inside $B(U,F)$.
Outer points have compact open singletons.

Conversely, given a neighbourhood $N$ of $x$ in $X$, choose a compact
neighbourhood $A$ of $i(x)$ inside $p^{-1}(N)$. Then $p[A]$ is compact,
lies in $N$ and contains the neighbourhood $i^{-1}(A)$ of $x$. $\blacksquare$
