---
name: 'Nonconstant maps preserve bounds on the gaps between visits of a row to neighbourhoods'
kind: general
concerns:
  properties: [fixed-point-property, strongly-connected]
status: lean
lean: TopologyByExample.LineBridges.Rows.returns_image
---
## Statement

Let $X$ and $Z$ be formed from Hausdorff spaces by adding
[line bridges](line-bridges-constant.md). In $X$ choose a row
with dense marks and write its vertices as $v_{2n}=p_n$ and
$v_{2n+1}=b_n$. Let $f\colon X\to Z$ be continuous and nonconstant.
There is a row of vertices $w_m$ in $Z$ with the following
property for every $x\in X$ and every $L\in\mathbb N$.

Suppose each neighbourhood of $x$ meets every sufficiently late
block $v_n,\ldots,v_{n+L}$. Then each neighbourhood of $f(x)$
meets every sufficiently late block $w_m,\ldots,w_{m+L}$.

## Proof

Use the [unbounded walk](line-bridges-walk.md)
$f(v_n)=w_{p(n)}$, in which $p(n+1)\le p(n)+1$.
Given a neighbourhood $U$ of $f(x)$, take $N$ such that every
block of $L+1$ vertices starting at or after $N$ meets $f^{-1}(U)$.

For $m\ge p(N)$, let $t$ be the first index at or after $N$
with $p(t)>m+L$, which exists because $p$ is unbounded. Then $t\ge N+L+1$. The preceding $L+1$ values
of $p$ are all at most $m+L$ by the choice of $t$, and all
at least $m$ because the walk advances by at most one at a time.
The corresponding source block meets $f^{-1}(U)$, giving
the required visit to $U$. $\blacksquare$
