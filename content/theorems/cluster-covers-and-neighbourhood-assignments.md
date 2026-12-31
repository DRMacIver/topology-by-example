---
name: 'A density test for neighbourhood assignments'
kind: general
concerns:
  properties: [regular, cech-complete, countably-pracompact]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.ClusterCovers.delta
---
## Statement

Let $X$ be a nonempty [regular](../properties/regular.md) space.
Suppose there are a dense set $D$ and neighbourhoods $U_n(x)$ of
$x$ for $n\in\mathbb N$ and $x\in X$ with the following property.
Every sequence in $D$ which, for each $n$, eventually belongs to
some $U_n(x_n)$ has a cluster point in $X$.

Then for every assignment $P$ of a neighbourhood $P(x)$ to each
$x\in X$ there is a nonempty open $W$ such that
$\{(a,b):b\in P(a)\}$ is dense in $W\times W$ after restriction
to that square.

## Proof

Otherwise every nonempty open set contains nonempty open subsets
$A,B$ with $b\notin P(a)$ for all $a\in A$ and $b\in B$.
Start with $W_0=X$. Given $W_n$, choose $c_n\in W_n$ and take
such a pair $A_n,B_n$ inside $W_n\cap\operatorname{int}U_n(c_n)$.
Choose $b_n\in D\cap B_n$ and a nonempty open $W_{n+1}$ with
$\overline{W_{n+1}}\subseteq A_n$.

The sequence $(b_n)$ has a cluster point $a$, since every $U_n(c_n)$
contains all later terms. Each tail after $n$ lies in $W_{n+1}$,
so $a\in A_n$ for all $n$. Hence every $b_n$ misses $P(a)$,
contradicting the cluster point property.
$\blacksquare$
