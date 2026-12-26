---
name: 'Dense $G_\delta$ points and a σ-locally finite $\pi$-base detect second category'
kind: general
concerns:
  properties: [weakly-volterra, sigma-locally-finite-pi-base, second-category]
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.secondCategory_of_dense
---
## Statement

Let $X$ be a [weakly Volterra](../properties/weakly-volterra.md)
space with a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).
If the points $x$ for which $\{x\}$ is a $G_\delta$ set are dense,
then $X$ is of [second category](../properties/second-category.md).

## Proof

Suppose that $X=\bigcup_n F_n$ with the $F_n$ closed and nowhere
dense. Each singleton is then nowhere dense. Write the $\pi$-base
as $\bigcup_n\mathcal B_n$ with each $\mathcal B_n$ locally finite.

First fix one family $\mathcal B_n$ and a nowhere dense set $T$.
For each $U\in\mathcal B_n$ choose a $G_\delta$ point $p_U$ in
$U\setminus\overline T$. The set $A$ of chosen points is nowhere
dense. Indeed, in an open neighbourhood meeting only finitely many
members of $\mathcal B_n$, the closure of $A$ lies in the union
of the closures of finitely many chosen singletons.

Write $\{p_U\}=\bigcap_k V_{U,k}$ with $V_{U,k}$ open, decreasing
in $k$ and contained in $U$. Then
$$
 A=\bigcap_k\bigcup_{U\in\mathcal B_n} V_{U,k}.
$$
For a point outside $A$ only finitely many $U$ need be considered,
and a single large enough $k$ excludes that point from all their
$V_{U,k}$. Thus $A$ is a $G_\delta$ set.

At step $n$ choose a set $A_n$ by this construction, avoiding
$F_0,\ldots,F_n$ and all the earlier choices. Choose $B_n$ the
same way, avoiding $A_n$ as well. At each choice only a finite
union of nowhere dense sets must be avoided.

The sets $\bigcup_n A_n$ and $\bigcup_n B_n$ are disjoint and meet
every member of the $\pi$-base, so both are dense. They are also
$G_\delta$ sets. Indeed,
$$
 \bigcup_n A_n
 =\bigcap_k\left((X\setminus F_k)\cup\bigcup_{n\le k}A_n\right).
$$
Later choices avoid $F_k$, and every point lies in some $F_k$.
The same identity holds for the sets $B_n$. This contradicts the
weak Volterra property. $\blacksquare$
