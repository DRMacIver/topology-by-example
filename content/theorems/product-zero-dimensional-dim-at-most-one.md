---
name: Dimension of a product with a zero-dimensional separable metrizable factor
kind: transfer
operator: product
clauses:
  - [~arg1.zero-dimensional, ~arg1.second-countable, ~arg1.metrizable, ~arg2.dim-at-most-one, ~arg2.second-countable, ~arg2.metrizable, result.dim-at-most-one]
  - [~arg1.dim-at-most-one, ~arg1.second-countable, ~arg1.metrizable, ~arg2.zero-dimensional, ~arg2.second-countable, ~arg2.metrizable, result.dim-at-most-one]
status: lean
lean: TopologyByExample.ProductZeroDimDimension.dimAtMostOne_prod_zeroDimensional
lean_proof: "⟨fun h1 h2 h3 h4 h5 h6 ↦ by let := h1; let := h2; let := h3; let := h4; let := h5; let := h6; exact TopologyByExample.ProductZeroDimDimension.dimAtMostOne_prod_zeroDimensional, fun h1 h2 h3 h4 h5 h6 ↦ by let := h1; let := h2; let := h3; let := h4; let := h5; let := h6; exact TopologyByExample.ProductZeroDimDimension.dimAtMostOne_zeroDimensional_prod⟩"
---
## Statement

The product of a [zero-dimensional](../properties/zero-dimensional.md)
[second-countable](../properties/second-countable.md)
[metrizable](../properties/metrizable.md) space and a second-countable metrizable
space of [covering dimension at most one](../properties/dim-at-most-one.md) has
covering dimension at most one.

## Proof

Let $X$ be zero-dimensional, second-countable, and metrizable, and let $Y$ be
second-countable and metrizable with $\dim Y \le 1$. Choose a countable family
$(A_m, C_m)_{m \in \mathbb{N}}$ of pairs of disjoint closed subsets of $Y$ such
that for each point $y$ of an open set $U$ some $m$ has $y \in A_m$ and
$Y \setminus C_m \subseteq U$.

*Disjoint level sets.* Consider the sequences $g = (g_m)$ of continuous functions
$g_m \colon Y \to [0, 1]$ with $g_m = 0$ on $A_m$ and $g_m = 1$ on $C_m$. With
uniform convergence in each coordinate they form a nonempty completely metrizable
space. For $m \neq k$ let $O_{m,k}$ be the set of those $g$ for which
$(g_m, g_k) \colon Y \to [0, 1]^2$ stays at a positive distance from the centre
$c = (\tfrac{1}{2}, \tfrac{1}{2})$. This set is open. It is also dense. Indeed,
cover the square by finitely many small open sets, and refine the cover of $Y$ by
their preimages to a finite open cover with no point in three members. A partition
of unity subordinate to it, with values assigned to the members near those of
$(g_m, g_k)$ and with no line through two of them containing $c$, gives a map
close to $(g_m, g_k)$ whose image lies in finitely many segments and misses a
neighbourhood of $c$. Use this map where $(g_m, g_k)$ is close to $c$, taper
the change to zero further away, and leave the other coordinates alone. The
conditions on $A_m$, $C_m$, $A_k$ and $C_k$ still hold, since $(g_m, g_k)$ lies on
the boundary of the square there. By the Baire category theorem some $g$ lies in
every $O_{m,k}$, so the level sets
$L_m = \{y \in Y : g_m(y) = \tfrac{1}{2}\}$ are pairwise disjoint.

*Two zero-dimensional pieces.* Let $y \in L_k$ and let $U$ be an open
neighbourhood of $y$. Take $m$ with $y \in A_m$ and $Y \setminus C_m \subseteq U$.
Then $g_m(y) = 0$, so $m \ne k$ and $g_m$ does not take the value
$\tfrac{1}{2}$ on $L_k$. Hence $\{z \in L_k : g_m(z) < \tfrac{1}{2}\}$ is a
clopen neighbourhood of $y$ in $L_k$ contained in $U$, and $L_k$ is
zero-dimensional. By the countable closed sum theorem for zero-dimensional
separable metrizable spaces, $S_1 = \bigcup_{m \in \mathbb{N}} L_m$ is
zero-dimensional. The same sets, taken in the complement
$S_0 = Y \setminus S_1$, show that $S_0$ is zero-dimensional.

Since products preserve zero-dimensionality,
$X \times Y = (X \times S_0) \cup (X \times S_1)$ is a union of two
zero-dimensional subspaces of a separable metrizable space, and therefore has
covering dimension at most one, as in the proof for
[subspaces of the real line](product-zero-dimensional-real-line-subspace.md). The symmetric statement follows by exchanging
the factors. $\blacksquare$
