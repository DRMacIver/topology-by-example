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
$(A_m, C_m)_{m \in \mathbb{N}}$ of pairs of disjoint closed subsets of $Y$
separating points from closed sets. By a Baire-category argument in the complete
metric space of sequences of Urysohn separating functions $g_m \colon Y \to [0, 1]$
with $g_m \equiv 0$ on $A_m$ and $g_m \equiv 1$ on $C_m$, the hypothesis
$\dim Y \le 1$ yields a sequence $g$ whose level sets
$L_m = \{y \in Y : g_m(y) = \tfrac{1}{2}\}$ are pairwise disjoint.

Each closed level set $L_k$ is zero-dimensional, since for $y \in L_k$ any
separating pair $(A_m, C_m)$ with $y \in A_m$ satisfies $m \ne k$ and hence
$\{z \in L_k : g_m(z) < \tfrac{1}{2}\}$ is clopen in $L_k$. By the countable
closed sum theorem for zero-dimensional metrizable spaces,
$S_1 = \bigcup_{m \in \mathbb{N}} L_m$ is zero-dimensional. Its complement
$S_0 = Y \setminus S_1$ is likewise zero-dimensional via the sets
$\{z \in S_0 : g_m(z) < \tfrac{1}{2}\}$.

Since products preserve zero-dimensionality,
$X \times Y = (X \times S_0) \cup (X \times S_1)$ is a union of two
zero-dimensional subspaces in a separable metric space, and therefore has
covering dimension at most one. The symmetric statement follows by exchanging
the factors. $\blacksquare$
