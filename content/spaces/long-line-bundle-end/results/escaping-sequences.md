---
name: Subsets of the bundle that are not in a compact set
status: lean
lean: TopologyByExample.Twist.exists_escape
order: 4
---
## Statement

Let $L$, the functions $w_\alpha$ and the space $E=L\times\mathbb R$ be as in the definition of the [long line bundle with one point at infinity](../index.md), or let $E$ be the space $H=L\times[-1,\infty)$ from the definition of the [bundle of half-lines with a one-sided point at infinity](../../long-line-bundle-one-sided-end/index.md). For a point $(p,r)$ let $|r|^*=|r|$ in the first case and $|r|^*=\max(r,0)$ in the second.

Let $A\subseteq E$ be a set of points $(p,r)$ with $|r|^*>0$ that is not contained in a compact subset of $E$. Then there is a sequence in $A$ such that every compact subset of $E$ contains only finitely many of its terms.

## Proof

We use the claim from the proof of the theorem on [sequences in the bundle](sequences.md): if $p_n\to p\in L_\alpha$ and $w_\alpha(p_n)|r_n|^*\to\infty$, then every compact set contains only finitely many of the points $(p_n,r_n)$.

First let the projection of $A$ to the long ray have an upper bound $a\in L_\alpha$. For each $n$ the set $A$ is not contained in the [compact set](compact-sets.md) $B(\alpha,a,n)$. So there is a point $(p_n,r_n)\in A$ with $w_\alpha(p_n)|r_n|^*>n$. A subsequence of $(p_n)$ converges to a point $p\le a$, and the claim applies to the corresponding subsequence.

Now let the projection of $A$ be unbounded. Countable subsets of the long ray are bounded. So there is an $m\in\mathbb N$ such that the points $(p,r)\in A$ with $|r|^*\ge1/(m+1)$ have an unbounded projection. We can choose such points $(p_n,r_n)$ with $p_n=(\xi_n,t_n)$ and $\xi_0<\xi_1<\dots$ There is an $\alpha<\omega_1$ with $\xi_n<\alpha$ for all $n$ such that all limits of subsequences of $(p_n)$ are in $L_\alpha$ as well. By the second property of the weights $w_\alpha(p_n)\to\infty$, and hence $w_\alpha(p_n)|r_n|^*\to\infty$. A subsequence of $(p_n)$ converges, and the claim applies. $\blacksquare$
