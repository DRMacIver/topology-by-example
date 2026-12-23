---
name: Topologies with the same compact sets as a finer Hausdorff topology
kind: general
concerns:
  properties: [t2, compact, coherent, well-filtered, k2-space]
status: lean
lean: TopologyByExample.FinerHausdorff.same_compact_sets
---
## Statement

Let $X$ be a space and let $X'$ be the same set with a finer [Hausdorff](../properties/t2.md) topology. Suppose that
every compact subset of $X$ is also compact in $X'$. Then the following hold.

1. $X$ is [coherent](../properties/coherent.md) and [well-filtered](../properties/well-filtered.md).
2. If $X$ is [T₁](../properties/t1.md), then every continuous map from a compact Hausdorff space to $X$ is continuous as
   a map to $X'$.
3. If $X$ is T₁ and a [$k_2$-space](../properties/k2-space.md), then the two topologies agree.
4. If $X$ is T₁ and $X'$ is a [$k_1$-space](../properties/k1-space.md), then every continuous map $X\to X$ is continuous
   as a map $X'\to X'$.

## Proof

*Part 1.* Let $K,L\subseteq X$ be compact. They are compact in the Hausdorff space $X'$, so $K\cap L$ is compact in $X'$
and hence in $X$.

Let $\mathcal K$ be a filtered family of compact subsets of $X$ and let $U\subseteq X$ be open. Suppose that no member of
$\mathcal K$ lies in $U$. The sets $K\setminus U$ with $K\in\mathcal K$ are nonempty and compact in $X'$, and any two of
them contain a third. So they have a common point, and $\bigcap\mathcal K\not\subseteq U$.

*Part 2.* Let $K$ be a compact Hausdorff space and let $f\colon K\to X$ be continuous. Let $A$ be closed in $X'$ and let
$z\in\overline{f^{-1}(A)}$. We show that $f(z)\in A$. For each closed neighbourhood $W$ of $z$ the set $f(W)$ is compact
in $X$ and hence in $X'$, so $f(W)\cap A$ is compact in $X'$. These sets are nonempty, and any two of them contain a
third. So there is a point $b\in A$ that lies in $f(W)$ for every closed neighbourhood $W$ of $z$. If $f(z)\ne b$, then
$K\setminus f^{-1}(b)$ is an open set containing $z$, because points of $X$ are closed. It contains a closed
neighbourhood $W$ of $z$. This contradicts $b\in f(W)$. So $f(z)=b\in A$.

*Part 3.* Let $A$ be closed in $X'$. By part 2 the set $f^{-1}(A)$ is closed for every continuous map $f$ from a compact
Hausdorff space to $X$. So $A$ is closed in $X$.

*Part 4.* Let $r\colon X\to X$ be continuous, let $A$ be closed in $X'$, and let $K\subseteq X'$ be compact. The
restriction $r|_K$ is continuous from the compact Hausdorff subspace $K$ of $X'$ to $X$. By part 2 the set
$K\cap r^{-1}(A)$ is closed in $K$. As $X'$ is a $k_1$-space, $r^{-1}(A)$ is closed in $X'$. $\blacksquare$
