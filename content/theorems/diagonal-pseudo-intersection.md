---
name: A countable directed almost decreasing family of infinite subsets of ℕ has an infinite pseudo-intersection
kind: general
status: lean
lean: TopologyByExample.exists_infinite_forall_almostSubset
---
## Statement

Let $I$ be a countable set with a preorder $\le$ in which every two elements have
a common upper bound, and let $(T_i)_{i \in I}$ be infinite subsets of
$\mathbb{N}$ such that $T_j \subseteq^* T_i$ whenever $i \le j$. Then the family
has an infinite pseudo-intersection: there is an infinite set
$S \subseteq \mathbb{N}$ with $S \subseteq^* T_i$ for every $i \in I$. (Almost
containment $\subseteq^*$ and pseudo-intersections are as defined for
[towers](../axioms/tower-number-aleph-one.md).)

## Proof

If $I$ is empty, take $S = \mathbb{N}$. Otherwise list $I$ as
$i_0, i_1, \dots$, with repetitions if $I$ is finite.

*The finite intersections are infinite.* Fix $n$. By the hypothesis on the
preorder, applied $n$ times, there is $u \in I$ with $i_k \le u$ for every
$k \le n$. Then $T_u \setminus T_{i_k}$ is finite for each $k \le n$, so
$T_u \setminus (T_{i_0} \cap \dots \cap T_{i_n})$ is finite. As $T_u$ is
infinite, so is $T_{i_0} \cap \dots \cap T_{i_n}$.

*The diagonal.* For each $n$ choose
$x_n \in T_{i_0} \cap \dots \cap T_{i_n}$ with $x_n > n$, which is possible since
this intersection is infinite. Let $S = \{x_n : n \in \mathbb{N}\}$. It is
infinite, since $x_n > n$ for every $n$. For each $k$, every $x_n$ with
$n \ge k$ lies in $T_{i_k}$, so $S \setminus T_{i_k}$ is contained in
$\{x_0, \dots, x_{k-1}\}$ and is finite. Every $i \in I$ is some $i_k$.
$\blacksquare$
