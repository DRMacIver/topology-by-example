---
name: The one-point compactification of a sequentially compact space is sequentially compact
kind: transfer
operator: one-point-compactification
rule: all-implies
property: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_onePoint
---
## Statement

If $X$ is [sequentially compact](../properties/sequentially-compact.md), then so is
$X^*$.

## Proof

Let $(z_n)$ be a sequence in $X^*$. If $z_n = \infty$ for infinitely many $n$, those
terms form a constant subsequence, which converges to $\infty$. Otherwise $z_n \in X$
for all $n$ beyond some $n_0$, and since $X$ is sequentially compact, the sequence
$(z_n)_{n > n_0}$ has a subsequence converging in $X$ to some point $x$. The
inclusion of $X$ in $X^*$ is continuous, so the subsequence converges to $x$ in
$X^*$. $\blacksquare$
