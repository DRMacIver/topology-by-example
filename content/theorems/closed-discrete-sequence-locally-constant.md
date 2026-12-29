---
name: Labelling a closed discrete sequence by a locally constant map
kind: general
concerns:
  properties: [pseudonormal, discrete]
status: lean
lean: TopologyByExample.PseudonormalSpace.exists_locallyConstant_leftInverse
---
## Statement

Let $D=\{x_n:n\in\mathbb N\}$ be a closed discrete subspace of a
[pseudonormal](../properties/pseudonormal.md) space $X$, with the $x_n$
distinct. Suppose each $x_n$ has a neighbourhood base of clopen sets
in $X$. Then there is a locally constant map $f:X\to\mathbb N$ with
$f(x_n)=n$ for every $n$.

## Proof

Every subset of $D$ is closed in $X$. Separate $\{x_n\}$ and
$D\setminus\{x_n\}$ by disjoint open neighbourhoods $P_n$ and $Q_n$.
The open sets
$$
A_n=P_n\cap\bigcap_{j<n}Q_j
$$
are pairwise disjoint and $x_n\in A_n$. Use pseudonormality again
to separate the countable closed set $D$ from the complement of
$\bigcup_n A_n$ by disjoint open neighbourhoods $G$ and $H$.

Choose a clopen neighbourhood $V_n$ of $x_n$ inside $A_n\cap G$.
The $V_n$ form a locally finite family. Each $A_n$ meets only
$V_n$, and $H$ covers the rest of $X$ and meets none of them.
Thus $\bigcup_n V_n$ is closed as well as open. Define $f$ to be
$n$ on $V_n$ and $0$ outside their union. It is constant on each
member of this open partition. $\blacksquare$
