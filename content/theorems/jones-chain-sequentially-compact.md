---
name: Jones chains of sequentially compact spaces are sequentially compact
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.seqCompactSpace
---
## Statement

Let $Y$ be a [sequentially compact](../properties/sequentially-compact.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is sequentially compact.

## Proof

Let $(p_i)$ be a sequence in $J(Y,H,K)$. If infinitely many terms are the same end, or lie in the same level, then there is a convergent subsequence, because each level is a copy of $Y$. Otherwise there are a subsequence and integers $n_i$ with $p_i\in[n_i,Y]$ such that $n_i\to+\infty$ or $n_i\to-\infty$. This subsequence converges to $+\infty$ or $-\infty$. $\blacksquare$

The upper half is closed in $J(Y,H,K)$, so it is sequentially compact as well.
