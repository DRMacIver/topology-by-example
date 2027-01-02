---
name: 'A sequence of permutations tending to the identity from finite arrays of colours'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ContactRigid.sequence_of_arrays
---
## Statement

Let a countable group $G$ act on a countably infinite set $X$, let $z\in X$,
and let $c=(t,m):X\to\{0,1,2\}^2$. Suppose that for all finite
$A\subseteq G$ and $E,S\subseteq X$ there is $g\in G$ with
$c(g^{-1}z)=(2,2)$, and with $agx\notin S$ and $c(agx)=(t(ax),0)$ for all
$a\in A$ and $x\in E$. Then there is a sequence $(u_n)$ in $G$ with the
following properties.

* $c(u_n^{-1}z)=(2,2)$ for all $n$.
* For each $x\in X$ the map $n\mapsto u_nx$ is injective on $\{n:n\ge N\}$
  for some $N$.
* For each $x\in X$ we have $u_nx\to x$ in the
  [coarse topology](rich-colouring-closures.md) of $c$.
* For all $a\in G$ and $x\in X$ we have $m(au_nx)=0$ for all large $n$.

## Proof

Let $g_0,g_1,\dots$ and $x_0,x_1,\dots$ list $G$ and $X$, with repetitions
allowed. Given $u_i$ for $i<n$, apply the assumption to
$$
A=\{1\}\cup\{g_i:i<n\},\qquad E=\{x_i:i<n\},\qquad
S=\{u_ix_j:i,j<n\}
$$
and let $u_n$ be the resulting element. Let $x=x_j$. For $n>j$ the point
$u_nx$ differs from $u_ix$ for all $i<n$, so $n\mapsto u_nx$ is injective for
$n>j$. Each $a\in G$ has $c(au_nx)=(t(ax),0)$ for all large $n$. The first
coordinates give $u_nx\to x$ in the coarse topology, and the second
coordinates give the last property. $\blacksquare$
