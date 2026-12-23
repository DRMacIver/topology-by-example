---
value: false
status: lean
lean: TopologyByExample.LiftHull.not_rothberger
---
Fix one height and distinct leaves $a_\sigma$ of this height for the finite binary strings $\sigma$. The set $A$ of these leaves
carries a generator of the first kind, and so does each of its infinite subsets. A finite
set is closed and equals its hull. Hence the hulls of all subsets of $A$ are closed. For $B\subseteq A$ the sets $H(B)$ and $H(A\setminus B)$ [are disjoint](results/disjoint-hulls.md), and their union is
$H(A)$, since [hulls preserve finite unions](results/common-descendants.md).

Let $B_k$ consist of the $a_\sigma$ for which $\sigma$ has an entry at $k$ and this entry is $1$. Define
$f:H(A)\to\{0,1\}^{\mathbb N}$ by $f(x)(k)=1$ exactly when $x\in H(B_k)$. Each $H(B_k)$ is clopen in $H(A)$, so $f$ is continuous.

The map is onto. Given $s\in\{0,1\}^{\mathbb N}$, let $x$ be a valid lift, at a greater height, of the sequence
$u_n=a_{(s(0),\dots,s(n-1))}$ along a free ultrafilter. For $n>k$ the point $u_n$ belongs to $B_k$ if $s(k)=1$ and to
$A\setminus B_k$ otherwise. So $x\in H(B_k)$ if and only if $s(k)=1$, and $f(x)=s$.

If the space were [Rothberger](../../properties/rothberger.md), then its closed subspace $H(A)$ and the continuous image
$\{0,1\}^{\mathbb N}$ would be Rothberger too. But the [Cantor space](../cantor-set/index.md) [is not](../cantor-set/rothberger.md). $\blacksquare$
