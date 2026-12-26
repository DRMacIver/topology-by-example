---
name: Open relations and countable compact bounds
kind: general
concerns:
  properties: [t2, countable-pi-weight, compact]
status: lean
lean: TopologyByExample.CoverGames.Hausdorff.Tests.stable_empty
---
## Statement

Let $Z$ be a nonempty compact Hausdorff space of
[countable $\pi$-weight](../properties/countable-pi-weight.md).
Put $P=\mathbb N\times Z$, with $\mathbb N$ discrete, and let
$f\colon P\to X$ be continuous with $X$ Hausdorff. Suppose that for
each countable $S\subseteq X$ there are compact sets $L_j$ such that
for every compact $K$ some $L_j$ contains $K\cap S$.

Suppose we have [closed tests](k-cover-parameter-tests.md) $W_m$ for
$f$. Thus a single test accepts all finite tuples from the preimage
of any given compact set. Also $f[A]$ lies in a compact set whenever,
for one fixed test, every finite subset of $A$ occurs among the entries
of a tuple in the interior of that test.

Fix $h$. Let $R(n)$ be open in $P^n$ and contained in $W_h(n)$ for
each $n\geq 0$. For $s\in P^n$ put
$$
   R_s=\{p\in P:(s,p)\in R(n+1)\}.
$$
Let $E_m(R)$ consist, in each arity, of the tuples $s$ for which some
finite tuple from $R_s$ fails $W_m$. Suppose that
$R(n)\subseteq\overline{E_m(R)}$ in $P^n$ for every $n,m$.
Then all $R(n)$ are empty.

## Proof

We choose countably many points simultaneously so that membership
in $R$ ensures an extension escaping any specified compact set. We
then use the countable family of bounds on the images of these points.

*Choosing the points.* Each $E_m(R)$ is open. A witnessing tuple
still works when the finitely many extensions of $s$ by its entries
stay in the open relation. Thus
$$
   E_m(R)\ \cup\ (P^n\setminus\overline{R(n)})
$$
is dense open in $P^n$. Indeed, every open set meeting $\overline{R(n)}$
meets $R(n)$ and therefore meets $E_m(R)$.

Use the compact Hausdorff product $Z^{\mathbb N\times\mathbb N}$
to choose points $p_{i,j}=(i,z_{i,j})$ in $P$. Reading any finite
tuple of distinct indices defines a continuous open map to $P^n$.
It is a coordinate projection followed by the inclusion of an open
product of copies of $Z$. The inverse image of each displayed dense
open set is therefore dense open. Also require that for every $i$
and every member of a fixed countable $\pi$-base of $Z$, some $z_{i,j}$
lies in that member after any prescribed finite deletion of indices.
Each such condition is dense open, since a fresh coordinate can be
varied freely.

Baire's theorem meets these countably many requirements at once.
The chosen points are dense after any finite deletion. Every tuple
of distinct indices whose points lie in $R$ belongs to $E_m(R)$ for
all $m$.

*Escaping the bounds.* Take the sequence of compact bounds $L_j$
for the set of images of the chosen points. If some $R(n)$ is
nonempty, its openness gives a tuple of chosen points with distinct
indices in it. Having reached a tuple $s$ in $R$, take $m$ such
that $W_m$ accepts every tuple from $f^{-1}(L_j)$. Since
$s\in E_m(R)$, the set $R_s$ has a point outside $f^{-1}(L_j)$.
This difference is open, so we can append such a point using a
fresh index. Do this successively for every $j$.

Every finite subset of the resulting sequence occurs in an initial
segment in $R$, hence in the interior of $W_h$. Its image therefore
lies in a single compact set. On the countable set of chosen images
one $L_j$ covers the trace of this compact set, contrary to the
choice at step $j$. $\blacksquare$
