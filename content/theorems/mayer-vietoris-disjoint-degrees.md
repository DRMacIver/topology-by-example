---
name: Mayer–Vietoris with disjoint homology degrees
kind: general
concerns:
  properties: [trivial-first-homology, torsion-free-homology, acyclic, rationally-acyclic]
status: lean
lean: TopologyByExample.RankOneHomology.openCover
---
## Statement

Fix a commutative ring $R$. Say that $Y$ has generators in a finite
set $S$ of positive degrees if for each $n>0$ the group $H_n(Y;R)$
is isomorphic to $R$ when $n\in S$ and zero otherwise.

Suppose $X=U\cup V$ is an open cover, $U\cap V$ is nonempty and path connected,
and $U,V,U\cap V$ have generators in $S,T,B$, respectively.
Suppose these three sets are pairwise disjoint and $B+1=\{b+1:b\in B\}$
is disjoint from $S\cup T$. Then $X$ has generators in
$S\cup T\cup(B+1)$.

## Proof

For $n>0$ the sum of the two inclusion maps
$$
d_n:H_n(U;R)\oplus H_n(V;R)\longrightarrow H_n(X;R)
$$
is injective. In fact, either $H_n(U\cap V;R)=0$, in which case this
follows by exactness, or the source of $d_n$ is zero.

If $n\notin B+1$ then $d_n$ is also surjective. For $n>1$ the next
term in the Mayer–Vietoris sequence is zero. For $n=1$ the map out of
$H_0(U\cap V;R)$ is injective since the intersection is path connected
and augmentation in the first component recovers the coefficient of its
generator. Disjointness of $S$ and $T$ now gives the formula in these
degrees.

For $n=b+1$ with $b\in B$, both $d_n$ and $d_b$ have zero source.
Exactness therefore makes the connecting map
$H_n(X;R)\to H_b(U\cap V;R)$ an isomorphism, as required. $\blacksquare$
