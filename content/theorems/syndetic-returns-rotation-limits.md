---
name: 'Syndetic returns with a difference set of empty Bohr interior'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.syndetic_returns
concerns:
  properties: [compact, t2]
  spaces: [circle]
references:
  - {source: pearl-2007-open-problems-ii, locator: 'Chapter 44, Question 2, p. 440', note: 'The motivating question'}
---
## Statement

Let $T$ be a homeomorphism of a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $X$ with all two-sided orbits
dense, and let $Tx\ne x$. Write $\mathbb T=\mathbb R/\mathbb Z$.
For each sequence $(\alpha_j)$ in $\mathbb T$ suppose there are
integers $u_k$ such that $u_k\alpha_j\to0$ for all $j$ and
$T^{u_k}\to T$ and $T^{-u_k}\to T^{-1}$ in the compact-open topology.

The times $A$ at which $x$ visits a suitable open neighbourhood of
itself are syndetic, meaning finitely many translates cover $\mathbb Z$.
The difference set $A-A$ has empty Bohr interior. Indeed for each
$(\alpha_j)$ and each $m\in\mathbb Z$ there are integers $v_k$
eventually outside $A-A$ with $v_k\alpha_j\to m\alpha_j$ for all $j$.

## Proof

Take disjoint open sets $V,W$ about $Tx,x$ respectively. By regularity
there is a closed neighbourhood $K$ of $x$ in $W\cap T^{-1}V$. Let
$U$ be its interior and $A=\{n:T^nx\in U\}$. Finitely many $T^{-j}U$
cover $X$ by minimality and compactness. For each $n$ one of these
indices gives $n+j\in A$, proving syndeticity.

Set $v_k=m+(1-m)u_k$. Then $v_k\alpha_j\to m\alpha_j$ and $T^{v_k}\to T$,
since composition is continuous in the compact-open topology on a
compact Hausdorff domain, and both map and inverse converge. Eventually
$T^{v_k}K\subseteq V$, so $v_k$ cannot be the difference of two
visiting times. The [test for Bohr density](bohr-density-angle-tests.md)
applies to the complement of $A-A$. $\blacksquare$
