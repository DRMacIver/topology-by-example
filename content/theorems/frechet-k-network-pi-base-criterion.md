---
name: 'A $\pi$-base criterion for Fréchet–Urysohn spaces with a $k$-network'
kind: general
concerns:
  properties: [frechet-urysohn, sigma-locally-finite-k-network, sigma-locally-finite-pi-base, quasi-regular, semiregular, semi-hausdorff, r1]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.piBase_of_frechet
---
## Statement

Let $X$ be a [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).
Suppose $X$ is [quasi-regular](../properties/quasi-regular.md),
[semiregular](../properties/semiregular.md),
[semi-Hausdorff](../properties/semi-hausdorff.md) or
[$R_1$](../properties/r1.md). Then $X$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Use the [$\pi$-base criterion](compact-covers-k-network-pi-base.md).
Let $U$ be nonempty and open and let $(D_n)$ be a sequence of sets
eventually containing each compact subset of $U$. Suppose each $D_n$
has empty interior.

Fix $x\in U$. Let $A$ be the union of the open sets inside $U$
whose closures miss $x$. If $x\in\overline A$, take a sequence
$x_n\to x$ in $A$, choosing for each $n$ an open $W_n\subseteq U$
containing $x_n$ with $x\notin\overline{W_n}$. Each
$W_n\setminus D_n$ is dense in $W_n$, so $x$ is in the closure of
$$
T=\bigcup_n(W_n\setminus D_n).
$$
Take a sequence in $T$ converging to $x$. Its terms together with
$x$ form a compact subset of $U$, so all its terms lie in $D_n$
for every sufficiently large $n$. Hence the sequence lies in the
union of finitely many $W_n$, contradicting the choice of their
closures.

Thus every $x\in U$ has an open neighbourhood
$V_x=U\setminus\overline A$ such that every nonempty open subset
of $V_x$ has $x$ in its closure. We claim $V_x$ lies in every open
neighbourhood of $x$.

* Every open neighbourhood of $x$ has dense trace on $V_x$.
  Hence every regular open neighbourhood of $x$ contains $V_x$.
  This proves the claim under semiregularity and gives
  $V_x=\{x\}$ under semi-Hausdorff separation.
* Under $R_1$, any $y\in V_x$ distinguishable from $x$ would have
  an open neighbourhood disjoint from some open neighbourhood of
  $x$, again impossible.
* Under quasi-regularity each nonempty open subset of $V_x$ actually
  contains $x$, since it contains the closure of a nonempty open set.
  For $y\in V_x$, the intersection $V_x\cap V_y$ therefore contains
  $x$. Every open neighbourhood of $x$ meets $V_y$, so by the same
  argument it contains $y$.

Now $V_x$ is compact, since any member of an open cover containing
$x$ covers all of $V_x$. Thus some $D_n$ contains $V_x$, contradicting
its empty interior. $\blacksquare$
