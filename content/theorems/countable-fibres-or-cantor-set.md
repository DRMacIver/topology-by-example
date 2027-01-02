---
name: Countably many continuous maps on a Polish space have a covering by countably many fibres or are injective on a common Cantor set
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.fibres_or_cantor
concerns:
  properties: [polish, contains-cantor-set]
---
## Statement

Let $A$ be a [Polish space](../properties/polish.md) and let $(p_i)_{i\in I}$ be a nonempty
countable family of continuous maps $p_i\colon A\to Y_i$ into [Hausdorff](../properties/t2.md) spaces.
Then at least one of the following holds.

1. There are countable sets $S_i\subseteq Y_i$ such that every $x\in A$ has $p_i(x)\in S_i$ for some $i$.
2. There is a continuous map $\varphi\colon\{0,1\}^{\mathbb N}\to A$ such that $p_i\circ\varphi$ is
   injective for every $i$.

## Proof

Call a subset of $A$ *small* if it is covered by countably many fibres of the maps $p_i$. A countable
union of small sets is small. Let $D$ be the union of all small open sets. Since $A$ has a countable
base, $D$ is a countable union of small open sets, so $D$ is small. If $D=A$, the first alternative holds.

Suppose that $D\ne A$ and put $N=A\setminus D$. This is a nonempty closed subspace, so it is Polish. Fix a
complete metric on $N$.

*Claim: no $p_i$ is constant on a nonempty open subset of $N$.* Such a subset has the form $N\cap O$ with
$O$ open in $A$. If $p_i$ were constant on it, then $O$ would be covered by $D$ and one fibre of $p_i$.
So $O$ would be small and contained in $D$, although $N\cap O$ is not empty.

By the claim the fibres of $p_i|_N$ are closed sets with empty interior in $N$. A finite union of such
sets has empty interior.

Enumerate $I$ as $i_0,i_1,\dots$, with repetitions if necessary. We choose nonempty open sets
$O_s\subseteq N$ for all finite sequences $s$ of zeros and ones such that the following hold for
sequences $s$ of length $n\ge 1$.

- The diameter of $O_s$ is at most $2^{-n}$, and $\overline{O_s}\subseteq O_{s'}$ if $s'$ is $s$ without its last term.
- For $j<n$ the sets $p_{i_j}(O_s)$, where $s$ runs through the sequences of length $n$, are pairwise disjoint.

Start with $O_\emptyset=N$. Given the sets for length $n$, choose points $q_t$ for the sequences $t$ of length
$n+1$ one after another, with $q_t\in O_s$ if $t$ extends $s$. At each step avoid the fibres of
$p_{i_0},\dots,p_{i_n}$ through the points chosen before. This is possible as finitely many closed sets
with empty interior do not cover $O_s$. Now $p_{i_j}(q_t)\ne p_{i_j}(q_{t'})$ for $t\ne t'$ and $j\le n$. As the
spaces $Y_i$ are Hausdorff and the maps are continuous, sufficiently small open balls about the
points $q_t$ serve as $O_t$.

For $z\in\{0,1\}^{\mathbb N}$ let $\varphi(z)$ be the only point in the intersection of the sets $O_s$ for the finite
initial segments $s$ of $z$. It exists because $N$ is complete. The map $\varphi$ is continuous by the bound on
the diameters. Let $z\ne z'$ and $i\in I$. Write $i=i_j$ and take $n>j$ such that the initial segments $s,s'$ of length
$n$ differ. Then $p_i(\varphi(z))\in p_i(O_s)$ and $p_i(\varphi(z'))\in p_i(O_{s'})$ lie in disjoint sets. Hence
$p_i\circ\varphi$ is injective. $\blacksquare$
