---
name: A countable power is homeomorphic to its square and to its own countable power
kind: general
status: lean
lean: TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
concerns:
  operators: [countable-power]
---
## Statement

For every space $X$, the [countable power](../operators/countable-power.md)
$X^{\mathbb{N}}$ is homeomorphic to its square $X^{\mathbb{N}} \times X^{\mathbb{N}}$,
and it is homeomorphic to its own countable power $(X^{\mathbb{N}})^{\mathbb{N}}$.

## Proof

Both homeomorphisms come from a bijection between index sets. Let $A$ be a set,
let $X^A$ be the set of families $(x_a)_{a \in A}$ in $X$ with the product
topology, and let $\beta : A \to \mathbb{N}$ be a bijection. The map
$\beta^* : X^{\mathbb{N}} \to X^A$, $\beta^*(x) = (x_{\beta(a)})_{a \in A}$, is a
bijection, with inverse $y \mapsto (y_{\beta^{-1}(n)})_{n \in \mathbb{N}}$. Each
coordinate of $\beta^*(x)$ is a single coordinate of $x$, and each coordinate of
$(\beta^*)^{-1}(y)$ is a single coordinate of $y$. A map into a product is
continuous when each of its coordinates is, and the projections of a product are
continuous, so $\beta^*$ and its inverse are continuous, and $\beta^*$ is a
homeomorphism.

*The square.* Let $A = \{0, 1\} \times \mathbb{N}$ and
$\beta(i, n) = 2n + i$, a bijection onto $\mathbb{N}$. A family in $X^A$ is a
pair of sequences $((y_{0, n})_n, (y_{1, n})_n)$, and the map
$X^A \to X^{\mathbb{N}} \times X^{\mathbb{N}}$ so obtained is a homeomorphism, since
the coordinates of each side are coordinates of the other. Composing with
$\beta^*$, the map $x \mapsto ((x_{2n})_n, (x_{2n+1})_n)$, which splits a
sequence into its terms of even and of odd index, is a homeomorphism of
$X^{\mathbb{N}}$ onto $X^{\mathbb{N}} \times X^{\mathbb{N}}$.

*The countable power.* Let $A = \mathbb{N} \times \mathbb{N}$ and let
$\beta : \mathbb{N} \times \mathbb{N} \to \mathbb{N}$ be a bijection, for instance
$\beta(m, n) = 2^m(2n + 1) - 1$. A family $(y_{m, n})$ in $X^A$ is a sequence of
sequences $((y_{m, n})_n)_m$, and the map $X^A \to (X^{\mathbb{N}})^{\mathbb{N}}$ so
obtained is a homeomorphism, since each coordinate of a coordinate on the right is
a coordinate on the left, and conversely. Composing with $\beta^*$ gives a
homeomorphism of $X^{\mathbb{N}}$ onto $(X^{\mathbb{N}})^{\mathbb{N}}$.
$\blacksquare$
