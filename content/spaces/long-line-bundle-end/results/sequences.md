---
name: Sequences in the bundle
status: lean
lean: TopologyByExample.Twist.exists_subseq
order: 3
---
## Statement

Let $L$, the functions $w_\alpha$ and the space $E=L\times\mathbb R$ be as in the definition of the [long line bundle with one point at infinity](../index.md), or let $E$ be the space $H=L\times[-1,\infty)$ from the definition of the [bundle of half-lines with a one-sided point at infinity](../../long-line-bundle-one-sided-end/index.md). For a point $(p,r)$ let $|r|^*=|r|$ in the first case and $|r|^*=\max(r,0)$ in the second.

Every sequence in $E$ has a subsequence that converges in $E$, or a subsequence $(p_n,r_n)$ with $|r_n|^*>0$ for almost all $n$ such that every compact subset of $E$ contains only finitely many of its terms.

## Proof

*Claim: let $p_n\to p\in L_\alpha$ and $w_\alpha(p_n)|r_n|^*\to\infty$. Then every compact set contains only finitely many of the points $(p_n,r_n)$.* Suppose that infinitely many are in a compact set. By the theorem on [compact sets](compact-sets.md) they are in a set $B(\beta,a,m)$. Then $p\le a$, and so $p\in L_\beta$. The quotient $w_\alpha/w_\beta$ is continuous at $p$, so it is bounded by a number $c$ on a neighbourhood of $p$. For infinitely many $n$ we get $w_\alpha(p_n)|r_n|^*\le c\,w_\beta(p_n)|r_n|^*\le cm$, a contradiction.

Let a sequence in $E$ be given. The long ray is [sequentially compact](../../long-ray/sequentially-compact.md). So there is a subsequence $(p_n,r_n)$ such that $p_n$ converges to a point $p\in L$. Let $p\in L_\alpha$, and let $a\in L_\alpha$ with $p<a$. If $w_\alpha(p_n)|r_n|^*\to\infty$, then the claim gives the second alternative. Otherwise there is an $m$ such that infinitely many terms are in $B(\alpha,a,m)$. This set is [compact](compact-sets.md), and $E$ is first countable, since the [long ray is first countable](../../long-ray/first-countable.md) and $E$ is locally a product of an open subset of it and an interval. So a further subsequence converges. $\blacksquare$
