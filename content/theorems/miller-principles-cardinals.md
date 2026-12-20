---
name: The bounding and dominating numbers in the Miller model
kind: general
status: lean
lean: TopologyByExample.Forcing.millerPrinciples_cardinals
axioms: [miller-principles]
---
## Statement

Under [reaping, grouping and simultaneous approximation](../axioms/miller-principles.md),
the [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
satisfy
$$
\mathfrak b=\aleph_1<\mathfrak d.
$$

## Proof

*An unbounded family.* Take a reaping family $\mathcal R$ of size
at most $\aleph_1$. For each $R\in\mathcal R$ let $f_R(n)$ be the
least element of $R$ strictly greater than $n$. Suppose a single $g$
eventually bounds every $f_R$. Set $n_0=0$ and
$n_{k+1}=\max(n_k+1,g(n_k))$. Colour the intervals
$(n_k,n_{k+1}]$ alternately red and blue. Every $R$ meets all but
finitely many intervals, since eventually
$n_k<f_R(n_k)\le n_{k+1}$. This contradicts reaping applied to the
set of red integers. Thus $\mathfrak b\le\aleph_1$.

*Escaping domination.* Let $D\subseteq\mathbb N^{\mathbb N}$ have size
at most $\aleph_1$. For each sequence $a$ prescribe the same family
$$
 F(a)=\{n\mapsto\max(f(n),k):f\in D,\ k\in\mathbb N\}.
$$
Apply simultaneous approximation and use its conclusion for
$x=\varnothing$. The threshold function $d$ exceeds each member
of this family somewhere. If some $f\in D$ eventually dominated $d$,
we could take $k$ large enough to bound $d$ at the finitely many
exceptions. Then $\max(f,k)$ would dominate $d$ everywhere.
Consequently $\mathfrak d>\aleph_1$. The general
[lower bound on $\mathfrak b$](bounding-dominating-splitting-numbers.md)
completes the proof. $\blacksquare$

In particular these principles fail under the
[continuum hypothesis](../axioms/ch.md), since $\mathfrak d\le\mathfrak c$.
They hold together in the [Miller model](miller-model.md).
