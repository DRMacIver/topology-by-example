---
name: Linear control of products by powers in groups without small subgroups
kind: general
status: lean
lean: TopologyByExample.LocalGroup.powerSet_products
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure]
---
## Statement

Let $G$ be a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group. Suppose $B$ is a
compact neighbourhood of $1$, $R$ is open with $B\subseteq R$, and
$K$ is compact with $1\in K$ and $R(B^2)^{-1}\subseteq K$.
Assume that $1$ is the only element with all nonnegative powers in
$K$. Put
$$
P_j(V)=\{x:x^k\in V\text{ for }0\le k\le j\}.
$$
Then there are a symmetric compact neighbourhood $V\subseteq K$ of $1$
and a positive integer $J$ such that
$$
P_{Jn}(V)^n\subseteq B\qquad(n\ge 0).
$$
Here a power of a set denotes products of that many of its elements.

## Proof

The closed sets $P_j(K)$ for $j\ge 1$ decrease inside $K$ and intersect
in $\{1\}$. By compactness some $P_d(K)$ with $d\ge 1$ lies in $B$.
Thus if $1\in Q$ and $Q^{dr}\subseteq K$, then $Q^r\subseteq B$.
Indeed, each word of length $r$ has its first $d$ powers in $K$
by padding with identities.

Choose $J$ and the neighbourhood from
[quantitative trapping](locally-compact-group-quantitative-trapping.md)
for the multiplier $2d$. Inside that neighbourhood choose a symmetric
compact neighbourhood $V$ of $1$ contained in $B$, hence in $K$.
Fix $n>0$ and put $Q=P_{Jn}(V)$. Then $Q$ is symmetric, contains
$1$ and lies in $B$. If $Q^r\subseteq B$ for $1\le r<n$, quantitative
trapping gives $Q^{2dr}\subseteq K$. Since $d(r+1)\le 2dr$, this
implies $Q^{r+1}\subseteq B$. Induction gives the result, and the
case $n=0$ follows from $1\in B$. $\blacksquare$
