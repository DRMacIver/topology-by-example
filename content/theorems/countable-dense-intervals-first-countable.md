---
name: A linearly ordered space whose closed intervals have countable order-dense subsets is first countable
kind: general
status: lean
lean: TopologyByExample.firstCountableTopology_of_countable_dense
concerns:
  properties: [first-countable, linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$. Suppose that for all $a, b \in X$ there is a
countable set $D \subseteq X$ such that whenever $a \le x < y \le b$ some element of $D$ lies
strictly between $x$ and $y$. Then $X$ is [first countable](../properties/first-countable.md).

## Proof

We check the [criterion for first countability of linearly ordered spaces](first-countable-linear-order-criterion.md).
Let $p \in X$. If no point lies below $p$, the empty set is a countable cofinal subset of
$\{s : s < p\}$. Otherwise choose $a < p$ and a countable set $D$ for the interval $[a, p]$. The set
$A = D \cap (a, p)$ is countable and lies below $p$. It is cofinal: if $q < p$, the larger $m$ of
$q$ and $a$ satisfies $a \le m < p$, so some $d \in D$ has $m < d < p$; then $d \in A$ and $q \le d$.
In the same way, with the order reversed, $\{s : s > p\}$ has a countable coinitial subset: if some
$b > p$ exists, take a countable set $D$ for $[p, b]$ and the set $D \cap (p, b)$; if no point lies
above $p$, take the empty set. So $X$ is first countable. $\blacksquare$
