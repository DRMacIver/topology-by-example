---
name: Countable dispersion sets from real levels
kind: general
status: lean
lean: TopologyByExample.LocalPathless.dispersion_of_levels
concerns:
  properties: [metrizable, compact, has-countable-dispersion-set]
---
## Statement

Let $X$ be a metric space, $p\colon X\to\mathbb R$ continuous and
$K_n\subseteq X$ a sequence of copies of a compact space $K$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Write $L_t=p^{-1}(t)$. Suppose that

* $L_t\setminus\bigcup_n K_n$ is countable for each $t$, and
* there are pairwise disjoint countable sets $E_n\subseteq\mathbb R$
  such that $L_t\cap K_n$ is countable whenever $t\notin E_n$.

Then $X$ has a countable dispersion set.

## Proof

Choose a countable dense set $T\subseteq\mathbb R$ disjoint from
$\bigcup_n E_n$ by taking a point outside this countable union in
every open interval with rational endpoints. Every $L_t$ with
$t\in T$ is countable. Remove these levels and a countable dispersion
set from each $K_n$. This deletes only countably many points.

Let $C$ be a nonempty connected subset of the remainder. Its image
$p(C)$ is an interval avoiding $T$, so $C$ lies in one level $L_s$.
Choose $n$ with $s\notin E_m$ for every $m\ne n$. This is possible
by pairwise disjointness. Then $C\setminus K_n$ is countable.

If $C$ misses $K_n$, it is a countable connected metric space and
hence a singleton. Indeed, distance from any of its points has connected
countable image in $\mathbb R$, so is constantly zero. If $C$ meets
$K_n$, distance from $K_n$ likewise has countable image on $C$ and
takes the value zero. Hence $C$ lies in the closed set $K_n$. As $C$
avoids the chosen dispersion set of $K_n$, it is again a singleton.
$\blacksquare$
